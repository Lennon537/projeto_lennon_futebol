class Endereco < ApplicationRecord
  # O endereço "pertece a" uma pessoa (é aqui que o Rails procura o pessoa_id)
  belongs_to :pessoa
end