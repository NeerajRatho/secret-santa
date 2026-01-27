Project Setup 
  git clone
  cd secret_santa
  bundle install
  rails db:create
  rails db:migrate

Run the Application

  CSV/XLSX file formate
    Employee_Name,Employee_EmailID
    John Doe,john@example.com
    Jane Smith,jane@example.com
  
  Import Employee:-
    rails runner "Csv::EmployeeImporter.new('employees.csv').import!"
    or
    rails runner "Csv::EmployeeXlsxImporter.new('c:/Users/xyz/Downloads/employee-list.xlsx').import!"
  
  
  Generate Secret Santa Assignments:-
    rails secret_santa:generate
  
  Output in project folder
    secret_santa_2026.csv
