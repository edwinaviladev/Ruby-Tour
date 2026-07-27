# frozen_string_literal: true

# 07_self.rb
# Tema: self
# Nivel: Intermedio
#
# self representa el objeto actual.
# Su valor depende del contexto en el que se utiliza.

puts self
puts self.class

puts "-" * 40

# Dentro de una instancia, self representa esa instancia.

class User
  def initialize(name)
    @name = name
  end

  def show_self
    puts self
    puts self.class
  end

  def name
    @name
  end
end

user = User.new("Edwin")

user.show_self

puts "-" * 40

# self puede usarse para llamar métodos del objeto actual.

class Person
  attr_reader :name

  def initialize(name)
    @name = name
  end

  def introduce
    "Hola, soy #{self.name}."
  end
end

person = Person.new("Edwin")

puts person.introduce

puts "-" * 40

# En muchos casos self es opcional al llamar getters.

class Product
  attr_reader :name, :price

  def initialize(name, price)
    @name = name
    @price = price
  end

  def description
    # name y self.name producen el mismo resultado aquí.
    "#{name}: $#{self.price}"
  end
end

product = Product.new("Teclado", 1_200)

puts product.description

puts "-" * 40

# self es necesario para llamar un setter.
#
# Sin self, Ruby interpretaría price como una variable local.

class Service
  attr_reader :price

  def initialize(price)
    self.price = price
  end

  def apply_discount(percentage)
    self.price = price - (price * percentage)
  end

  private

  def price=(new_price)
    raise ArgumentError, "Precio inválido." if new_price.negative?

    @price = new_price
  end
end

service = Service.new(1_000)

puts service.price

service.apply_discount(0.10)

puts service.price

puts "-" * 40

# self dentro del cuerpo de una clase representa la clase.

class Example
  puts "Dentro de la clase:"
  puts self
  puts self.class
end

puts "-" * 40

# Métodos de clase con self.nombre_del_metodo.

class Calculator
  def self.add(first_number, second_number)
    first_number + second_number
  end

  def self.subtract(first_number, second_number)
    first_number - second_number
  end
end

puts Calculator.add(10, 5)
puts Calculator.subtract(10, 5)

# No es necesario crear una instancia:
#
# Calculator.new.add(10, 5)
#
# produciría NoMethodError.

puts "-" * 40

# Otra forma de definir varios métodos de clase.

class Temperature
  class << self
    def celsius_to_fahrenheit(celsius)
      (celsius * 9.0 / 5) + 32
    end

    def fahrenheit_to_celsius(fahrenheit)
      (fahrenheit - 32) * 5.0 / 9
    end
  end
end

puts Temperature.celsius_to_fahrenheit(25)
puts Temperature.fahrenheit_to_celsius(77)

puts "-" * 40

# Variables de instancia de clase.

class Configuration
  @environment = :development

  class << self
    attr_accessor :environment
  end
end

puts Configuration.environment

Configuration.environment = :production

puts Configuration.environment

puts "-" * 40

# Un método de instancia y uno de clase pueden tener el mismo nombre.

class Report
  def self.generate
    puts "Generando reporte general."
  end

  def initialize(name)
    @name = name
  end

  def generate
    puts "Generando reporte: #{@name}"
  end
end

Report.generate

report = Report.new("Ventas mensuales")
report.generate

puts "-" * 40

# self permite devolver el mismo objeto para encadenar métodos.

class QueryBuilder
  def initialize
    @conditions = []
    @order = nil
  end

  def where(condition)
    @conditions << condition

    self
  end

  def order(field)
    @order = field

    self
  end

  def build
    query = "SELECT * FROM products"

    unless @conditions.empty?
      query += " WHERE #{@conditions.join(" AND ")}"
    end

    query += " ORDER BY #{@order}" if @order

    query
  end
end

query = QueryBuilder.new
  .where("active = true")
  .where("stock > 0")
  .order("price ASC")
  .build

puts query

puts "-" * 40

# Método de fábrica.

class UserAccount
  attr_reader :name, :role

  def initialize(name:, role:)
    @name = name
    @role = role
  end

  def self.admin(name)
    new(
      name: name,
      role: :admin
    )
  end

  def self.guest(name = "Invitado")
    new(
      name: name,
      role: :guest
    )
  end

  def admin?
    @role == :admin
  end
end

admin = UserAccount.admin("Edwin")
guest = UserAccount.guest

puts "#{admin.name}: #{admin.role}"
puts "¿Es administrador?: #{admin.admin?}"

puts "#{guest.name}: #{guest.role}"
puts "¿Es administrador?: #{guest.admin?}"

puts "-" * 40

# Ejemplo práctico: contador global de instancias.

class Connection
  @created_connections = 0

  class << self
    attr_reader :created_connections

    def register_connection
      @created_connections += 1
    end
  end

  def initialize(host)
    @host = host

    self.class.register_connection
  end

  def description
    "Conexión a #{@host}"
  end
end

first_connection = Connection.new("localhost")
second_connection = Connection.new("database.internal")

puts first_connection.description
puts second_connection.description

puts "Conexiones creadas: #{Connection.created_connections}"