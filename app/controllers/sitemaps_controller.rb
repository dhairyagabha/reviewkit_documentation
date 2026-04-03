class SitemapsController < ApplicationController
  def show
    @entries = [
      sitemap_entry("/", "app/views/pages/home.html.erb", changefreq: "weekly", priority: "1.0"),
      *DocumentationCatalog::DOC_PAGES.map do |slug, page|
        sitemap_entry(main_app.doc_path(slug), "app/views/docs/#{page.fetch(:template)}.html.erb")
      end,
      *DocumentationCatalog::EXAMPLE_PAGES.map do |slug, page|
        sitemap_entry(main_app.example_path(slug), "app/views/examples/#{page.fetch(:template)}.html.erb")
      end
    ]
  end

  private

  def sitemap_entry(path, template_path, changefreq: "monthly", priority: "0.8")
    {
      path: path,
      changefreq: changefreq,
      priority: priority,
      last_modified: Rails.root.join(template_path).mtime.utc.iso8601
    }
  end
end
