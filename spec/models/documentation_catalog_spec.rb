# frozen_string_literal: true

require "rails_helper"

RSpec.describe DocumentationCatalog do
  it "returns documentation pages from the catalog" do
    page = described_class.doc!("installation")

    expect(page.fetch(:title)).to eq("Installation")
    expect(page.fetch(:template)).to eq("installation")
  end

  it "returns example pages from the catalog" do
    page = described_class.example!("intraline-diff")

    expect(page.fetch(:title)).to eq("Intraline Diff")
    expect(page.fetch(:description)).to include("falls back")
    expect(page.fetch(:template)).to eq("intraline_diff")
  end

  it "raises a routing error for unknown pages" do
    expect { described_class.doc!("missing") }.to raise_error(ActionController::RoutingError)
    expect { described_class.example!("missing") }.to raise_error(ActionController::RoutingError)
  end

  it "exposes separate navigation groups for docs and examples" do
    expect(described_class.doc_navigation_groups.flat_map { |group| group[:items] }.pluck(:kind).uniq).to eq([ :doc ])
    expect(described_class.example_navigation_groups.flat_map { |group| group[:items] }.pluck(:kind).uniq).to eq([ :example ])
  end
end
