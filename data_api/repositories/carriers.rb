require 'rom'
require 'rom-sql'

class Carriers < ROM::Relation[:sql]
  schema(:carriers, infer: true) do
    associations do
      has_many :policies
    end
  end
end

class CarrierRepository < ROM::Repository[:carriers]
  def count
    carriers.count
  end
end

<!-- Updated: 2024-09-10T16:55:00.640173 -->

<!-- Updated: 2024-11-04T16:35:00.640173 -->
