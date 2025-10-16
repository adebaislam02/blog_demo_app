class AddFieldsToArticle < ActiveRecord::Migration[8.0]
  def change
    add_column :articles, :author, :string
    add_column :articles, :published, :boolean, default: false
  end
end
