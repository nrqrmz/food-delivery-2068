require_relative 'base_repository'

class CustomerRepository < BaseRepository
  private

  def build_headers
    %w[id name address]
  end

  def build_row(element)
    [element.id, element.name, element.address]
  end

  def build_element(row)
    Customer.new(row)
  end
end
