# frozen_string_literal: true

class DemoReviewCatalog
  PRIMARY_REFERENCE = "PR-204".freeze
  INTRALINE_REFERENCE = "UI-118".freeze

  SAMPLE_REVIEWS = [
    {
      external_reference: "PR-204",
      title: "Checkout submission hardening",
      description: "Pre-merge review for the checkout guard clauses, controller fallback, and button treatment before approval.",
      status: "open",
      metadata: {
        pull_request: "PR-204",
        branch: "feature/checkout-guard",
        base_branch: "main",
        commit_sha: "9f3c1d2"
      },
      documents: [
        {
          path: "app/services/checkouts/submit_order.rb",
          language: "ruby",
          old_content: <<~RUBY,
            module Checkouts
              class SubmitOrder
                def call(order)
                  order.update!(submitted_at: Time.current)
                  ReceiptJob.perform_later(order.id)
                end
              end
            end
          RUBY
          new_content: <<~RUBY,
            module Checkouts
              class SubmitOrder
                def call(order)
                  return false unless order.ready_for_submission?

                  order.update!(submitted_at: Time.current, status: "submitted")
                  ReceiptJob.perform_later(order.id)
                end
              end
            end
          RUBY
          metadata: {
            resource_id: "app/services/checkouts/submit_order.rb",
            resource_type: "ruby_file",
            revision_id: "9f3c1d2",
            base_revision_id: "8b21e6a"
          }
        },
        {
          path: "app/controllers/checkouts_controller.rb",
          language: "ruby",
          old_content: <<~RUBY,
            class CheckoutsController < ApplicationController
              def create
                order = Current.cart.to_order
                Checkouts::SubmitOrder.new.call(order)

                redirect_to checkout_path(order), notice: "Order submitted."
              end
            end
          RUBY
          new_content: <<~RUBY,
            class CheckoutsController < ApplicationController
              def create
                order = Current.cart.to_order

                if Checkouts::SubmitOrder.new.call(order)
                  redirect_to checkout_path(order), notice: "Order submitted."
                else
                  redirect_to checkout_path(order), alert: "Order is not ready yet."
                end
              end
            end
          RUBY
          metadata: {
            resource_id: "app/controllers/checkouts_controller.rb",
            resource_type: "ruby_file",
            revision_id: "9f3c1d2",
            base_revision_id: "8b21e6a"
          }
        },
        {
          path: "app/views/checkouts/show.html.erb",
          language: "erb",
          old_content: <<~ERB,
            <section class="checkout-summary">
              <h1>Review your order</h1>
              <%= button_to "Submit order", checkout_path(@order), method: :post %>
            </section>
          ERB
          new_content: <<~ERB,
            <section class="checkout-summary">
              <h1>Review your order</h1>
              <p class="text-sm text-slate-600">Orders can only be submitted after shipping and payment are complete.</p>
              <%= button_to "Submit order", checkout_path(@order), method: :post, class: "button button--primary" %>
            </section>
          ERB
          metadata: {
            resource_id: "app/views/checkouts/show.html.erb",
            resource_type: "erb_file",
            revision_id: "9f3c1d2",
            base_revision_id: "8b21e6a"
          }
        }
      ],
      threads: [
        {
          document_path: "app/services/checkouts/submit_order.rb",
          line_selector: { "new_line" => 4 },
          body: "The guard clause is a good fit here. Make sure callers treat `false` as a real failure path rather than assuming submission always succeeds.",
          status: "open"
        },
        {
          document_path: "app/controllers/checkouts_controller.rb",
          line_selector: { "new_line" => 7 },
          body: "This fallback path makes the controller safer for unhappy cases. If you later add Turbo responses, this branch is where the non-success status should probably live.",
          status: "open"
        }
      ]
    },
    {
      external_reference: "CMS-18",
      title: "Homepage hero copy refinement",
      description: "Editorial review for the updated hero message, CTA language, and eyebrow copy before the CMS publish step.",
      status: "approved",
      metadata: {
        entry_id: "home-hero",
        locale: "en-US",
        environment: "staging",
        content_type: "marketing_page"
      },
      documents: [
        {
          path: "content/pages/homepage/hero.md",
          language: "markdown",
          old_content: <<~MARKDOWN,
            ## Built for teams shipping every day

            Move faster with a review workflow that keeps diffs and comments together.
          MARKDOWN
          new_content: <<~MARKDOWN,
            ## Built for teams shipping every day

            Move faster with a review workflow that keeps diffs, comments, and approvals together in one place.
          MARKDOWN
          metadata: {
            resource_id: "home-hero",
            resource_type: "cms_entry",
            revision_id: "cms-182",
            base_revision_id: "cms-181"
          }
        },
        {
          path: "content/pages/homepage/cta.html",
          language: "html",
          old_content: <<~HTML,
            <a class="button button--primary" href="/signup">Start now</a>
          HTML
          new_content: <<~HTML,
            <a class="button button--primary" href="/signup">Start your review</a>
          HTML
          metadata: {
            resource_id: "home-cta",
            resource_type: "cms_entry",
            revision_id: "cms-182",
            base_revision_id: "cms-181"
          }
        }
      ],
      threads: [
        {
          document_path: "content/pages/homepage/hero.md",
          line_selector: { "new_line" => 3 },
          body: "This wording is clearer and aligns with the product positioning. Keep the sentence tight in other locales too.",
          status: "resolved"
        }
      ]
    },
    {
      external_reference: "UI-118",
      title: "Invoice summary copy polish",
      description: "Focused review for wording, formatting, and one larger rewrite so the intraline example shows both targeted highlights and the whole-line fallback.",
      status: "open",
      metadata: {
        pull_request: "UI-118",
        branch: "feature/intraline-demo",
        base_branch: "main",
        commit_sha: "5c8b9f1"
      },
      documents: [
        {
          path: "app/presenters/invoices/summary_presenter.rb",
          language: "ruby",
          old_content: <<~RUBY,
            module Invoices
              class SummaryPresenter
                def header_text
                  "Quarterly revenue"
                end

                def amount_format
                  "%0.2f"
                end

                def badge_text
                  "Paid"
                end
              end
            end
          RUBY
          new_content: <<~RUBY,
            module Invoices
              class SummaryPresenter
                def header_text
                  "Quarterly revenue report"
                end

                def amount_format
                  "%.2f"
                end

                def badge_text
                  "Paid in full"
                end
              end
            end
          RUBY
          metadata: {
            resource_id: "app/presenters/invoices/summary_presenter.rb",
            resource_type: "ruby_file",
            revision_id: "5c8b9f1",
            base_revision_id: "4a2e7dc"
          }
        },
        {
          path: "app/views/invoices/_status_banner.html.erb",
          language: "erb",
          old_content: <<~ERB,
            <section class="status-banner">
              <h2>Retry payment</h2>
              <p>Send the receipt email.</p>
            </section>
          ERB
          new_content: <<~ERB,
            <section class="status-banner">
              <h2>Try payment again</h2>
              <p>Send the receipt emails.</p>
            </section>
          ERB
          metadata: {
            resource_id: "app/views/invoices/_status_banner.html.erb",
            resource_type: "erb_file",
            revision_id: "5c8b9f1",
            base_revision_id: "4a2e7dc"
          }
        }
      ],
      threads: [
        {
          document_path: "app/presenters/invoices/summary_presenter.rb",
          line_selector: { "new_line" => 4 },
          body: "This review is a good example of why intraline highlighting helps: the title change is additive rather than a full rewrite.",
          status: "open"
        }
      ]
    },
    {
      external_reference: "REL-12",
      title: "Release notes draft cleanup",
      description: "Draft review for the release summary before it gets promoted into the customer-facing changelog.",
      status: "draft",
      metadata: {
        release: "1.8.0",
        audience: "customers",
        locale: "en-US"
      },
      documents: [
        {
          path: "docs/releases/1.8.0.md",
          language: "markdown",
          old_content: <<~MARKDOWN,
            ### Improvements

            - Added more review controls.
            - Improved the engine demo.
          MARKDOWN
          new_content: <<~MARKDOWN,
            ### Improvements

            - Added inline review controls for reviews, threads, and comments.
            - Improved the engine demo index and refreshed the seeded examples.
          MARKDOWN
          metadata: {
            resource_id: "release-1.8.0",
            resource_type: "markdown_file",
            revision_id: "rel-12",
            base_revision_id: "rel-11"
          }
        }
      ],
      threads: []
    }
  ].freeze

  class << self
    def ensure!
      fetch!(PRIMARY_REFERENCE)
    end

    def fetch!(external_reference)
      seed_all!
      Reviewkit::Review.find_by!(external_reference: external_reference)
    end

    def seed_all!
      SAMPLE_REVIEWS.each do |sample|
        ensure_review!(sample)
      end
    end

    private

    def ensure_review!(sample)
      review = Reviewkit::Review.find_or_initialize_by(external_reference: sample.fetch(:external_reference))

      review.assign_attributes(
        title: sample.fetch(:title),
        description: sample.fetch(:description),
        status: sample.fetch(:status),
        metadata: sample.fetch(:metadata)
      )
      review.save!

      review.documents.destroy_all

      sample.fetch(:documents).each_with_index do |document, index|
        review.documents.create!(
          language: document.fetch(:language),
          metadata: document.fetch(:metadata),
          new_content: document.fetch(:new_content),
          old_content: document.fetch(:old_content),
          path: document.fetch(:path),
          position: index
        )
      end

      sample.fetch(:threads).each do |thread|
        build_thread(review:, sample_thread: thread)
      end

      review
    end

    def build_thread(review:, sample_thread:)
      document = review.documents.find_by!(path: sample_thread.fetch(:document_path))
      row = locate_row(document, sample_thread.fetch(:line_selector))
      thread = review.review_threads.create!(
        document: document,
        side: row["new_line"].present? ? "new" : "old",
        old_line: row["old_line"],
        new_line: row["new_line"],
        line_code: row.fetch("line_code"),
        metadata: {
          old_text: row["old_text"],
          new_text: row["new_text"],
          resource_id: document.metadata["resource_id"],
          revision_id: document.metadata["revision_id"]
        }
      )

      thread.comments.create!(
        body: sample_thread.fetch(:body),
        metadata: { source: "documentation" }
      )

      case sample_thread.fetch(:status)
      when "resolved"
        thread.resolve!
      when "outdated"
        thread.mark_outdated!
      end
    end

    def locate_row(document, selector)
      document.diff_rows.find do |row|
        selector.all? { |key, value| row[key] == value }
      end || raise(ActiveRecord::RecordNotFound, "Unable to locate demo row for #{document.path}")
    end
  end
end
