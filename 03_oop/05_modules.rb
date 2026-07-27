# frozen_string_literal: true

# 05_modules.rb
# Tema: Módulos
# Nivel: Intermedio
#
# Los módulos pueden utilizarse para:
#
# 1. Agrupar comportamiento reutilizable.
# 2. Crear namespaces.
# 3. Evitar algunos usos innecesarios de herencia.

module Greeting
  def greet
    "Hola, #{@name}."
  end
end

class User
  include Greeting

  def initialize(name)
    @name = name
  end
end

user = User.new("Edwin")

puts user.greet

puts "-" * 40

# include agrega métodos de instancia.

module Identifiable
  def identifier
    "#{self.class.name}-#{object_id}"
  end
end

class Product
  include Identifiable

  def initialize(name)
    @name = name
  end
end

product = Product.new("Teclado")

puts product.identifier

puts "-" * 40

# extend agrega métodos al objeto o a la clase.

module Searchable
  def search(term)
    "Buscando: #{term}"
  end
end

class Repository
  extend Searchable
end

puts Repository.search("Ruby")

repository = Repository.new

# Esto produciría NoMethodError:
#
# puts repository.search("Ruby")

puts "-" * 40

# Un módulo puede contener métodos definidos con self.

module Currency
  def self.format(amount)
    format("$%.2f", amount)
  end

  def self.apply_tax(amount, tax: 0.16)
    amount + (amount * tax)
  end
end

puts Currency.format(1_500)
puts Currency.format(
  Currency.apply_tax(1_500)
)

puts "-" * 40

# Namespace:
# permite organizar clases y evitar conflictos de nombres.

module Store
  class Product
    def initialize(name)
      @name = name
    end

    def description
      "Producto de tienda: #{@name}"
    end
  end
end

module Warehouse
  class Product
    def initialize(code)
      @code = code
    end

    def description
      "Producto de almacén: #{@code}"
    end
  end
end

store_product = Store::Product.new("Monitor")
warehouse_product = Warehouse::Product.new("MON-001")

puts store_product.description
puts warehouse_product.description

puts "-" * 40

# Una clase puede incluir varios módulos.

module Printable
  def print_information
    puts to_s
  end
end

module Archivable
  def archive
    @archived = true
  end

  def archived?
    @archived == true
  end
end

class Document
  include Printable
  include Archivable

  def initialize(title)
    @title = title
    @archived = false
  end

  def to_s
    "Documento: #{@title}"
  end
end

document = Document.new("Reporte mensual")

document.print_information

puts document.archived?

document.archive

puts document.archived?

puts "-" * 40

# prepend inserta el módulo antes de la clase
# en la cadena de búsqueda de métodos.

module Logging
  def save
    puts "[LOG] Iniciando guardado"

    result = super

    puts "[LOG] Guardado finalizado"

    result
  end
end

class Record
  prepend Logging

  def save
    puts "Guardando registro..."
    true
  end
end

record = Record.new
record.save

puts "-" * 40

# included puede ejecutar lógica al incluir el módulo.

module Timestampable
  def self.included(base)
    puts "Timestampable fue incluido en #{base}"
  end

  def touch
    @updated_at = Time.now
  end

  def updated_at
    @updated_at
  end
end

class Article
  include Timestampable
end

article = Article.new

article.touch

puts article.updated_at

puts "-" * 40

# Ejemplo práctico: diferentes capacidades.

module Authenticatable
  def authenticate(password)
    @password == password
  end
end

module Authorizable
  def can?(permission)
    @permissions.include?(permission)
  end
end

class SystemUser
  include Authenticatable
  include Authorizable

  attr_reader :name

  def initialize(name:, password:, permissions: [])
    @name = name
    @password = password
    @permissions = permissions
  end
end

admin = SystemUser.new(
  name: "Edwin",
  password: "ruby123",
  permissions: [
    :read_users,
    :create_users,
    :delete_users
  ]
)

puts admin.authenticate("ruby123")
puts admin.authenticate("incorrecta")

puts admin.can?(:create_users)
puts admin.can?(:update_billing)