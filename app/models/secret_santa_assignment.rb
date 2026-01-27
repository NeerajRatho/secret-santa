class SecretSantaAssignment < ApplicationRecord
  belongs_to :employee
  belongs_to :secret_child, class_name: "Employee"

  validates :employee_id, uniqueness: { scope: :year }
  validates :secret_child_id, uniqueness: { scope: :year }
end
