# frozen_string_literal: true

class DocsController < ApplicationController
  before_action :set_page

  def show
    render @page.fetch(:template)
  end

  private

  def set_page
    @page = DocumentationCatalog.doc!(params[:slug])
  end
end
