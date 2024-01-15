require 'rom'
require 'rom-sql'

class Clients < ROM::Relation[:sql]
  schema(:clients, infer: true) do
    associations do
      has_many :policies
    end
  end

  def with_policies
    combine(:policies)
  end
end

class ClientRepository < ROM::Repository[:clients]
  commands :create

  def get_paged(page: 0, count: 50)
    clients.limit(count).offset(page * count)
  end

  def find(id)
    clients.by_pk(id)
  end

  def count
    clients.count
  end

  def create_or_update(attributes)
    record = !clients.by_pk(attributes[:id]).one.nil?

    if record
      clients.by_pk(attributes[:id]).changeset(:update, attributes).commit
    else
      clients.changeset(:create, attributes).commit
    end
  end
end

<!-- Updated: 2024-10-23T11:08:00.640173 -->

<!-- Updated: 2024-12-19T14:28:00.640173 -->
