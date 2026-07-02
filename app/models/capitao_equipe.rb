class CapitaoEquipe < ApplicationRecord
  belongs_to :equipe
  belongs_to :jogador
end