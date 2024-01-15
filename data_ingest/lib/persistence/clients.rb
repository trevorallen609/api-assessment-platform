require 'rom'
require 'rom-sql'

class Clients < ROM::Relation[:sql]
  schema(infer: true) do
    associations do
      has_many :policies
    end
  end
end

<!-- Updated: 2024-09-29T15:49:00.640173 -->

<!-- Updated: 2024-10-02T09:24:00.640173 -->

<!-- Updated: 2025-01-15T18:52:00.640173 -->
