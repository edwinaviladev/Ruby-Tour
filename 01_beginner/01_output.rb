# frozen_string_literal: true

# 01_output.rb
# Tema: Output
# Nivel: Básico
#
# Formas básicas de mostrar información en consola.

puts "Hola, Ruby"
puts "Cada llamada a puts termina con un salto de línea."

print "Este texto "
print "continúa en la misma línea.\n"

nombre = "Edwin"
edad = 26

# Interpolación de variables.
puts "Me llamo #{nombre} y tengo #{edad} años."

# p muestra una representación más técnica del valor.
p "Hola \n Ruby"
p [1, 2, 3]

# pp es útil para estructuras más grandes.
require "pp"

usuario = {
  nombre: "Edwin",
  lenguajes: ["Ruby", "Python", "Go"],
  activo: true
}

pp usuario

# warn suele utilizarse para advertencias.
warn "Advertencia: este es solamente un ejemplo."

# Formatear valores.
precio = 149.9
puts format("Precio: $%.2f", precio)

puts "-" * 40
puts "Resumen"
puts "-" * 40
puts "Usuario: #{nombre}"
puts "Edad: #{edad}"
puts format("Precio del curso: $%.2f", precio)