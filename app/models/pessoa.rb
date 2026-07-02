class Pessoa < ApplicationRecord
  # A pessoa "tem um" endereço. Se a pessoa for apagada, o endereço também será (:destroy)
  has_one :endereco, dependent: :destroy
  
  has_one :jogador, dependent: :destroy
end