# frozen_string_literal: true

class PagesController < ApplicationController
  def home
    @featured_review = DemoReviewCatalog.ensure!
  end
end
