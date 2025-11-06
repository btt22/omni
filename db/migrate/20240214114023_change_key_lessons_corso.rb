class ChangeKeyLessonsCorso < ActiveRecord::Migration[6.1]
  def change
    remove_reference :lessons, :corso
  end
end
