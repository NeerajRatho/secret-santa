require "csv"

module Csv
  class AssignmentExporter
    def initialize(assignments)
      @assignments = assignments
    end

    def export(file_path)
      CSV.open(file_path, "w") do |csv|
        csv << %w[
          Employee_Name
          Employee_EmailID
          Secret_Child_Name
          Secret_Child_EmailID
        ]

        @assignments.each do |giver, child|
          csv << [
            giver.name,
            giver.email,
            child.name,
            child.email
          ]
        end
      end
    end
  end
end
