class BaseRepository
  def initialize(csv_filepath)
    @csv_filepath = csv_filepath
    @elements = []
    @next_id = 1

    load_csv if File.exist?(@csv_filepath)
  end

  def all
    @elements
  end

  def create(element)
    element.id = @next_id
    @elements << element
    @next_id += 1

    save_csv
  end

  def find(element_id)
    @elements.find { |element| element.id == element_id }
  end

  private

  def save_csv
    CSV.open(@csv_filepath, 'wb') do |csv|
      csv << build_headers

      @elements.each do |element|
        csv << build_row(element)
      end
    end
  end

  def load_csv
    CSV.foreach(@csv_filepath, headers: :first_row, header_converters: :symbol) do |row|
      row[:id] = row[:id].to_i # cast from string to integer

      @elements << build_element(row)
    end
    @next_id = @elements.empty? ? 1 : @elements.last.id + 1
  end
end
