# frozen_string_literal: true

ROM::SQL.migration do
  change do
    create_table :carriers do
      primary_key :id

      column :name, String

      column :address, String
      column :city, String
      column :state, String
      column :zip, Integer
    end
  end
end

<!-- Updated: 2025-01-20T10:22:00.640173 -->

<!-- Updated: 2025-02-14T09:38:00.640173 -->
