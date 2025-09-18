require 'csv'

namespace :import do

    task :person => :environment do
        # puts "hello world"

        csv_file = "users.csv"

        CSV.foreach(csv_file, headers: true) do |row|
            first_name = row["first name"]            
            last_name = row["last name"]            
            age = row["age"]
        end
    end
end