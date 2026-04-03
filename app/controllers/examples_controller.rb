# frozen_string_literal: true

class ExamplesController < ApplicationController
  before_action :set_page
  before_action :set_featured_review

  def show
    render @page.fetch(:template)
  end

  private

  def set_page
    @page = DocumentationCatalog.example!(params[:slug])
  end

  def set_featured_review
    @featured_review = DemoReviewCatalog.ensure!
  end
end
