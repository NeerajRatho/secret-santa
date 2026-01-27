class CreateSecretSantaAssignments < ActiveRecord::Migration[8.1]
  def change
    create_table :secret_santa_assignments do |t|
      t.references :employee, null: false, foreign_key: true

      t.references :secret_child,
                   null: false,
                   foreign_key: { to_table: :employees }

      t.integer :year, null: false
      t.timestamps
    end
  end
end
