class Equipe < ApplicationRecord
  has_many :jogadores, dependent: :nullify
  has_many :capitao_equipes, dependent: :destroy

  def capitao_atual
    capitao_equipes.find_by(ativo: true)&.jogador
  end
end