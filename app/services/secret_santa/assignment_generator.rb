module SecretSanta
  class AssignmentGenerator
    def initialize(employees, validator)
      @employees = employees
      @validator = validator
    end

    def generate!
      available = @employees.shuffle
      assignments = {}

      @employees.each do |giver|
        receiver = available.find { |r| @validator.valid?(giver, r) }

        raise "No valid assignment possible" unless receiver

        assignments[giver] = receiver
        available.delete(receiver)
      end

      assignments
    end
  end
end
