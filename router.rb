# TODO: implement the router of your app.

class Router
  def initialize(meals_controller, customers_controller)
    @meals_controller = meals_controller
    @customers_controller = customers_controller
    @running = true
  end

  OPTIONS = [
    'add a new meal',
    'list all the meals',
    'add a new customer',
    'list all the customers',
    'exit'
  ]

  def run
    while @running
      welcome
      user_action = print_menu_get_action
      disptach(user_action)
    end
  end

  private

  def disptach(action)
    print `clear`
    case action
    when 1 then @meals_controller.add
    when 2 then @meals_controller.list
    when 3 then @customers_controller.add
    when 4 then @customers_controller.list
    when 5 then stop!
    else
      puts 'Choose a valid option'
    end
  end

  def print_menu_get_action
    OPTIONS.each_with_index do |option, index|
      puts "#{index + 1} - #{option}"
    end
    puts '-' * 28
    gets.chomp.to_i
  end

  def welcome
    puts
    puts '-' * 28
    puts 'Welcome to Food Delivery 1.0'
    puts '-' * 28
  end

  def stop!
    @running = false
  end
end
