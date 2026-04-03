require "rouge"
require "json"
require "uri"

module ApplicationHelper
  include Reviewkit::ApplicationHelper

  SITE_TITLE = "Reviewkit Documentation"
  SITE_DESCRIPTION = "Official documentation for Reviewkit, the Rails-native review engine for immutable diff snapshots, threaded line comments, and application-defined metadata."
  SITE_AUTHOR = "Dhairya Gabhawala"

  def landing_page?
    current_page?(root_path)
  end

  def full_width_shell?
    landing_page? || request.path.start_with?("/demo")
  end

  def docs_navigation_groups
    docs_section == :examples ? DocumentationCatalog.example_navigation_groups : DocumentationCatalog.doc_navigation_groups
  end

  def docs_section
    request.path.start_with?("/examples") ? :examples : :docs
  end

  def docs_sidebar_eyebrow
    docs_section == :examples ? "Examples" : "Documentation"
  end

  def docs_sidebar_title
    docs_section == :examples ? "Reference examples" : "Reference guides"
  end

  def navigation_path(item)
    item[:kind] == :doc ? doc_path(item[:slug]) : example_path(item[:slug])
  end

  def nav_link_classes(_path, active:)
    [ "nav-link", ("nav-link-active" if active) ].compact.join(" ")
  end

  def sidebar_link_classes(item)
    [ "sidebar-link", ("sidebar-link-active" if current_page?(navigation_path(item))) ].compact.join(" ")
  end

  def sidebar_link_active?(item)
    current_page?(navigation_path(item))
  end

  def site_page_title
    page_name = site_page_name
    return page_name if page_name == SITE_TITLE

    "#{page_name} | #{SITE_TITLE}"
  end

  def site_page_description
    return content_for(:page_description) if content_for?(:page_description)
    return SITE_DESCRIPTION unless defined?(@page) && @page.present?

    @page.fetch(:description)
  end

  def site_url
    Rails.application.config.x.site_url.presence || "https://reviewkit.dhairyagabhawala.com"
  end

  def project_source_url
    "https://github.com/dhairyagabha/reviewkit"
  end

  def project_rubygems_url
    "https://rubygems.org/gems/reviewkit"
  end

  def site_page_url
    URI.join(site_url, request.path).to_s
  end

  def site_page_name
    return content_for(:page_title) if content_for?(:page_title)
    return SITE_TITLE unless defined?(@page) && @page.present?

    @page.fetch(:title)
  end

  def site_page_robots
    return "noindex,follow" if request.path.start_with?("/demo")

    "index,follow,max-image-preview:large,max-snippet:-1,max-video-preview:-1"
  end

  def site_open_graph_type
    docs_article_page? ? "article" : "website"
  end

  def site_brand_icon_path
    "/brand/reviewkit-icon.png"
  end

  def site_brand_wordmark_path
    "/brand/reviewkit-wordmark-dark.png"
  end

  def site_brand_lockup_path
    site_brand_icon_path
  end

  def site_brand_lockup_reverse_path
    site_brand_icon_path
  end

  def site_social_image_path
    site_brand_icon_path
  end

  def site_social_image_url
    URI.join(site_url, site_social_image_path).to_s
  end

  def site_social_image_alt
    "Reviewkit brand icon on a light documentation-site background"
  end

  def site_page_last_modified_at
    template_path = site_page_template_path
    return unless template_path&.exist?

    template_path.mtime.utc.iso8601
  end

  def site_breadcrumbs
    crumbs = [ { name: "Home", url: site_url } ]

    if request.path.start_with?("/docs")
      crumbs << { name: "Documentation", url: URI.join(site_url, "/docs").to_s }
    elsif request.path.start_with?("/examples")
      crumbs << { name: "Examples", url: URI.join(site_url, "/examples").to_s }
    end

    crumbs << { name: site_page_name, url: site_page_url } unless landing_page?
    crumbs
  end

  def site_structured_data
    {
      "@context" => "https://schema.org",
      "@graph" => [
        site_structured_organization,
        site_structured_website,
        site_structured_software,
        site_structured_page,
        site_structured_breadcrumbs
      ].compact
    }.to_json
  end

  def schema_type_for_page
    return "TechArticle" if docs_article_page?

    "WebPage"
  end

  def inline_code(text, classes: nil)
    content_tag(:code, text, class: [ "rounded-md bg-slate-100 px-1.5 py-0.5 font-mono text-[0.92em] text-slate-900", classes ].compact.join(" "))
  end

  def highlighted_code(code, language)
    lexer = Rouge::Lexer.find_fancy(language.to_s, code.to_s) || Rouge::Lexers::PlainText.new
    formatter = Rouge::Formatters::HTMLLegacy.new(css_class: "highlight")
    formatter.format(lexer.lex(code.to_s)).html_safe
  end

  def code_highlight_styles
    @code_highlight_styles ||= Rouge::Themes::ThankfulEyes.render(scope: ".code-shell .highlight")
  end

  def demo_review(external_reference = DemoReviewCatalog::PRIMARY_REFERENCE)
    demo_review_for(external_reference)
  end

  def demo_review_for(external_reference)
    @demo_reviews ||= {}
    @demo_reviews[external_reference.to_s] ||= DemoReviewCatalog.fetch!(external_reference)
  end

  def demo_review_path(external_reference = DemoReviewCatalog::PRIMARY_REFERENCE, frame_id: nil)
    demo_review_path_for(external_reference, frame_id: frame_id)
  end

  def demo_review_path_for(external_reference, frame_id: nil)
    route_params = {}
    route_params[:reviewkit_frame_id] = frame_id if frame_id.present?

    reviewkit_demo.review_path(demo_review_for(external_reference), route_params)
  end

  def demo_reviews_path
    reviewkit_demo.reviews_path
  end

  private

  def docs_article_page?
    request.path.start_with?("/docs") || request.path.start_with?("/examples")
  end

  def site_page_template_path
    return Rails.root.join("app/views/pages/home.html.erb") if landing_page?
    return unless defined?(@page) && @page.present?

    section =
      if request.path.start_with?("/docs")
        "docs"
      elsif request.path.start_with?("/examples")
        "examples"
      end

    return unless section.present?

    Rails.root.join("app/views/#{section}/#{@page.fetch(:template)}.html.erb")
  end

  def site_structured_organization
    {
      "@type" => "Organization",
      "@id" => "#{site_url}#organization",
      "name" => "Reviewkit",
      "url" => site_url,
      "logo" => {
        "@type" => "ImageObject",
        "url" => URI.join(site_url, site_brand_icon_path).to_s
      }
    }
  end

  def site_structured_website
    {
      "@type" => "WebSite",
      "@id" => "#{site_url}#website",
      "name" => SITE_TITLE,
      "url" => site_url,
      "description" => SITE_DESCRIPTION,
      "publisher" => { "@id" => "#{site_url}#organization" },
      "about" => { "@id" => "#{site_url}#software" }
    }
  end

  def site_structured_software
    {
      "@type" => "SoftwareSourceCode",
      "@id" => "#{site_url}#software",
      "name" => "Reviewkit",
      "description" => "Rails-native review engine for immutable diff snapshots, threaded line comments, and metadata-driven review workflows.",
      "codeRepository" => project_source_url,
      "downloadUrl" => project_rubygems_url,
      "programmingLanguage" => "Ruby",
      "runtimePlatform" => "Ruby on Rails"
    }
  end

  def site_structured_page
    {
      "@type" => schema_type_for_page,
      "@id" => "#{site_page_url}#page",
      "name" => site_page_name,
      "headline" => site_page_name,
      "url" => site_page_url,
      "description" => site_page_description,
      "author" => { "@type" => "Person", "name" => SITE_AUTHOR },
      "publisher" => { "@id" => "#{site_url}#organization" },
      "isPartOf" => { "@id" => "#{site_url}#website" },
      "about" => { "@id" => "#{site_url}#software" },
      "primaryImageOfPage" => {
        "@type" => "ImageObject",
        "url" => site_social_image_url
      },
      "dateModified" => site_page_last_modified_at,
      "breadcrumb" => { "@id" => "#{site_page_url}#breadcrumb" }
    }.compact
  end

  def site_structured_breadcrumbs
    {
      "@type" => "BreadcrumbList",
      "@id" => "#{site_page_url}#breadcrumb",
      "itemListElement" => site_breadcrumbs.each_with_index.map do |crumb, index|
        {
          "@type" => "ListItem",
          "position" => index + 1,
          "name" => crumb.fetch(:name),
          "item" => crumb.fetch(:url)
        }
      end
    }
  end
end
