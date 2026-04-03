# frozen_string_literal: true

class RobotsController < ApplicationController
  layout false

  def show
    render formats: :text
  end
end
