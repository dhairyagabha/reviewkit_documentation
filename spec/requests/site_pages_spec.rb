# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Site pages", type: :request do
  it "renders the home page" do
    get root_path

    expect(response).to have_http_status(:ok)
    expect(response.body).to include("<title>Reviewkit Documentation</title>")
    expect(response.body).to include("Git-like diff review for Rails applications")
    expect(response.body).to include("Open Engine Demo")
    expect(response.body).to include("/manifest.webmanifest")
    expect(response.body).to include("/brand/reviewkit-icon.png")
    expect(response.body).to include("/brand/reviewkit-icon.png")
    expect(response.body).to include("\"SoftwareSourceCode\"")
  end

  it "renders every documentation page" do
    DocumentationCatalog::DOC_PAGES.each_key do |slug|
      get doc_path(slug)

      expect(response).to have_http_status(:ok), "expected #{slug} to render successfully"
    end
  end

  it "renders every example page" do
    DocumentationCatalog::EXAMPLE_PAGES.each_key do |slug|
      get example_path(slug)

      expect(response).to have_http_status(:ok), "expected #{slug} to render successfully"
    end
  end

  it "redirects the section index routes to their first pages" do
    get "/docs"
    expect(response).to have_http_status(:moved_permanently)
    expect(response).to redirect_to("/docs/installation")

    get "/examples"
    expect(response).to have_http_status(:moved_permanently)
    expect(response).to redirect_to("/examples/live-demo")
  end

  it "mounts the live demo engine routes" do
    review = DemoReviewCatalog.ensure!

    get reviewkit_demo.reviews_path

    expect(response).to have_http_status(:ok)
    expect(response.body).to include(review.title)
  end

  it "renders the mounted demo inside the site chrome" do
    review = DemoReviewCatalog.ensure!

    get reviewkit_demo.review_path(review)

    expect(response).to have_http_status(:ok)
    expect(response.body).to include("Reviewkit Documentation")
    expect(response.body).to include('content="noindex,follow"')
    expect(response.body).to include("System")
    expect(response.body).to include("Edit comment")
  end

  it "renders robots.txt from the app with the canonical sitemap URL" do
    get robots_path(format: :text)

    expect(response).to have_http_status(:ok)
    expect(response.media_type).to eq("text/plain")
    expect(response.body).to include("User-agent: *")
    expect(response.body).to include("Sitemap: https://reviewkit.dhairyagabhawala.com/sitemap.xml")
  end

  it "renders the intraline diff example with a dedicated seeded review" do
    review = DemoReviewCatalog.fetch!(DemoReviewCatalog::INTRALINE_REFERENCE)

    get example_path("intraline-diff")

    expect(response).to have_http_status(:ok)
    expect(response.body).to include("Highlight the exact fragment when a line is still mostly the same")
    expect(response.body).to include("shares at least half of its non-whitespace content")
    expect(response.body).to include(review.external_reference)
    expect(response.body).to include(reviewkit_demo.review_path(review))
    expect(response.body).to include("Open Intraline Review")
    expect(response.body).not_to include("Loading intraline diff example")
  end

  it "renders the embedded frame example without nesting a live review frame" do
    get example_path("embedded-frame")

    expect(response).to have_http_status(:ok)
    expect(response.body).to include("Render a Reviewkit review inside a Turbo Frame")
    expect(response.body).to include("Open Review Route")
    expect(response.body).not_to include('<turbo-frame id="reviewkit_review_embed"')
  end

  it "renders sitemap.xml with core site URLs" do
    get sitemap_path(format: :xml)

    expect(response).to have_http_status(:ok)
    expect(response.media_type).to eq("application/xml")
    expect(response.body).to include("https://reviewkit.dhairyagabhawala.com/")
    expect(response.body).to include("https://reviewkit.dhairyagabhawala.com/docs/installation")
    expect(response.body).to include("https://reviewkit.dhairyagabhawala.com/examples/live-demo")
    expect(response.body).to include("<lastmod>")
  end
end
