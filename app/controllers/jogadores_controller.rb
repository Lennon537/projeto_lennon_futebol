class JogadoresController < ApplicationController
  def index
    @jogadores = Jogador.all
  end

  def show
    @jogador = Jogador.find(params[:id])
  end
end