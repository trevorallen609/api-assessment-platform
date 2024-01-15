require 'rom'
require 'rom-sql'

class Carriers < ROM::Relation[:sql]
  schema(infer: true) do
    associations do
      has_many :policies
    end
  end
end

<!-- Updated: 2024-11-04T17:28:00.640173 -->

<!-- Updated: 2024-11-14T12:50:00.640173 -->
