# frozen_string_literal: true

# 06_composition.rb
# Tema: Composición
# Nivel: Intermedio
#
# La composición permite construir objetos utilizando otros objetos.
#
# Relación:
#
# "tiene un"
#
# Un automóvil tiene un motor.
# Una orden tiene productos.
# Un usuario tiene una dirección.

class Engine
  def initialize(power)
    @power = power
    @running = false
  end

  def start
    @running = true

    "Motor de #{@power} HP encendido."
  end

  def stop
    @running = false

    "Motor apagado."
  end

  def running?
    @running
  end
end

class Car
  def initialize(brand:, model:, engine:)
    @brand = brand
    @model = model
    @engine = engine
  end

  def start
    puts "#{@brand} #{@model}"
    puts @engine.start
  end

  def stop
    puts @engine.stop
  end

  def running?
    @engine.running?
  end
end

engine = Engine.new(150)

car = Car.new(
  brand: "Toyota",
  model: "Corolla",
  engine: engine
)

car.start

puts "¿Está encendido?: #{car.running?}"

car.stop

puts "-" * 40

# La dependencia puede cambiarse sin modificar la clase principal.

class EmailSender
  def send_message(recipient, message)
    puts "Correo enviado a #{recipient}: #{message}"
  end
end

class ConsoleSender
  def send_message(recipient, message)
    puts "[CONSOLA] #{recipient}: #{message}"
  end
end

class NotificationService
  def initialize(sender)
    @sender = sender
  end

  def notify(recipient, message)
    @sender.send_message(recipient, message)
  end
end

email_service = NotificationService.new(
  EmailSender.new
)

console_service = NotificationService.new(
  ConsoleSender.new
)

email_service.notify(
  "edwin@example.com",
  "Tu pedido fue enviado."
)

console_service.notify(
  "Edwin",
  "Mensaje de prueba."
)

puts "-" * 40

# La composición ayuda a separar responsabilidades.

class Address
  attr_reader :street, :city, :country

  def initialize(street:, city:, country:)
    @street = street
    @city = city
    @country = country
  end

  def full_address
    "#{@street}, #{@city}, #{@country}"
  end
end

class Customer
  attr_reader :name, :address

  def initialize(name:, address:)
    @name = name
    @address = address
  end

  def summary
    puts "Cliente: #{@name}"
    puts "Dirección: #{@address.full_address}"
  end
end

address = Address.new(
  street: "Avenida Principal 123",
  city: "Veracruz",
  country: "México"
)

customer = Customer.new(
  name: "Edwin",
  address: address
)

customer.summary

puts "-" * 40

# Ejemplo práctico: orden con líneas de producto.

class OrderItem
  attr_reader :name, :unit_price, :quantity

  def initialize(name:, unit_price:, quantity: 1)
    @name = name
    @unit_price = unit_price
    @quantity = quantity
  end

  def subtotal
    @unit_price * @quantity
  end
end

class Order
  def initialize(customer:)
    @customer = customer
    @items = []
  end

  def add_item(item)
    @items << item
  end

  def total
    @items.sum(&:subtotal)
  end

  def show
    puts "Cliente: #{@customer.name}"
    puts "-" * 40

    @items.each do |item|
      puts "#{item.name} x#{item.quantity}"
      puts format("  Subtotal: $%.2f", item.subtotal)
    end

    puts "-" * 40
    puts format("Total: $%.2f", total)
  end
end

order = Order.new(customer: customer)

order.add_item(
  OrderItem.new(
    name: "Teclado",
    unit_price: 1_200,
    quantity: 1
  )
)

order.add_item(
  OrderItem.new(
    name: "Mouse",
    unit_price: 500,
    quantity: 2
  )
)

order.show

puts "-" * 40

# Composición frente a herencia.
#
# Una computadora no "es un" procesador.
# Una computadora "tiene un" procesador.

class Processor
  def initialize(model)
    @model = model
  end

  def information
    @model
  end
end

class Memory
  def initialize(gigabytes)
    @gigabytes = gigabytes
  end

  def information
    "#{@gigabytes} GB RAM"
  end
end

class Computer
  def initialize(processor:, memory:)
    @processor = processor
    @memory = memory
  end

  def specifications
    puts "Procesador: #{@processor.information}"
    puts "Memoria: #{@memory.information}"
  end
end

computer = Computer.new(
  processor: Processor.new("AMD Ryzen 7 5700X"),
  memory: Memory.new(32)
)

computer.specifications

puts "-" * 40

# Ejemplo práctico: diferentes estrategias de descuento.

class NoDiscount
  def calculate(total)
    total
  end
end

class PercentageDiscount
  def initialize(percentage)
    @percentage = percentage
  end

  def calculate(total)
    total - (total * @percentage)
  end
end

class FixedDiscount
  def initialize(amount)
    @amount = amount
  end

  def calculate(total)
    [total - @amount, 0].max
  end
end

class Checkout
  def initialize(discount:)
    @discount = discount
  end

  def calculate_total(subtotal)
    @discount.calculate(subtotal)
  end
end

subtotal = 2_000

normal_checkout = Checkout.new(
  discount: NoDiscount.new
)

percentage_checkout = Checkout.new(
  discount: PercentageDiscount.new(0.10)
)

fixed_checkout = Checkout.new(
  discount: FixedDiscount.new(300)
)

puts format(
  "Sin descuento: $%.2f",
  normal_checkout.calculate_total(subtotal)
)

puts format(
  "Descuento del 10%%: $%.2f",
  percentage_checkout.calculate_total(subtotal)
)

puts format(
  "Descuento fijo: $%.2f",
  fixed_checkout.calculate_total(subtotal)
)