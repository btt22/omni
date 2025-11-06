class AddDefaulttoUid < ActiveRecord::Migration[6.1]
  def change
    change_column :users, :uid, :string, :default => SecureRandom.hex
  end
end
