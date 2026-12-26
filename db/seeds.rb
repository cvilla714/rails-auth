# Example data for running the app on your computer
return if Rails.env.production?

user = User.find_or_create_by!(email: 'luffy@onepiece.com') do |new_user|
  new_user.name = 'Luffy'
  new_user.password = 'local-only-password'
end

if user.expenses.none?
  year = Date.current.year
  [
    ['New TV', 599, 1], ['Steam subscription', 59.99, 2], ['Paid water bill', 59.5, 3],
    ['Paid cell phone bill', 64, 3], ['New Nintendo Switch', 314, 4], ['Paid car repair', 519, 6],
    ['Walmart groceries', 137.25, 10], ['Tickets for movie', 57, 12]
  ].each { |title, amount, month| user.expenses.create!(title:, amount:, date: Date.new(year, month, 14)) }
end
