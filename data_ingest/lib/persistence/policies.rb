require 'rom'
require 'rom-sql'

class Policies < ROM::Relation[:sql]
  schema(infer: true) do
    associations do
      belongs_to :client, foreign_key: :client_id
      belongs_to :carrier, foreign_key: :carrier_id
    end
  end
end

<!-- Updated: 2024-11-07T09:15:00.640173 -->

<!-- Updated: 2024-12-18T17:50:00.640173 -->

<!-- Updated: 2025-01-30T10:54:00.640173 -->
