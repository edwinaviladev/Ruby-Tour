# frozen_string_literal: true

# 01_classes.rb
# Tema: Clases y objetos
# Nivel: Básico
#
# Una clase funciona como una plantilla para crear objetos.
# Los objetos creados a partir de una clase se llaman instancias.

class User
end

user = User.new

puts user
puts user.class
puts user.is_a?(User)

puts "-" * 40

# initialize se ejecuta automáticamente al crear una instancia.

class Product
  def initialize(name, price)
    @name = name
    @price = price
  end

  def show_information
    puts "Producto: #{@name}"
    puts format("Precio: $%.2f", @price)
  end
end

keyboard = Product.new("Teclado mecánico", 1_299.99)
mouse = Product.new("Mouse inalámbrico", 599.50)

keyboard.show_information

puts

mouse.show_information

puts "-" * 40

# Cada objeto mantiene sus propios datos.

class Counter
  def initialize
    @value = 0
  end

  def increment
    @value += 1
  end

  def show
    puts "Valor actual: #{@value}"
  end
end

first_counter = Counter.new
second_counter = Counter.new

first_counter.increment
first_counter.increment

second_counter.increment

first_counter.show
second_counter.show

puts "-" * 40

# Las variables de instancia comienzan con @.
#
# @name y @price pertenecen a cada objeto individual.

class Book
  def initialize(title, author)
    @title = title
    @author = author
  end

  def description
    "#{@title}, escrito por #{@author}"
  end
end

book = Book.new(
  "The Pragmatic Programmer",
  "David Thomas y Andrew Hunt"
)

puts book.description

puts "-" * 40

# Los métodos pueden recibir argumentos.

class Calculator
  def add(first_number, second_number)
    first_number + second_number
  end

  def subtract(first_number, second_number)
    first_number - second_number
  end

  def multiply(first_number, second_number)
    first_number * second_number
  end

  def divide(dividend, divisor)
    return "No se puede dividir entre cero." if divisor.zero?

    dividend.to_f / divisor
  end
end

calculator = Calculator.new

puts calculator.add(10, 5)
puts calculator.subtract(10, 5)
puts calculator.multiply(10, 5)
puts calculator.divide(10, 4)
puts calculator.divide(10, 0)

puts "-" * 40

# Los objetos pueden interactuar entre ellos.

class Customer
  def initialize(name)
    @name = name
  end

  def introduce
    "Soy #{@name}"
  end
end

class Order
  def initialize(customer, total)
    @customer = customer
    @total = total
  end

  def summary
    puts "Cliente: #{@customer.introduce}"
    puts format("Total: $%.2f", @total)
  end
end

customer = Customer.new("Edwin")
order = Order.new(customer, 2_499.90)

order.summary

puts "-" * 40

# Ejemplo práctico: cuenta bancaria simplificada.

class BankAccount
  def initialize(owner, initial_balance = 0)
    @owner = owner
    @balance = initial_balance
  end

  def deposit(amount)
    if amount <= 0
      puts "El depósito debe ser mayor que cero."
      return
    end

    @balance += amount

    puts format(
      "Se depositaron $%.2f. Saldo actual: $%.2f",
      amount,
      @balance
    )
  end

  def withdraw(amount)
    if amount <= 0
      puts "El retiro debe ser mayor que cero."
    elsif amount > @balance
      puts "Saldo insuficiente."
    else
      @balance -= amount

      puts format(
        "Se retiraron $%.2f. Saldo actual: $%.2f",
        amount,
        @balance
      )
    end
  end

  def show_balance
    puts format(
      "Cuenta de #{@owner}: $%.2f",
      @balance
    )
  end
end

account = BankAccount.new("Edwin", 1_000)

account.show_balance
account.deposit(500)
account.withdraw(300)
account.withdraw(2_000)