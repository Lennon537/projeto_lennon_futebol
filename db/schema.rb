# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_06_30_161348) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "capitao_equipes", force: :cascade do |t|
    t.boolean "ativo"
    t.datetime "created_at", null: false
    t.date "data_fim"
    t.date "data_inicio"
    t.bigint "equipe_id", null: false
    t.bigint "jogador_id", null: false
    t.string "motivo_troca"
    t.datetime "updated_at", null: false
    t.index ["equipe_id"], name: "index_capitao_equipes_on_equipe_id"
    t.index ["jogador_id"], name: "index_capitao_equipes_on_jogador_id"
  end

  create_table "enderecos", force: :cascade do |t|
    t.string "bairro"
    t.string "cep"
    t.string "cidade"
    t.datetime "created_at", null: false
    t.string "estado"
    t.string "numero"
    t.bigint "pessoa_id", null: false
    t.string "rua"
    t.datetime "updated_at", null: false
    t.index ["pessoa_id"], name: "index_enderecos_on_pessoa_id"
  end

  create_table "equipes", force: :cascade do |t|
    t.bigint "capitao_id"
    t.string "cor_uniforme"
    t.datetime "created_at", null: false
    t.string "nome"
    t.text "observacao"
    t.datetime "updated_at", null: false
    t.index ["capitao_id"], name: "index_equipes_on_capitao_id"
  end

  create_table "jogadores", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "equipe_id", null: false
    t.integer "numero_camisa"
    t.bigint "pessoa_id", null: false
    t.string "posicao"
    t.datetime "updated_at", null: false
    t.index ["equipe_id"], name: "index_jogadores_on_equipe_id"
    t.index ["pessoa_id"], name: "index_jogadores_on_pessoa_id"
  end

  create_table "pessoas", force: :cascade do |t|
    t.decimal "altura"
    t.datetime "created_at", null: false
    t.date "data_nascimento"
    t.string "email"
    t.string "nome"
    t.string "telefone"
    t.datetime "updated_at", null: false
  end

  add_foreign_key "capitao_equipes", "equipes"
  add_foreign_key "capitao_equipes", "jogadores"
  add_foreign_key "enderecos", "pessoas"
  add_foreign_key "equipes", "jogadores", column: "capitao_id"
  add_foreign_key "jogadores", "equipes"
  add_foreign_key "jogadores", "pessoas"
end
