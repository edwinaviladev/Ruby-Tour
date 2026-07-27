# frozen_string_literal: true

# 01_arrays.rb
# Tema: Arrays
# Nivel: Básico
#
# Los arrays permiten almacenar varios valores dentro de una sola variable.

lenguajes = ["Ruby", "Python", "Go"]

p lenguajes

# Un array puede contener diferentes tipos de datos.
datos = [
  "Edwin",
  26,
  true,
  nil,
  ["Ruby", "Rails"]
]

p datos

puts "-" * 40

# Crear arrays.

array_vacio = []
otro_array_vacio = Array.new

numeros = Array.new(5, 0)
letras = Array.new(5) { |indice| ("A".ord + indice).chr }

p array_vacio
p otro_array_vacio
p numeros
p letras

puts "-" * 40

# Acceder a elementos.
frameworks = ["Rails", "Django", "Laravel", "Spring"]

puts frameworks[0]
puts frameworks[1]
puts frameworks[-1]
puts frameworks[-2]

# first y last.
puts frameworks.first
puts frameworks.last

# Obtener varios elementos.
p frameworks[1, 2]
p frameworks.first(2)
p frameworks.last(2)

puts "-" * 40

# Modificar elementos.
frameworks[0] = "Ruby on Rails"
frameworks[-1] = "Spring Boot"

p frameworks

puts "-" * 40

# Agregar elementos.
lenguajes = ["Ruby", "Python"]

lenguajes.push("Go")
lenguajes << "JavaScript"

# unshift agrega al principio.
lenguajes.unshift("C")

p lenguajes

puts "-" * 40

# Eliminar elementos.
tecnologias = ["Ruby", "Rails", "Python", "Django", "Go"]

ultimo = tecnologias.pop
primero = tecnologias.shift
eliminado = tecnologias.delete("Python")

puts "Primer elemento eliminado: #{primero}"
puts "Último elemento eliminado: #{ultimo}"
puts "Elemento eliminado por valor: #{eliminado}"

p tecnologias

puts "-" * 40

# insert agrega un elemento en una posición específica.
lenguajes = ["Ruby", "Go"]

lenguajes.insert(1, "Python")

p lenguajes

puts "-" * 40

# Consultar información de un array.
lenguajes = ["Ruby", "Python", "Go", "Ruby"]

puts "Cantidad: #{lenguajes.length}"
puts "Cantidad con size: #{lenguajes.size}"
puts "¿Está vacío?: #{lenguajes.empty?}"
puts "¿Incluye Ruby?: #{lenguajes.include?("Ruby")}"
puts "Cantidad de Ruby: #{lenguajes.count("Ruby")}"

puts "-" * 40

# Eliminar valores duplicados.
lenguajes_unicos = lenguajes.uniq

p lenguajes
p lenguajes_unicos

# uniq! modifica el array original.
lenguajes.uniq!

p lenguajes

puts "-" * 40

# Ordenar arrays.
numeros = [7, 2, 10, 1, 5]

p numeros.sort
p numeros.sort.reverse

nombres = ["Ana", "Edwin", "Fernando", "Luis"]

# Ordenar por longitud.
nombres_ordenados = nombres.sort_by do |nombre|
  nombre.length
end

p nombres_ordenados

puts "-" * 40

# Revertir el orden.
p nombres
p nombres.reverse

puts "-" * 40

# Convertir un texto en array.
texto = "Ruby,Python,Go"

lenguajes = texto.split(",")

p lenguajes

# Convertir un array en texto.
puts lenguajes.join(" | ")

puts "-" * 40

# Arrays anidados.
equipos = [
  ["Ana", "Luis"],
  ["Edwin", "María"],
  ["Carlos", "Sofía"]
]

puts equipos[0][0]
puts equipos[1][1]

equipos.each_with_index do |equipo, indice|
  puts "Equipo #{indice + 1}: #{equipo.join(" y ")}"
end

puts "-" * 40

# Desestructuración.
usuario = ["Edwin", 26, "México"]

nombre, edad, pais = usuario

puts "Nombre: #{nombre}"
puts "Edad: #{edad}"
puts "País: #{pais}"

puts "-" * 40

# Operaciones entre arrays.
backend = ["Ruby", "Python", "Go"]
frontend = ["JavaScript", "TypeScript", "Ruby"]

# Unión sin duplicados.
p backend | frontend

# Intersección.
p backend & frontend

# Diferencia.
p backend - frontend

# Concatenación.
p backend + frontend

puts "-" * 40

# flatten convierte arrays anidados en un solo array.
numeros_anidados = [
  [1, 2],
  [3, [4, 5]],
  [6]
]

p numeros_anidados.flatten

puts "-" * 40

# compact elimina valores nil.
valores = [10, nil, 20, nil, 30]

p valores.compact

puts "-" * 40

# Ejemplo práctico: carrito de compras.
carrito = [
  {
    nombre: "Teclado",
    precio: 1_200.0,
    cantidad: 1
  },
  {
    nombre: "Mouse",
    precio: 500.0,
    cantidad: 2
  },
  {
    nombre: "Monitor",
    precio: 4_500.0,
    cantidad: 1
  }
]

puts "CARRITO DE COMPRAS"
puts "-" * 40

carrito.each do |producto|
  subtotal = producto[:precio] * producto[:cantidad]

  puts producto[:nombre]
  puts "  Cantidad: #{producto[:cantidad]}"
  puts format("  Precio: $%.2f", producto[:precio])
  puts format("  Subtotal: $%.2f", subtotal)
end

total = carrito.sum do |producto|
  producto[:precio] * producto[:cantidad]
end

puts "-" * 40
puts format("Total: $%.2f", total)