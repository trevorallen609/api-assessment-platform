require 'minitest/autorun'
require 'csv'

def parse_single(data)
  CSV.parse(data, headers: true, header_converters: :symbol).first.to_h
end

<!-- Updated: 2024-10-09T09:43:00.640173 -->
