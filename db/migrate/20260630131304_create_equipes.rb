class CreateEquipes < ActiveRecord::Migration[8.1]
  def change
    create_table :equipes do |t|
      t.string :nome
      t.string :cor_uniforme
      t.text :observacao

      t.timestamps
    end
  end
end
