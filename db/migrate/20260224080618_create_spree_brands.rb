class CreateSpreeBrands < ActiveRecord::Migration[8.0]
  def change
    create_table :spree_brands do |t|
      t.string :name

      t.timestamps
    end
    add_index :spree_brands, :name
  end
end
