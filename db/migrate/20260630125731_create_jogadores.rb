class CreateJogadores < ActiveRecord::Migration[8.1]
  def change
    create_table :jogadores do |t|
      t.references :pessoa, null: false, foreign_key: true
      t.string :posicao
      t.integer :numero_camisa

      t.timestamps
    end
  end
end
