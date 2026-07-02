class CapitaoToEquipe < ActiveRecord::Migration[7.1] # A sua versão do Rails pode ser diferente
  def change
    # Alteramos o foreign_key para apontar para a tabela :jogadores e permitimos null
    add_reference :equipes, :capitao, null: true, foreign_key: { to_table: :jogadores }
  end
end