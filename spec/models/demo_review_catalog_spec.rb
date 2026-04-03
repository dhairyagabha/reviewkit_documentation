# frozen_string_literal: true

require "rails_helper"

RSpec.describe DemoReviewCatalog do
  it "creates an idempotent demo review with documents and threads" do
    first = described_class.ensure!
    second = described_class.ensure!

    expect(first.id).to eq(second.id)
    expect(first.documents.count).to eq(3)
    expect(first.review_threads.count).to eq(2)
    expect(first.metadata.fetch("pull_request")).to eq("PR-204")
  end

  it "seeds a dedicated intraline diff example review" do
    review = described_class.fetch!(described_class::INTRALINE_REFERENCE)
    changed_rows = review.documents.flat_map(&:diff_rows).select { |row| row["kind"] == "changed" }
    highlighted_rows = changed_rows.select do |row|
      inline_changes = row["inline_changes"] || {}
      Array(inline_changes["old"]).any? || Array(inline_changes["new"]).any?
    end
    whole_line_rows = changed_rows.reject { |row| row.key?("inline_changes") }

    expect(review.title).to eq("Invoice summary copy polish")
    expect(review.documents.count).to eq(2)
    expect(highlighted_rows).not_to be_empty
    expect(whole_line_rows).not_to be_empty
  end
end
