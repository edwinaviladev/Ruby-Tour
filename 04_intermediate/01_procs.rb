# frozen_string_literal: true

# 01_procs.rb
# Tema: Procs
# Nivel: Intermedio
#
# Un Proc es un objeto que guarda un bloque de código
# para ejecutarlo posteriormente.

greeting = Proc.new do
  puts "Hola desde un Proc."
end

greeting.call
greeting.call

puts "-" * 40

# Un Proc puede recibir argumentos.

greet_user = Proc.new do |name|
  puts "Hola, #{name}."
end

greet_user.call("Edwin")
greet_user.call("Ana")

puts "-" * 40

# Sintaxis alternativa con proc.

double = proc do |number|
  number * 2
end

puts double.call(5)
puts double.call(10)

# También puede usarse:
puts double.(20)
puts double[30]

puts "-" * 40

# Los Procs son objetos.

puts double.class
puts double.is_a?(Proc)

puts "-" * 40

# Un Proc puede guardarse dentro de una colección.

operations = {
  add: proc { |a, b| a + b },
  subtract: proc { |a, b| a - b },
  multiply: proc { |a, b| a * b },
  divide: proc do |a, b|
    b.zero? ? "No se puede dividir entre cero." : a.to_f / b
  end
}

puts operations[:add].call(10, 5)
puts operations[:subtract].call(10, 5)
puts operations[:multiply].call(10, 5)
puts operations[:divide].call(10, 5)
puts operations[:divide].call(10, 0)

puts "-" * 40

# Los Procs pueden enviarse a métodos.

def execute_operation(first_number, second_number, operation)
  operation.call(first_number, second_number)
end

sum = proc { |a, b| a + b }
power = proc { |base, exponent| base**exponent }

puts execute_operation(10, 5, sum)
puts execute_operation(2, 8, power)

puts "-" * 40

# & convierte un Proc en un bloque.

numbers = [1, 2, 3, 4, 5]

square = proc do |number|
  number**2
end

p numbers.map(&square)

even = proc do |number|
  number.even?
end

p numbers.select(&even)

puts "-" * 40

# Un método puede capturar un bloque como Proc.

def measure_time(&task)
  start_time = Process.clock_gettime(
    Process::CLOCK_MONOTONIC
  )

  result = task.call

  end_time = Process.clock_gettime(
    Process::CLOCK_MONOTONIC
  )

  duration = end_time - start_time

  puts format("Duración: %.6f segundos", duration)

  result
end

result = measure_time do
  (1..100_000).sum
end

puts "Resultado: #{result}"

puts "-" * 40

# Los Procs permiten crear comportamiento configurable.

uppercase = proc { |text| text.upcase }
lowercase = proc { |text| text.downcase }
capitalize = proc { |text| text.capitalize }

def format_names(names, formatter)
  names.map(&formatter)
end

names = ["edwin", "ANA", "luis"]

p format_names(names, uppercase)
p format_names(names, lowercase)
p format_names(names, capitalize)

puts "-" * 40

# Un Proc es flexible con el número de argumentos.
#
# Los argumentos faltantes reciben nil.
# Los argumentos adicionales son ignorados.

flexible_proc = proc do |first, second|
  puts "Primero: #{first.inspect}"
  puts "Segundo: #{second.inspect}"
end

flexible_proc.call(10)

puts

flexible_proc.call(10, 20, 30, 40)

puts "-" * 40

# Un Proc conserva acceso a las variables del entorno
# donde fue creado. Esto se conoce como closure.

tax = 0.16

calculate_tax = proc do |price|
  price * tax
end

puts calculate_tax.call(1_000)

# El Proc utiliza el valor actual de la variable.
tax = 0.08

puts calculate_tax.call(1_000)

puts "-" * 40

# Crear Procs desde un método.

def discount_calculator(percentage)
  proc do |price|
    price - (price * percentage)
  end
end

regular_discount = discount_calculator(0.10)
vip_discount = discount_calculator(0.20)

puts format(
  "Descuento regular: $%.2f",
  regular_discount.call(1_000)
)

puts format(
  "Descuento VIP: $%.2f",
  vip_discount.call(1_000)
)

puts "-" * 40

# Ejemplo práctico: procesador de eventos.

class EventProcessor
  def initialize
    @handlers = {}
  end

  def on(event_name, &handler)
    @handlers[event_name] = handler
  end

  def trigger(event_name, data = nil)
    handler = @handlers[event_name]

    unless handler
      puts "No existe un manejador para #{event_name}."
      return
    end

    handler.call(data)
  end
end

events = EventProcessor.new

events.on(:user_created) do |user|
  puts "Usuario creado: #{user[:name]}"
end

events.on(:order_paid) do |order|
  puts format(
    "Pedido %d pagado por $%.2f",
    order[:id],
    order[:total]
  )
end

events.trigger(
  :user_created,
  {
    id: 1,
    name: "Edwin"
  }
)

events.trigger(
  :order_paid,
  {
    id: 1001,
    total: 1_500
  }
)

events.trigger(:unknown_event)