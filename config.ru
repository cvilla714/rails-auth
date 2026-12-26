require_relative 'config/environment'

# Create or update the tables when the server starts
ActiveRecord::Tasks::DatabaseTasks.migrate if Rails.env.production?

run Rails.application
Rails.application.load_server
