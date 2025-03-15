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

ActiveRecord::Schema[7.1].define(version: 2025_03_10_225845) do
  create_table "armas", force: :cascade do |t|
    t.string "numero_serie"
    t.string "modelo"
    t.string "calibre"
    t.integer "unidade_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "status"
    t.index ["unidade_id"], name: "index_armas_on_unidade_id"
  end

  create_table "guardas", force: :cascade do |t|
    t.string "nome"
    t.string "matricula"
    t.integer "equipe_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["equipe_id"], name: "index_guardas_on_equipe_id"
  end

  create_table "movimentacoes", force: :cascade do |t|
    t.datetime "data_hora"
    t.integer "tipo"
    t.integer "arma_id", null: false
    t.integer "origem_id", null: false
    t.integer "destino_id", null: false
    t.integer "guarda_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.datetime "data_movimentacao"
    t.string "tipo_movimentacao"
    t.text "observacao"
    t.string "status"
    t.index ["arma_id"], name: "index_movimentacoes_on_arma_id"
    t.index ["destino_id"], name: "index_movimentacoes_on_destino_id"
    t.index ["guarda_id"], name: "index_movimentacoes_on_guarda_id"
    t.index ["origem_id"], name: "index_movimentacoes_on_origem_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "name", null: false
    t.string "email", null: false
    t.string "role", default: "user"
    t.string "encrypted_password", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "armas", "unidades"
  add_foreign_key "guardas", "equipes"
  add_foreign_key "movimentacoes", "armas"
  add_foreign_key "movimentacoes", "guardas"
  add_foreign_key "movimentacoes", "unidades", column: "destino_id"
  add_foreign_key "movimentacoes", "unidades", column: "origem_id"
end
