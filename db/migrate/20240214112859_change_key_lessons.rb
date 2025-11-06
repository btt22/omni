class ChangeKeyLessons < ActiveRecord::Migration[6.1]
  def change
        # Rimuovi la relazione belongs_to
        remove_reference :lessons, :course

        # Aggiungi nuovamente la relazione belongs_to
        add_reference :lessons, :course
  end
end
