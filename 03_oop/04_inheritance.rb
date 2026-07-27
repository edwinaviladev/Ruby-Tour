# frozen_string_literal: true

# 04_inheritance.rb
# Tema: Herencia
# Nivel: Intermedio
#
# La herencia permite que una clase reutilice y extienda
# el comportamiento de otra clase.
#
# ClasePadre
#    ↑
# ClaseHija

class Person
  attr_reader :name, :age

  def initialize(name, age)
    @name = name
    @age = age
  end

  def introduce
    "Hola, soy #{@name} y tengo #{@age} años."
  end
end

class Developer < Person
  def code
    "#{@name} está escribiendo código."
  end
end

developer = Developer.new("Edwin", 26)

puts developer.introduce
puts developer.code

puts developer.is_a?(Developer)
puts developer.is_a?(Person)

puts "-" * 40

# super permite llamar al método de la clase padre.

class Employee
  attr_reader :name, :salary

  def initialize(name, salary)
    @name = name
    @salary = salary
  end

  def description
    "#{@name} recibe $#{@salary}."
  end
end

class Programmer < Employee
  attr_reader :language

  def initialize(name, salary, language)
    super(name, salary)

    @language = language
  end

  def description
    "#{super} Trabaja principalmente con #{@language}."
  end
end

programmer = Programmer.new(
  "Edwin",
  25_000,
  "Ruby"
)

puts programmer.description

puts "-" * 40

# super sin argumentos reenvía automáticamente todos los argumentos.

class Notification
  attr_reader :recipient, :message

  def initialize(recipient, message)
    @recipient = recipient
    @message = message
  end

  def send_notification
    puts "Enviando notificación a #{@recipient}: #{@message}"
  end
end

class EmailNotification < Notification
  def initialize(recipient, message)
    super
  end

  def send_notification
    puts "Enviando correo electrónico..."
    super
  end
end

email = EmailNotification.new(
  "edwin@example.com",
  "Tu pedido fue enviado."
)

email.send_notification

puts "-" * 40

# Polimorfismo:
# diferentes objetos responden al mismo método de formas distintas.

class PaymentMethod
  def pay(_amount)
    raise NotImplementedError,
          "Las clases hijas deben implementar pay."
  end
end

class CreditCardPayment < PaymentMethod
  def pay(amount)
    format("Pago de $%.2f realizado con tarjeta.", amount)
  end
end

class PayPalPayment < PaymentMethod
  def pay(amount)
    format("Pago de $%.2f realizado con PayPal.", amount)
  end
end

class CashPayment < PaymentMethod
  def pay(amount)
    format("Pago de $%.2f recibido en efectivo.", amount)
  end
end

payment_methods = [
  CreditCardPayment.new,
  PayPalPayment.new,
  CashPayment.new
]

payment_methods.each do |payment_method|
  puts payment_method.pay(1_500)
end

puts "-" * 40

# Métodos heredados pueden sobrescribirse.

class Animal
  def speak
    "El animal hace un sonido."
  end
end

class Dog < Animal
  def speak
    "Guau"
  end
end

class Cat < Animal
  def speak
    "Miau"
  end
end

animals = [
  Animal.new,
  Dog.new,
  Cat.new
]

animals.each do |animal|
  puts animal.speak
end

puts "-" * 40

# Ejemplo práctico: sistema de empleados.

class CompanyEmployee
  attr_reader :name, :base_salary

  def initialize(name:, base_salary:)
    @name = name
    @base_salary = base_salary
  end

  def monthly_payment
    @base_salary
  end

  def summary
    puts "Empleado: #{@name}"
    puts format(
      "Pago mensual: $%.2f",
      monthly_payment
    )
  end
end

class FullTimeEmployee < CompanyEmployee
  def initialize(name:, base_salary:, bonus: 0)
    super(
      name: name,
      base_salary: base_salary
    )

    @bonus = bonus
  end

  def monthly_payment
    @base_salary + @bonus
  end
end

class Contractor < CompanyEmployee
  def initialize(name:, hourly_rate:, worked_hours:)
    super(
      name: name,
      base_salary: 0
    )

    @hourly_rate = hourly_rate
    @worked_hours = worked_hours
  end

  def monthly_payment
    @hourly_rate * @worked_hours
  end
end

employees = [
  FullTimeEmployee.new(
    name: "Ana",
    base_salary: 25_000,
    bonus: 2_000
  ),
  Contractor.new(
    name: "Edwin",
    hourly_rate: 200,
    worked_hours: 120
  )
]

employees.each do |employee|
  employee.summary
  puts
end