class AddProvidertoUser < ActiveRecord::Migration[6.1]
  def change
    add_column :users, :provider, :string, :default => "lam"
  end
end
