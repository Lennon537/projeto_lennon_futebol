class CreatePessoas < ActiveRecord::Migration[8.1]
  def change
    create_table :pessoas do |t|
      t.string :nome
      t.decimal :altura
      t.string :telefone
      t.string :email
      t.date :data_nascimento

      t.timestamps
    end
  end
end
