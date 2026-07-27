# frozen_string_literal: true

# 04_ranges.rb
# Tema: Ranges
# Nivel: Básico
#
# Los rangos representan una secuencia de valores.

# Rango inclusivo.
numeros_inclusivos = 1..5

# Incluye el número 5.
p numeros_inclusivos.to_a

# Rango exclusivo.
numeros_exclusivos = 1...5

# No incluye el número 5.
p numeros_exclusivos.to_a

puts "-" * 40

# Recorrer un rango.
(1..5).each do |numero|
  puts "Número: #{numero}"
end

puts "-" * 40

# Rangos de letras.
p ("a".."e").to_a
p ("A".."E").to_a

puts "-" * 40

# Consultar si un valor pertenece a un rango.
edad = 26

puts (18..65).include?(edad)
puts (18..65).cover?(edad)

puts "-" * 40

# include? verifica los elementos del rango.
# cover? verifica si un valor está entre los límites.
#
# En rangos numéricos simples suelen producir el mismo resultado.

puts (1..10).include?(5)
puts (1..10).cover?(5)

puts "-" * 40

# Rangos en condicionales.
temperatura = 28

case temperatura
when -Float::INFINITY..10
  puts "Hace frío."
when 11..20
  puts "El clima es fresco."
when 21..30
  puts "El clima es agradable."
else
  puts "Hace calor."
end

puts "-" * 40

# Rangos para clasificar calificaciones.
calificacion = 87

resultado =
  case calificacion
  when 90..100
    "Excelente"
  when 80...90
    "Muy bien"
  when 70...80
    "Aprobado"
  when 0...70
    "No aprobado"
  else
    "Calificación no válida"
  end

puts resultado

puts "-" * 40

# Seleccionar partes de un array.
lenguajes = [
  "Ruby",
  "Python",
  "Go",
  "JavaScript",
  "Java"
]

p lenguajes[0..2]
p lenguajes[0...2]
p lenguajes[2..]
p lenguajes[..2]

puts "-" * 40

# Seleccionar partes de un string.
texto = "Aprendiendo Ruby"

puts texto[0..9]
puts texto[11..]
puts texto[..9]

puts "-" * 40

# Rangos descendentes con downto.
5.downto(1) do |numero|
  puts numero
end

puts "¡Inicio!"

puts "-" * 40

# Rangos con step.
(0..20).step(5) do |numero|
  puts numero
end

puts "-" * 40

# Rangos infinitos.
desde_diez = 10..
hasta_diez = ..10

puts desde_diez.cover?(100)
puts hasta_diez.cover?(-100)

puts "-" * 40

# Los rangos infinitos son útiles para case.
precio = 1_500

categoria =
  case precio
  when ..500
    :economico
  when 501..1_500
    :medio
  when 1_501..5_000
    :premium
  else
    :lujo
  end

puts "Categoría: #{categoria}"

puts "-" * 40

# Ejemplo práctico: paginación.
productos = [
  "Producto 1",
  "Producto 2",
  "Producto 3",
  "Producto 4",
  "Producto 5",
  "Producto 6",
  "Producto 7",
  "Producto 8",
  "Producto 9",
  "Producto 10"
]

pagina = 2
elementos_por_pagina = 3

inicio = (pagina - 1) * elementos_por_pagina
fin = inicio + elementos_por_pagina - 1

productos_de_la_pagina = productos[inicio..fin]

puts "Página #{pagina}:"

productos_de_la_pagina.each do |producto|
  puts producto
end

puts "-" * 40

# Ejemplo práctico: disponibilidad de horarios.
hora = 15
horario_laboral = 9...18

if horario_laboral.cover?(hora)
  puts "El negocio está abierto."
else
  puts "El negocio está cerrado."
end