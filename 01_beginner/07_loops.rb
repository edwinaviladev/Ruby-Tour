# frozen_string_literal: true

# 07_loops.rb
# Tema: Loops
# Nivel: Básico
#
# Diferentes formas de repetir instrucciones.

puts "Ejemplo con times"

5.times do |indice|
  puts "Iteración #{indice + 1}"
end

puts "-" * 40
puts "Ejemplo con each"

lenguajes = ["Ruby", "Python", "Go"]

lenguajes.each do |lenguaje|
  puts "Estoy aprendiendo #{lenguaje}"
end

puts "-" * 40
puts "Índice y valor"

lenguajes.each_with_index do |lenguaje, indice|
  puts "#{indice + 1}. #{lenguaje}"
end

puts "-" * 40
puts "Recorrer un rango"

(1..5).each do |numero|
  puts "Número: #{numero}"
end

puts "-" * 40
puts "while"

contador = 1

while contador <= 5
  puts "Contador: #{contador}"
  contador += 1
end

puts "-" * 40
puts "until"

intentos = 0

until intentos == 3
  intentos += 1
  puts "Intento #{intentos}"
end

puts "-" * 40
puts "Recorrer un hash"

usuario = {
  nombre: "Edwin",
  edad: 26,
  lenguaje: "Ruby"
}

usuario.each do |clave, valor|
  puts "#{clave}: #{valor}"
end

puts "-" * 40
puts "Control de ciclos"

numeros = [1, 2, 3, 4, 5, 6]

numeros.each do |numero|
  next if numero.odd?
  break if numero > 4

  puts "Número par procesado: #{numero}"
end

puts "-" * 40
puts "Transformar elementos con map"

precios = [100, 250, 500]

precios_con_iva = precios.map do |precio|
  precio * 1.16
end

p precios
p precios_con_iva

puts "-" * 40
puts "Filtrar elementos con select"

usuarios = [
  { nombre: "Ana", activo: true },
  { nombre: "Luis", activo: false },
  { nombre: "Edwin", activo: true }
]

usuarios_activos = usuarios.select do |usuario_actual|
  usuario_actual[:activo]
end

usuarios_activos.each do |usuario_activo|
  puts "#{usuario_activo[:nombre]} está activo."
end

puts "-" * 40
puts "Acumular valores con sum y reduce"

ventas = [150, 300, 250]

puts "Total de ventas: $#{ventas.sum}"

total_manual = ventas.reduce(0) do |acumulador, venta|
  acumulador + venta
end

puts "Total calculado con reduce: $#{total_manual}"

# Ejemplo práctico: inventario.
productos = [
  { nombre: "Teclado", precio: 1_200, stock: 3 },
  { nombre: "Mouse", precio: 500, stock: 0 },
  { nombre: "Monitor", precio: 4_500, stock: 2 }
]

puts
puts "Productos disponibles"

productos.each do |producto|
  next if producto[:stock].zero?

  valor_inventario = producto[:precio] * producto[:stock]

  puts "#{producto[:nombre]}"
  puts "  Stock: #{producto[:stock]}"
  puts "  Valor del inventario: $#{valor_inventario}"
end