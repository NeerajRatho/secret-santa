require 'roo'

module Csv
  class EmployeeXlsxImporter
    def initialize(file_path)
      @xlsx = Roo::Spreadsheet.open(file_path)
    end

    def import!
      sheet = @xlsx.sheet(0)
      sheet.each_row_streaming(offset: 1) do |row|
        name  = row[0].value
        email = row[1].value

        Employee.find_or_create_by!(
          email: email,
          name: name
        )
      end
    end
  end
end
