# frozen_string_literal: true

# 04_exceptions.rb
# Tema: Excepciones
# Nivel: Intermedio
#
# Las excepciones permiten manejar errores que ocurren
# durante la ejecución del programa.

begin
  result = 10 / 0

  puts result
rescue ZeroDivisionError
  puts "No se puede dividir entre cero."
end

puts "El programa continúa."

puts "-" * 40

# Capturar el objeto de error.

begin
  Integer("Ruby")
rescue ArgumentError => error
  puts "Tipo: #{error.class}"
  puts "Mensaje: #{error.message}"
end

puts "-" * 40

# Capturar diferentes tipos de excepción.

def divide(dividend, divisor)
  dividend / divisor
rescue ZeroDivisionError
  "No se puede dividir entre cero."
rescue TypeError
  "Los valores deben ser numéricos."
end

puts divide(10, 2)
puts divide(10, 0)
puts divide(10, "2")

puts "-" * 40

# else se ejecuta cuando no ocurrió una excepción.

begin
  number = Integer("26")
rescue ArgumentError
  puts "El texto no representa un número."
else
  puts "Número convertido correctamente: #{number}"
end

puts "-" * 40

# ensure siempre se ejecuta.

file = nil

begin
  file = File.open("temporary_example.txt", "w")
  file.puts "Ejemplo de contenido"

  puts "Archivo escrito correctamente."
rescue IOError => error
  puts "Error de archivo: #{error.message}"
ensure
  file&.close

  puts "El archivo fue cerrado."
end

File.delete("temporary_example.txt") if File.exist?("temporary_example.txt")

puts "-" * 40

# raise permite lanzar excepciones manualmente.

def validate_age(age)
  raise ArgumentError, "La edad no puede ser negativa." if age.negative?

  raise ArgumentError, "La edad debe ser menor a 130." if age > 130

  true
end

begin
  validate_age(-5)
rescue ArgumentError => error
  puts "Error: #{error.message}"
end

puts "-" * 40

# Crear excepciones personalizadas.

class InsufficientBalanceError < StandardError
end

class InvalidAmountError < StandardError
end

class BankAccount
  attr_reader :balance

  def initialize(initial_balance = 0)
    @balance = initial_balance
  end

  def deposit(amount)
    validate_amount!(amount)

    @balance += amount
  end

  def withdraw(amount)
    validate_amount!(amount)

    if amount > @balance
      raise InsufficientBalanceError,
            "Saldo insuficiente para retirar $#{amount}."
    end

    @balance -= amount
  end

  private

  def validate_amount!(amount)
    return if amount.positive?

    raise InvalidAmountError,
          "La cantidad debe ser mayor que cero."
  end
end

account = BankAccount.new(1_000)

begin
  account.withdraw(1_500)
rescue InsufficientBalanceError => error
  puts "Operación rechazada: #{error.message}"
end

begin
  account.deposit(-100)
rescue InvalidAmountError => error
  puts "Cantidad inválida: #{error.message}"
end

puts "-" * 40

# begin y rescue pueden estar dentro de un ciclo.

values = ["10", "Ruby", "25", "", "30"]

numbers = values.filter_map do |value|
  begin
    Integer(value)
  rescue ArgumentError
    puts "Valor ignorado: #{value.inspect}"

    nil
  end
end

p numbers

puts "-" * 40

# retry vuelve a ejecutar el bloque begin.
#
# Debe utilizarse con cuidado para evitar ciclos infinitos.

attempts = 0

begin
  attempts += 1

  puts "Intento #{attempts}"

  raise StandardError, "Fallo temporal" if attempts < 3

  puts "Operación completada."
rescue StandardError => error
  puts error.message

  retry if attempts < 3
end

puts "-" * 40

# No es recomendable capturar Exception directamente.
#
# En general debe rescatarse StandardError o errores específicos.
#
# Evitar:
#
# rescue Exception
#
# Preferir:
#
# rescue StandardError

def safe_integer(value, default: 0)
  Integer(value)
rescue ArgumentError, TypeError
  default
end

puts safe_integer("100")
puts safe_integer("Ruby")
puts safe_integer(nil, default: -1)

puts "-" * 40

# Ejemplo práctico: procesar una orden.

class OutOfStockError < StandardError
end

class Product
  attr_reader :name, :stock

  def initialize(name:, stock:)
    @name = name
    @stock = stock
  end

  def reserve(quantity)
    if quantity <= 0
      raise ArgumentError,
            "La cantidad debe ser positiva."
    end

    if quantity > @stock
      raise OutOfStockError,
            "No hay suficiente stock de #{@name}."
    end

    @stock -= quantity

    true
  end
end

product = Product.new(
  name: "Teclado",
  stock: 3
)

begin
  product.reserve(2)

  puts "Producto reservado."
  puts "Stock restante: #{product.stock}"
rescue ArgumentError, OutOfStockError => error
  puts "No fue posible reservar: #{error.message}"
end

begin
  product.reserve(5)
rescue OutOfStockError => error
  puts "Error de inventario: #{error.message}"
end