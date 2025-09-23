require 'csv'

namespace :import do

    task :person => :environment do
        csv_file = "users.csv"

        CSV.foreach(csv_file, headers: true) do |row|
            first_name = row["first name"]            
            last_name = row["last name"]            
            age = row["age"]
        end
    end

    task :internet_usage => :environment do
        csv_file = "internet_usage.csv"

        CSV.foreach(csv_file, headers: true) do |row|
            region = row["Region/Country/Area"]
            year = row["Year"]
            percentage = row["Percentage of individuals using the internet"]
            source = row["Source"]
            InternetUsage.create!(region: region, year: year, percentage: percentage, source: source)
        end
    end
end