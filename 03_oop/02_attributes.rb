# frozen_string_literal: true

# 02_attributes.rb
# Tema: Atributos
# Nivel: Básico
#
# Los atributos representan el estado de un objeto.
#
# Ruby proporciona:
#
# attr_reader   -> lectura
# attr_writer   -> escritura
# attr_accessor -> lectura y escritura

class User
  def initialize(name, age)
    @name = name
    @age = age
  end

  def name
    @name
  end

  def age
    @age
  end
end

user = User.new("Edwin", 26)

puts user.name
puts user.age

puts "-" * 40

# attr_reader genera automáticamente métodos de lectura.

class Product
  attr_reader :name, :price

  def initialize(name, price)
    @name = name
    @price = price
  end
end

product = Product.new("Teclado", 1_200)

puts product.name
puts product.price

# Esto produciría NoMethodError porque no existe un writer:
#
# product.price = 900

puts "-" * 40

# attr_writer genera métodos de escritura.

class Password
  attr_writer :value

  def initialize
    @value = nil
  end

  def configured?
    !@value.nil?
  end
end

password = Password.new

puts password.configured?

password.value = "ruby123"

puts password.configured?

# No existe un lector público:
#
# puts password.value

puts "-" * 40

# attr_accessor genera reader y writer.

class Profile
  attr_accessor :name, :bio

  def initialize(name, bio)
    @name = name
    @bio = bio
  end
end

profile = Profile.new(
  "Edwin",
  "Desarrollador aprendiendo Ruby."
)

puts profile.name
puts profile.bio

profile.name = "Edwin Ávila"
profile.bio = "Backend developer aprendiendo Ruby on Rails."

puts profile.name
puts profile.bio

puts "-" * 40

# Los setters pueden definirse manualmente para agregar validaciones.

class Employee
  attr_reader :name, :salary

  def initialize(name, salary)
    @name = name
    self.salary = salary
  end

  def salary=(new_salary)
    if new_salary.negative?
      raise ArgumentError, "El salario no puede ser negativo."
    end

    @salary = new_salary
  end
end

employee = Employee.new("Edwin", 20_000)

puts employee.name
puts employee.salary

employee.salary = 25_000

puts employee.salary

begin
  employee.salary = -1_000
rescue ArgumentError => error
  puts "Error: #{error.message}"
end

puts "-" * 40

# Un reader también puede transformar el valor antes de devolverlo.

class Customer
  attr_writer :name

  def initialize(name)
    @name = name
  end

  def name
    @name.strip.capitalize
  end
end

customer = Customer.new("  EDWIN  ")

puts customer.name

customer.name = "  ANA  "

puts customer.name

puts "-" * 40

# Los atributos booleanos suelen exponerse con métodos terminados en ?.

class Subscription
  def initialize(active: false)
    @active = active
  end

  def active?
    @active
  end

  def activate
    @active = true
  end

  def cancel
    @active = false
  end
end

subscription = Subscription.new

puts "¿Está activa?: #{subscription.active?}"

subscription.activate

puts "¿Está activa?: #{subscription.active?}"

subscription.cancel

puts "¿Está activa?: #{subscription.active?}"

puts "-" * 40

# Diferencia entre variable local y variable de instancia.

class Example
  def initialize
    local_value = "Variable local"
    @instance_value = "Variable de instancia"

    puts local_value
  end

  def show
    # local_value solo existía dentro de initialize.
    puts @instance_value
  end
end

example = Example.new
example.show

puts "-" * 40

# Ejemplo práctico: producto con validaciones.

class StoreProduct
  attr_reader :name, :price, :stock

  def initialize(name:, price:, stock: 0)
    self.name = name
    self.price = price
    self.stock = stock
  end

  def name=(new_name)
    normalized_name = new_name.to_s.strip

    if normalized_name.empty?
      raise ArgumentError, "El nombre no puede estar vacío."
    end

    @name = normalized_name
  end

  def price=(new_price)
    numeric_price = new_price.to_f

    if numeric_price.negative?
      raise ArgumentError, "El precio no puede ser negativo."
    end

    @price = numeric_price
  end

  def stock=(new_stock)
    numeric_stock = new_stock.to_i

    if numeric_stock.negative?
      raise ArgumentError, "El stock no puede ser negativo."
    end

    @stock = numeric_stock
  end

  def available?
    @stock.positive?
  end

  def summary
    puts "Producto: #{@name}"
    puts format("Precio: $%.2f", @price)
    puts "Stock: #{@stock}"
    puts "Disponible: #{available? ? "Sí" : "No"}"
  end
end

store_product = StoreProduct.new(
  name: "Monitor",
  price: 4_500,
  stock: 3
)

store_product.summary

store_product.price = 4_200
store_product.stock = 0

puts
store_product.summary