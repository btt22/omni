class RenameCoursesTable < ActiveRecord::Migration[6.1]
  def change
    rename_table :corsos, :courses
  end
end
