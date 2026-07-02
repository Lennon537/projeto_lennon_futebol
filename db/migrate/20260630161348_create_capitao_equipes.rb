class CreateCapitaoEquipes < ActiveRecord::Migration[8.0]
  def change
    create_table :capitao_equipes do |t|
      t.references :equipe, null: false, foreign_key: true
      t.references :jogador, null: false, foreign_key: true

      t.boolean :ativo
      t.date :data_inicio
      t.date :data_fim
      t.string :motivo_troca

      t.timestamps
    end
  end
end