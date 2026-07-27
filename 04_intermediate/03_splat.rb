# frozen_string_literal: true

# 03_splat.rb
# Tema: Operadores splat
# Nivel: Intermedio
#
# *  se conoce como splat.
# ** se conoce como double splat.
#
# Permiten agrupar y expandir argumentos y colecciones.

# Splat en parámetros:
# agrupa varios argumentos dentro de un array.

def add_numbers(*numbers)
  numbers.sum
end

puts add_numbers(1, 2)
puts add_numbers(1, 2, 3, 4, 5)
puts add_numbers

puts "-" * 40

def show_arguments(*arguments)
  p arguments
end

show_arguments("Ruby", 26, true, nil)

puts "-" * 40

# Es posible combinar parámetros normales con splat.

def create_message(greeting, *names)
  names.each do |name|
    puts "#{greeting}, #{name}."
  end
end

create_message(
  "Hola",
  "Edwin",
  "Ana",
  "Luis"
)

puts "-" * 40

# Los parámetros posteriores al splat también funcionan.

def separate_arguments(first, *middle, last)
  puts "Primero: #{first}"
  puts "Intermedios: #{middle.inspect}"
  puts "Último: #{last}"
end

separate_arguments(1, 2, 3, 4, 5)

puts "-" * 40

# Splat al llamar un método:
# expande un array en argumentos individuales.

def calculate_total(price, quantity, tax)
  subtotal = price * quantity

  subtotal + (subtotal * tax)
end

values = [500, 2, 0.16]

puts format(
  "Total: $%.2f",
  calculate_total(*values)
)

puts "-" * 40

# Splat para combinar arrays.

backend = ["Ruby", "Python"]
frontend = ["JavaScript", "TypeScript"]

technologies = [
  *backend,
  "SQL",
  *frontend
]

p technologies

puts "-" * 40

# Splat para copiar y agregar elementos.

original = [1, 2, 3]

copy = [*original]
extended = [0, *original, 4]

p original
p copy
p extended

puts "-" * 40

# Desestructuración con splat.

numbers = [1, 2, 3, 4, 5]

first, *middle, last = numbers

puts "Primero: #{first}"
p middle
puts "Último: #{last}"

puts "-" * 40

# Ignorar valores intermedios.

first, *, last = ["Ruby", "Python", "Go", "JavaScript"]

puts first
puts last

puts "-" * 40

# Double splat agrupa keyword arguments en un hash.

def create_user(name:, age:, **additional_data)
  puts "Nombre: #{name}"
  puts "Edad: #{age}"
  puts "Datos adicionales: #{additional_data.inspect}"
end

create_user(
  name: "Edwin",
  age: 26,
  country: "México",
  role: :developer,
  active: true
)

puts "-" * 40

# Double splat expande un hash como keyword arguments.

def show_product(name:, price:, stock:)
  puts "Producto: #{name}"
  puts format("Precio: $%.2f", price)
  puts "Stock: #{stock}"
end

product = {
  name: "Teclado",
  price: 1_200,
  stock: 5
}

show_product(**product)

puts "-" * 40

# Combinar hashes con double splat.

default_configuration = {
  language: "es",
  theme: "light",
  notifications: true
}

user_configuration = {
  theme: "dark",
  notifications: false
}

final_configuration = {
  **default_configuration,
  **user_configuration
}

p final_configuration

puts "-" * 40

# Cuando existen claves repetidas, prevalece la última.

first_hash = {
  name: "Edwin",
  role: :guest
}

second_hash = {
  role: :admin,
  active: true
}

combined = {
  **first_hash,
  **second_hash
}

p combined

puts "-" * 40

# Splat con rangos.

numbers = [*(1..10)]

p numbers

letters = [*("a".."e")]

p letters

puts "-" * 40

# Convertir algunos objetos en arrays usando splat.

value = "Ruby"

p [*value]
p [*nil]
p [*[1, 2, 3]]

puts "-" * 40

# Forwarding manual de argumentos.

def log_and_execute(*arguments, **options, &block)
  puts "Argumentos: #{arguments.inspect}"
  puts "Opciones: #{options.inspect}"

  block.call(*arguments, **options)
end

log_and_execute(
  10,
  5,
  operation: :sum
) do |a, b, operation:|
  case operation
  when :sum
    a + b
  when :subtract
    a - b
  end
end.then do |result|
  puts "Resultado: #{result}"
end

puts "-" * 40

# Ejemplo práctico: constructor flexible.

class Product
  DEFAULTS = {
    price: 0,
    stock: 0,
    active: true
  }.freeze

  attr_reader :name, :price, :stock, :active

  def initialize(name:, **attributes)
    configuration = {
      **DEFAULTS,
      **attributes
    }

    @name = name
    @price = configuration[:price]
    @stock = configuration[:stock]
    @active = configuration[:active]
  end

  def summary
    puts "Producto: #{@name}"
    puts format("Precio: $%.2f", @price)
    puts "Stock: #{@stock}"
    puts "Activo: #{@active}"
  end
end

keyboard = Product.new(
  name: "Teclado",
  price: 1_200,
  stock: 5
)

mouse = Product.new(
  name: "Mouse"
)

keyboard.summary

puts

mouse.summary