class DropTablesCoursesLessons < ActiveRecord::Migration[6.1]
  def change
    drop_table :courses
    drop_table :lessons
  end
  def down
    raise ActiveRecord::IrreversibleMigration
  end
end
