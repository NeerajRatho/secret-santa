module SecretSanta
  class ConstraintValidator
    def initialize(previous_assignments)
      @previous_pairs = previous_assignments.map do |a|
        [a.employee_id, a.secret_child_id]
      end.to_set
    end

    def valid?(giver, receiver)
      giver.id != receiver.id &&                     
      giver.name != receiver.name &&                 
      !@previous_pairs.include?([giver.id, receiver.id])
    end
  end
end
