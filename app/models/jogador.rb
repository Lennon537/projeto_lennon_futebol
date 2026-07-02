class Jogador < ApplicationRecord
  self.table_name = "jogadores"
  belongs_to :pessoa
  belongs_to :equipe

  has_many :capitao_equipes, dependent: :destroy

  def capitao?
    capitao_equipes.exists?(ativo: true)
  end
end