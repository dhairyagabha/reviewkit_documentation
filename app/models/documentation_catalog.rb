# frozen_string_literal: true

class DocumentationCatalog
  DOC_NAVIGATION_GROUPS = [
    {
      title: "Core Documentation",
      items: [
        { kind: :doc, slug: "installation", title: "Installation", summary: "Add Reviewkit to a Rails host app, run the installer, and mount the review surface." },
        { kind: :doc, slug: "quick-start", title: "Quick Start", summary: "Create immutable reviews from virtual files and render them through the mounted engine." },
        { kind: :doc, slug: "review-model", title: "Review Model", summary: "Understand reviews, documents, threads, comments, and the metadata strategy that keeps the engine generic." },
        { kind: :doc, slug: "hotwire-ui", title: "Hotwire UI", summary: "See how importmap, Turbo, Stimulus, and the shipped views work together in a Rails-only runtime." },
        { kind: :doc, slug: "configuration", title: "Configuration", summary: "Adjust actor resolution, authorization, layouts, and host-app integration points." },
        { kind: :doc, slug: "generators", title: "Generators", summary: "Install the engine, copy the shipped views, and understand what the generators create." },
        { kind: :doc, slug: "metadata-patterns", title: "Metadata Patterns", summary: "Carry pull request, revision, or file identifiers through Reviewkit without hard-coding integration columns." },
        { kind: :doc, slug: "cms-workflow", title: "CMS Workflow", summary: "Use Reviewkit for editorial and content review so teams can inspect exact copy and markup changes before promotion." },
        { kind: :doc, slug: "api-reference", title: "API Reference", summary: "Review the public services, models, helpers, routes, notifications, and extension points exposed by the gem." }
      ]
    },
    {
      title: "Integration Guides",
      items: [
        { kind: :doc, slug: "host-integration", title: "Host Integration", summary: "Follow a full end-to-end Rails integration from migration through review creation without reading the engine internals." },
        { kind: :doc, slug: "notifications-reference", title: "Notifications", summary: "See the exact ActiveSupport::Notifications events and payload fields emitted by Reviewkit models." },
        { kind: :doc, slug: "extension-cookbook", title: "Extension Cookbook", summary: "Use generated concerns to permit custom attributes, scope reviews, and customize controller behavior cleanly." },
        { kind: :doc, slug: "workflow-rules", title: "Workflow Rules", summary: "Understand review and thread statuses, transition helpers, and the guards Reviewkit enforces before finalizing a review." },
        { kind: :doc, slug: "troubleshooting", title: "Troubleshooting", summary: "Fix the most common setup, layout, embedding, authorization, and approval issues without diving into the source." }
      ]
    }
  ].freeze

  EXAMPLE_NAVIGATION_GROUPS = [
    {
      title: "Reference Examples",
      items: [
        { kind: :example, slug: "live-demo", title: "Live Demo", summary: "Open a seeded review inside the real mounted engine and inspect the shipped UI end to end." },
        { kind: :example, slug: "intraline-diff", title: "Intraline Diff", summary: "See where Reviewkit highlights focused word-level edits inside a changed line and where it intentionally falls back to whole-line emphasis for larger rewrites." },
        { kind: :example, slug: "embedded-frame", title: "Embedded Frame", summary: "Load a Reviewkit review into a Turbo Frame so the engine UI can live inside a host application page shell." },
        { kind: :example, slug: "review-metadata", title: "Review Metadata", summary: "See a Rails-oriented metadata payload and how it travels through reviews, documents, and threads." },
        { kind: :example, slug: "cms-review", title: "CMS Review", summary: "See how a CMS or editorial platform can turn entries and fields into reviewable Reviewkit documents before promotion." },
        { kind: :example, slug: "custom-layout", title: "Custom Layout", summary: "Render Reviewkit inside a host layout while keeping Hotwire assets and Tailwind styling intact." }
      ]
    }
  ].freeze

  NAVIGATION_GROUPS = (DOC_NAVIGATION_GROUPS + EXAMPLE_NAVIGATION_GROUPS).freeze

  DOC_PAGES = {
    "installation" => {
      title: "Installation",
      description: "Install Reviewkit into a Rails application, run the generator, and prepare the engine for review data.",
      template: "installation"
    },
    "quick-start" => {
      title: "Quick Start",
      description: "Create a review from virtual files, persist immutable diff snapshots, and render Git-like review pages immediately.",
      template: "quick_start"
    },
    "review-model" => {
      title: "Review Model",
      description: "Understand the Review, Document, ReviewThread, and Comment records that power the engine.",
      template: "review_model"
    },
    "hotwire-ui" => {
      title: "Hotwire UI",
      description: "Learn how Reviewkit uses importmap, Turbo, Stimulus, and Tailwind without a Node toolchain.",
      template: "hotwire_ui"
    },
    "configuration" => {
      title: "Configuration",
      description: "Configure authorization, actor lookup, layouts, and host-app integration behavior.",
      template: "configuration"
    },
    "generators" => {
      title: "Generators",
      description: "Review the install and view-copy generators and what they contribute to the host application.",
      template: "generators"
    },
    "metadata-patterns" => {
      title: "Metadata Patterns",
      description: "Model pull request numbers, revision IDs, and file identifiers inside Reviewkit metadata without leaking domain concepts into the schema.",
      template: "metadata_patterns"
    },
    "cms-workflow" => {
      title: "CMS Workflow",
      description: "Use Reviewkit as a content review surface so editors can inspect exact text, HTML, or Markdown changes before they are promoted.",
      template: "cms_workflow"
    },
    "api-reference" => {
      title: "API Reference",
      description: "Reference the main public APIs exposed by Reviewkit for review creation, rendering, and integration.",
      template: "api_reference"
    },
    "host-integration" => {
      title: "Host Integration",
      description: "Build a full host-side Reviewkit integration with custom attributes, generated concerns, and a clean review creation pipeline.",
      template: "host_integration"
    },
    "notifications-reference" => {
      title: "Notifications",
      description: "Reference the ActiveSupport::Notifications events emitted by reviews, threads, and comments, including their payload shape.",
      template: "notifications_reference"
    },
    "extension-cookbook" => {
      title: "Extension Cookbook",
      description: "Apply the generated model and controller concerns to common host-app customization tasks without monkey patches.",
      template: "extension_cookbook"
    },
    "workflow-rules" => {
      title: "Workflow Rules",
      description: "See how review and thread statuses move, which helper methods perform those transitions, and which guards are enforced.",
      template: "workflow_rules"
    },
    "troubleshooting" => {
      title: "Troubleshooting",
      description: "Resolve the most common Reviewkit setup, embedding, authorization, and workflow issues quickly.",
      template: "troubleshooting"
    }
  }.freeze

  EXAMPLE_PAGES = {
    "live-demo" => {
      title: "Live Demo",
      description: "Open a seeded review in the mounted Reviewkit engine and inspect the shipped Git-like review UI.",
      template: "live_demo"
    },
    "intraline-diff" => {
      title: "Intraline Diff",
      description: "See a live Reviewkit review that highlights focused edits inside changed lines and falls back to the normal line-level treatment when a rewrite changes most of the content.",
      template: "intraline_diff"
    },
    "embedded-frame" => {
      title: "Embedded Frame",
      description: "See how Reviewkit renders cleanly inside a Turbo Frame so host apps can embed reviews without using the full engine page shell.",
      template: "embedded_frame"
    },
    "review-metadata" => {
      title: "Review Metadata",
      description: "Walk through a realistic Rails-focused review payload and how it maps into Reviewkit records.",
      template: "review_metadata"
    },
    "cms-review" => {
      title: "CMS Review",
      description: "See how a CMS can normalize entries and fields into immutable Reviewkit documents before editorial approval and promotion.",
      template: "cms_review"
    },
    "custom-layout" => {
      title: "Custom Layout",
      description: "See how a host application can render Reviewkit inside its own layout while keeping the Hotwire entrypoint intact.",
      template: "custom_layout"
    }
  }.freeze

  class << self
    def navigation_groups
      NAVIGATION_GROUPS
    end

    def doc_navigation_groups
      DOC_NAVIGATION_GROUPS
    end

    def example_navigation_groups
      EXAMPLE_NAVIGATION_GROUPS
    end

    def doc!(slug)
      DOC_PAGES.fetch(slug.to_s)
    rescue KeyError
      raise ActionController::RoutingError, "Not Found"
    end

    def example!(slug)
      EXAMPLE_PAGES.fetch(slug.to_s)
    rescue KeyError
      raise ActionController::RoutingError, "Not Found"
    end
  end
end
