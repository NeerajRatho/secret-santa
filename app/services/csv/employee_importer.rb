require "csv"

module Csv
  class EmployeeImporter
    def initialize(file_path)
      @file_path = file_path
    end

    def import!
      CSV.foreach(@file_path, headers: true) do |row|
        Employee.find_or_create_by!(
          email: row["Employee_EmailID"]
        ) do |e|
          e.name = row["Employee_Name"]
        end
      end
    rescue => e
      raise "Employee CSV Error: #{e.message}"
    end
  end
end
