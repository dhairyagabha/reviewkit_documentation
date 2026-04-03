Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  root "pages#home"
  get "/robots.txt", to: "robots#show", defaults: { format: :text }, as: :robots
  get "/sitemap.xml", to: "sitemaps#show", defaults: { format: :xml }, as: :sitemap

  get "/docs", to: redirect("/docs/installation", status: 301)
  get "/docs/:slug", to: "docs#show", as: :doc

  get "/examples", to: redirect("/examples/live-demo", status: 301)
  get "/examples/:slug", to: "examples#show", as: :example

  mount Reviewkit::Engine => "/demo", as: :reviewkit_demo
end
