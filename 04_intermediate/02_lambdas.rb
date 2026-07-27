# frozen_string_literal: true

# 02_lambdas.rb
# Tema: Lambdas
# Nivel: Intermedio
#
# Una lambda es un tipo especial de Proc.
# Se comporta de forma similar a un método.

greeting = lambda do
  puts "Hola desde una lambda."
end

greeting.call

puts "-" * 40

# Sintaxis abreviada.

add = ->(first_number, second_number) do
  first_number + second_number
end

puts add.call(10, 5)

# También puede escribirse en una sola línea.
multiply = ->(a, b) { a * b }

puts multiply.call(4, 3)

puts "-" * 40

# Una lambda también es un Proc.

puts greeting.class
puts greeting.is_a?(Proc)
puts greeting.lambda?

regular_proc = proc { puts "Proc normal" }

puts regular_proc.lambda?

puts "-" * 40

# Diferencia principal:
# una lambda exige la cantidad correcta de argumentos.

strict_sum = lambda do |first_number, second_number|
  first_number + second_number
end

puts strict_sum.call(10, 5)

begin
  strict_sum.call(10)
rescue ArgumentError => error
  puts "Error: #{error.message}"
end

puts "-" * 40

# Un Proc normal es flexible con los argumentos.

flexible_sum = proc do |first_number, second_number|
  first_number.to_i + second_number.to_i
end

puts flexible_sum.call(10)
puts flexible_sum.call(10, 5, 100)

puts "-" * 40

# Diferencia con return:
#
# return dentro de una lambda termina solamente la lambda.

def lambda_example
  task = lambda do
    return "Resultado de la lambda"
  end

  result = task.call

  "Método continuó: #{result}"
end

puts lambda_example

puts "-" * 40

# Una lambda puede enviarse a Enumerable.

numbers = [1, 2, 3, 4, 5, 6]

even = ->(number) { number.even? }
square = ->(number) { number**2 }

p numbers.select(&even)
p numbers.map(&square)

puts "-" * 40

# Lambdas como estrategias.

regular_price = ->(price) { price }

ten_percent_discount = lambda do |price|
  price * 0.90
end

twenty_percent_discount = lambda do |price|
  price * 0.80
end

def calculate_price(price, strategy)
  strategy.call(price)
end

puts format(
  "Precio normal: $%.2f",
  calculate_price(1_000, regular_price)
)

puts format(
  "Descuento 10%%: $%.2f",
  calculate_price(1_000, ten_percent_discount)
)

puts format(
  "Descuento 20%%: $%.2f",
  calculate_price(1_000, twenty_percent_discount)
)

puts "-" * 40

# Lambdas dentro de un hash.

validators = {
  required: ->(value) { !value.to_s.strip.empty? },
  positive: ->(value) { value.to_f.positive? },
  adult: ->(value) { value.to_i >= 18 },
  email: ->(value) { value.to_s.include?("@") }
}

puts validators[:required].call("Ruby")
puts validators[:required].call("")
puts validators[:positive].call(100)
puts validators[:adult].call(26)
puts validators[:email].call("edwin@example.com")

puts "-" * 40

# Componer lambdas.

strip_text = ->(text) { text.strip }
downcase_text = ->(text) { text.downcase }
replace_spaces = ->(text) { text.gsub(" ", "_") }

def pipe(value, *operations)
  operations.reduce(value) do |result, operation|
    operation.call(result)
  end
end

username = pipe(
  "  Edwin Avila  ",
  strip_text,
  downcase_text,
  replace_spaces
)

puts username

puts "-" * 40

# Una lambda puede llamar otra lambda.

calculate_subtotal = lambda do |price, quantity|
  price * quantity
end

calculate_total = lambda do |price, quantity, tax|
  subtotal = calculate_subtotal.call(price, quantity)

  subtotal + (subtotal * tax)
end

puts format(
  "Total: $%.2f",
  calculate_total.call(500, 2, 0.16)
)

puts "-" * 40

# Ejemplo práctico: reglas de envío.

free_shipping = lambda do |order|
  order[:total] >= 1_000
end

local_delivery = lambda do |order|
  order[:city] == "Veracruz"
end

express_available = lambda do |order|
  order[:weight] <= 10
end

order = {
  total: 1_500,
  city: "Veracruz",
  weight: 4
}

puts "Envío gratuito: #{free_shipping.call(order)}"
puts "Entrega local: #{local_delivery.call(order)}"
puts "Envío exprés: #{express_available.call(order)}"

puts "-" * 40

# Ejemplo práctico: pequeño pipeline de procesamiento.

class Pipeline
  def initialize
    @steps = []
  end

  def add_step(step = nil, &block)
    @steps << (step || block)

    self
  end

  def call(initial_value)
    @steps.reduce(initial_value) do |current_value, step|
      step.call(current_value)
    end
  end
end

normalize = ->(text) { text.strip.downcase }
remove_symbols = ->(text) { text.gsub(/[^a-z0-9\s]/, "") }
create_slug = ->(text) { text.gsub(/\s+/, "-") }

pipeline = Pipeline.new
  .add_step(normalize)
  .add_step(remove_symbols)
  .add_step(create_slug)

puts pipeline.call("  Aprendiendo Ruby!  ")