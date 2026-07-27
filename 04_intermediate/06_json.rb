# frozen_string_literal: true

# 06_json.rb
# Tema: JSON
# Nivel: Intermedio
#
# JSON es un formato de texto usado para intercambiar datos.
# Ruby incluye soporte mediante la biblioteca estándar json.

require "json"

user = {
  id: 1,
  name: "Edwin",
  age: 26,
  active: true,
  technologies: [
    "Ruby",
    "Python",
    "Go"
  ]
}

# Convertir un hash de Ruby a JSON.

json_text = JSON.generate(user)

puts json_text
puts json_text.class

puts "-" * 40

# to_json también convierte a JSON.

puts user.to_json

puts "-" * 40

# JSON.pretty_generate genera un formato legible.

pretty_json = JSON.pretty_generate(user)

puts pretty_json

puts "-" * 40

# Convertir JSON a objetos Ruby.

parsed_user = JSON.parse(json_text)

p parsed_user
puts parsed_user.class

# JSON.parse utiliza strings como claves por defecto.
puts parsed_user["name"]
puts parsed_user["active"]

puts "-" * 40

# Convertir claves a símbolos.

symbolized_user = JSON.parse(
  json_text,
  symbolize_names: true
)

p symbolized_user
puts symbolized_user[:name]

puts "-" * 40

# Tipos compatibles con JSON.

data = {
  text: "Ruby",
  integer: 10,
  decimal: 19.99,
  true_value: true,
  false_value: false,
  empty_value: nil,
  array: [1, 2, 3],
  object: {
    language: "Ruby"
  }
}

puts JSON.pretty_generate(data)

puts "-" * 40

# Escribir JSON en un archivo.

file_path = "user.json"

File.write(
  file_path,
  JSON.pretty_generate(user)
)

puts "Archivo JSON guardado."

puts File.read(file_path)

puts "-" * 40

# Leer JSON desde un archivo.

file_content = File.read(file_path)

user_from_file = JSON.parse(
  file_content,
  symbolize_names: true
)

puts "Nombre: #{user_from_file[:name]}"
puts "Tecnologías: #{user_from_file[:technologies].join(", ")}"

puts "-" * 40

# Manejar JSON inválido.

invalid_json = '{"name": "Edwin", "age": }'

begin
  JSON.parse(invalid_json)
rescue JSON::ParserError => error
  puts "JSON inválido: #{error.message}"
end

puts "-" * 40

# Arrays de objetos.

products = [
  {
    id: 1,
    name: "Teclado",
    price: 1_200,
    stock: 5
  },
  {
    id: 2,
    name: "Mouse",
    price: 500,
    stock: 0
  },
  {
    id: 3,
    name: "Monitor",
    price: 4_500,
    stock: 2
  }
]

products_json = JSON.pretty_generate(products)

puts products_json

puts "-" * 40

parsed_products = JSON.parse(
  products_json,
  symbolize_names: true
)

available_products = parsed_products.select do |product|
  product[:stock].positive?
end

available_products.each do |product|
  puts "#{product[:name]}: #{product[:stock]} disponibles"
end

puts "-" * 40

# Los símbolos son convertidos a strings en JSON.

status = {
  order_status: :pending
}

status_json = JSON.generate(status)

puts status_json

parsed_status = JSON.parse(
  status_json,
  symbolize_names: true
)

puts parsed_status[:order_status]
puts parsed_status[:order_status].class

puts "-" * 40

# Los objetos personalizados necesitan convertirse
# a una estructura compatible con JSON.

class Product
  attr_reader :id, :name, :price

  def initialize(id:, name:, price:)
    @id = id
    @name = name
    @price = price
  end

  def to_h
    {
      id: @id,
      name: @name,
      price: @price
    }
  end

  def to_json(*arguments)
    to_h.to_json(*arguments)
  end
end

product = Product.new(
  id: 1,
  name: "Teclado",
  price: 1_200
)

puts product.to_json

puts "-" * 40

# Ejemplo práctico: repositorio JSON.

class JsonRepository
  def initialize(file_path)
    @file_path = file_path

    initialize_file
  end

  def all
    JSON.parse(
      File.read(@file_path),
      symbolize_names: true
    )
  rescue JSON::ParserError
    []
  end

  def add(record)
    records = all

    records << record

    save(records)
  end

  def find_by_id(id)
    all.find do |record|
      record[:id] == id
    end
  end

  def delete_by_id(id)
    records = all.reject do |record|
      record[:id] == id
    end

    save(records)
  end

  private

  def save(records)
    File.write(
      @file_path,
      JSON.pretty_generate(records)
    )
  end

  def initialize_file
    File.write(@file_path, "[]") unless File.exist?(@file_path)
  end
end

repository_path = "products.json"
repository = JsonRepository.new(repository_path)

File.write(repository_path, "[]")

repository.add(
  {
    id: 1,
    name: "Teclado",
    price: 1_200
  }
)

repository.add(
  {
    id: 2,
    name: "Mouse",
    price: 500
  }
)

p repository.all
p repository.find_by_id(2)

repository.delete_by_id(1)

p repository.all

puts "-" * 40

# Limpiar los archivos creados.

File.delete(file_path) if File.exist?(file_path)
File.delete(repository_path) if File.exist?(repository_path)