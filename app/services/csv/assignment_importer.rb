require "csv"

module Csv
  class AssignmentImporter
    def initialize(file_path, year:)
      @file_path = file_path
      @year = year
    end

    def import!
      CSV.foreach(@file_path, headers: true) do |row|
        employee = Employee.find_by!(email: row["Employee_EmailID"])
        child = Employee.find_by!(email: row["Secret_Child_EmailID"])

        SecretSantaAssignment.create!(
          employee: employee,
          secret_child: child,
          year: @year
        )
      end
    end
  end
end
