require 'csv'

namespace :foo do

    task :bar => :environment do
        # puts "hello world"

        csv_file = "users.csv"

        CSV.foreach(csv_file, headers: true) do |row|
            first_name = row["first name"]            
            last_name = row["last name"]            
            age = row["age"]

            user = User.new(first_name: first_name, last_name: last_name, age: age)
            user.save!
        end
    end
end