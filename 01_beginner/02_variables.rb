# frozen_string_literal: true

# 02_variables.rb
# Tema: Variables
# Nivel: Básico
#
# Variables locales, constantes y asignaciones.

nombre = "Edwin"
edad = 26
trabaja_como_programador = true

puts nombre
puts edad
puts trabaja_como_programador

# Ruby permite cambiar el valor y el tipo de una variable.
dato = 10
puts "Dato inicialmente: #{dato}"

dato = "Ahora soy un texto"
puts "Dato después: #{dato}"

# Asignación múltiple.
lenguaje, nivel, estudiando = "Ruby", "Principiante", true

puts "Lenguaje: #{lenguaje}"
puts "Nivel: #{nivel}"
puts "Estudiando: #{estudiando}"

# Intercambiar valores sin una variable temporal.
primero = "Ruby"
segundo = "Rails"

primero, segundo = segundo, primero

puts "Primero: #{primero}"
puts "Segundo: #{segundo}"

# Constantes.
IVA = 0.16
PRECIO_BASE = 1_000

total = PRECIO_BASE + (PRECIO_BASE * IVA)

puts "Precio base: $#{PRECIO_BASE}"
puts "IVA: #{IVA * 100}%"
puts "Total: $#{total}"

# Los guiones bajos mejoran la lectura de números grandes.
poblacion = 130_000_000
puts "Población aproximada: #{poblacion}"

# Variables que todavía no tienen un valor.
telefono = nil

puts "Teléfono registrado: #{telefono.nil? ? "No" : "Sí"}"

# Ejemplo práctico: información de un producto.
producto = "Teclado mecánico"
precio = 1_299.99
stock = 8
disponible = stock > 0

puts
puts "Producto: #{producto}"
puts format("Precio: $%.2f", precio)
puts "Stock: #{stock}"
puts "Disponible: #{disponible}"