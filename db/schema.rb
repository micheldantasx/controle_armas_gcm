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

ActiveRecord::Schema[8.0].define(version: 2024_03_20_000000) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "armas", force: :cascade do |t|
    t.string "modelo", null: false
    t.string "registro", null: false
    t.boolean "emprestada", default: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "equipes", force: :cascade do |t|
    t.string "nome", null: false
    t.bigint "unidade_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["unidade_id"], name: "index_equipes_on_unidade_id"
  end

  create_table "guardas", force: :cascade do |t|
    t.string "nome_completo", null: false
    t.string "matricula", null: false
    t.string "numeracao_porte", null: false
    t.bigint "equipe_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["equipe_id"], name: "index_guardas_on_equipe_id"
  end

  create_table "movimentacoes", force: :cascade do |t|
    t.string "armeiro", null: false
    t.string "matricula_armeiro", null: false
    t.date "data", null: false
    t.time "hora", null: false
    t.integer "tipo", default: 0, null: false
    t.bigint "arma_id", null: false
    t.integer "quantidade_balas", default: 0, null: false
    t.string "calibre_municao", null: false
    t.integer "quantidade_carregadores", default: 0, null: false
    t.bigint "guarda_id", null: false
    t.string "porte_guarda", null: false
    t.string "matricula_guarda", null: false
    t.text "justificativa", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["arma_id"], name: "index_movimentacoes_on_arma_id"
    t.index ["guarda_id"], name: "index_movimentacoes_on_guarda_id"
  end

  create_table "unidades", force: :cascade do |t|
    t.string "nome", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  add_foreign_key "equipes", "unidades"
  add_foreign_key "guardas", "equipes"
  add_foreign_key "movimentacoes", "armas"
  add_foreign_key "movimentacoes", "guardas"
end
