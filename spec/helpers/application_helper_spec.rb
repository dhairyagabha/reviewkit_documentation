# frozen_string_literal: true

require "rails_helper"

RSpec.describe ApplicationHelper, type: :helper do
  it "renders inline code and highlighted code" do
    inline = helper.inline_code("reviewkit_assets")
    highlighted = helper.highlighted_code("Reviewkit::Reviews::Create.call", "ruby")

    expect(inline).to include("reviewkit_assets")
    expect(highlighted).to include("highlight")
  end

  it "builds navigation classes" do
    expect(helper.nav_link_classes("/", active: true)).to include("nav-link-active")
    expect(helper.nav_link_classes("/", active: false)).to include("nav-link")
  end

  it "selects the correct sidebar section from the path" do
    allow(helper.request).to receive(:path).and_return("/docs/installation")
    expect(helper.docs_section).to eq(:docs)
    expect(helper.docs_sidebar_eyebrow).to eq("Documentation")
    expect(helper.docs_sidebar_title).to eq("Reference guides")
    expect(helper.docs_navigation_groups).to eq(DocumentationCatalog.doc_navigation_groups)

    allow(helper.request).to receive(:path).and_return("/examples/live-demo")
    expect(helper.docs_section).to eq(:examples)
    expect(helper.docs_sidebar_eyebrow).to eq("Examples")
    expect(helper.docs_sidebar_title).to eq("Reference examples")
    expect(helper.docs_navigation_groups).to eq(DocumentationCatalog.example_navigation_groups)
  end

  it "builds navigation paths, page metadata, and demo routes" do
    doc_item = { kind: :doc, slug: "installation" }
    example_item = { kind: :example, slug: "intraline-diff" }

    expect(helper.navigation_path(doc_item)).to eq("/docs/installation")
    expect(helper.navigation_path(example_item)).to eq("/examples/intraline-diff")

    helper.instance_variable_set(:@page, { title: "Installation", description: "Install the engine.", template: "installation" })
    allow(helper.request).to receive(:path).and_return("/docs/installation")
    allow(helper).to receive(:content_for?).and_return(false)

    expect(helper.site_page_title).to eq("Installation | Reviewkit Documentation")
    expect(helper.site_page_name).to eq("Installation")
    expect(helper.site_page_description).to eq("Install the engine.")
    expect(helper.site_page_url).to eq("https://reviewkit.dhairyagabhawala.com/docs/installation")
    expect(helper.site_page_robots).to include("index,follow")
    expect(helper.site_open_graph_type).to eq("article")
    expect(helper.site_social_image_url).to eq("https://reviewkit.dhairyagabhawala.com/brand/reviewkit-icon.png")
    expect(helper.site_page_last_modified_at).to be_present

    structured_data = JSON.parse(helper.site_structured_data)
    graph = structured_data.fetch("@graph")
    page_node = graph.find { |node| node["@id"] == "https://reviewkit.dhairyagabhawala.com/docs/installation#page" }
    software_node = graph.find { |node| node["@id"] == "https://reviewkit.dhairyagabhawala.com#software" }
    breadcrumb_node = graph.find { |node| node["@id"] == "https://reviewkit.dhairyagabhawala.com/docs/installation#breadcrumb" }

    expect(page_node.fetch("@type")).to eq("TechArticle")
    expect(page_node.fetch("dateModified")).to eq(helper.site_page_last_modified_at)
    expect(software_node.fetch("@type")).to eq("SoftwareSourceCode")
    expect(breadcrumb_node.fetch("itemListElement").map { |item| item.fetch("name") }).to eq([ "Home", "Documentation", "Installation" ])

    expect(helper.demo_review_path).to match(%r{\A/demo/reviews/\d+\z})
    expect(helper.demo_review_path_for(DemoReviewCatalog::INTRALINE_REFERENCE)).to match(%r{\A/demo/reviews/\d+\z})
    expect(helper.demo_review_path_for(DemoReviewCatalog::INTRALINE_REFERENCE, frame_id: "reviewkit_review_intraline"))
      .to match(%r{\A/demo/reviews/\d+\?reviewkit_frame_id=reviewkit_review_intraline\z})
    expect(helper.demo_reviews_path).to eq("/demo/reviews")
  end

  it "supports landing-page content_for metadata overrides" do
    allow(helper).to receive(:content_for?).with(:page_title).and_return(true)
    allow(helper).to receive(:content_for?).with(:page_description).and_return(true)
    allow(helper).to receive(:content_for).with(:page_title).and_return("Reviewkit Documentation")
    allow(helper).to receive(:content_for).with(:page_description).and_return("Reviewkit overview.")

    expect(helper.site_page_title).to eq("Reviewkit Documentation")
    expect(helper.site_page_description).to eq("Reviewkit overview.")
  end

  it "marks mounted demo pages as noindex" do
    allow(helper.request).to receive(:path).and_return("/demo/reviews/4")

    expect(helper.site_page_robots).to eq("noindex,follow")
    expect(helper.site_open_graph_type).to eq("website")
  end
end
