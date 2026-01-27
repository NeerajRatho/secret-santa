namespace :secret_santa do
  desc "Generate Secret Santa assignments"
  task generate: :environment do
    year = Time.current.year

    employees = Employee.all
    previous = SecretSantaAssignment.where(year: year - 1)

    validator = SecretSanta::ConstraintValidator.new(previous)
    generator = SecretSanta::AssignmentGenerator.new(employees, validator)

    assignments = generator.generate!

    assignments.each do |giver, child|
      SecretSantaAssignment.create!(
        employee: giver,
        secret_child: child,
        year: year
      )
    end

    exporter = Csv::AssignmentExporter.new(assignments)
    exporter.export("secret_santa_#{year}.csv")

    puts "Secret Santa CSV generated!"
  end
end
