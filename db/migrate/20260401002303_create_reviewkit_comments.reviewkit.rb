# frozen_string_literal: true

# This migration comes from reviewkit (originally 20260331181800)
class CreateReviewkitComments < ActiveRecord::Migration[8.1]
  def change
    create_table :reviewkit_comments do |t|
      t.references :review_thread, null: false, foreign_key: { to_table: :reviewkit_review_threads }
      t.string :author_gid
      t.text :body, null: false
      t.datetime :edited_at
      t.json :metadata, null: false, default: {}

      t.timestamps
    end
  end
end
