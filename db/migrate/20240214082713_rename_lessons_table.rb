class RenameLessonsTable < ActiveRecord::Migration[6.1]
  def change
    rename_table :leziones, :lessons
  end
end
