# frozen_string_literal: true

ROM::SQL.migration do
  change do
    create_table :clients do
      primary_key :id

      column :name, String
      column :description, String

      column :address, String
      column :city, String
      column :state, String

      column :division, String
      column :major_group, Integer
      column :industry_group, Integer
      column :sic, Integer
    end
  end
end

<!-- Updated: 2024-09-05T10:54:00.640173 -->

<!-- Updated: 2024-09-29T17:59:00.640173 -->
