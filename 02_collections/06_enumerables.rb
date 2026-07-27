# frozen_string_literal: true

# 06_enumerables.rb
# Tema: Enumerable
# Nivel: Intermedio
#
# Enumerable proporciona métodos para recorrer, transformar,
# filtrar, buscar, ordenar y agrupar colecciones.

numeros = [1, 2, 3, 4, 5, 6]

puts "each"
puts "-" * 40

numeros.each do |numero|
  puts numero
end

puts
puts "map"
puts "-" * 40

# map transforma cada elemento y devuelve un nuevo array.
cuadrados = numeros.map do |numero|
  numero**2
end

p cuadrados

# Versión abreviada.
p numeros.map(&:to_s)

puts
puts "select"
puts "-" * 40

# select conserva los elementos que cumplen la condición.
pares = numeros.select do |numero|
  numero.even?
end

p pares

puts
puts "reject"
puts "-" * 40

# reject elimina los elementos que cumplen la condición.
sin_pares = numeros.reject do |numero|
  numero.even?
end

p sin_pares

puts
puts "find"
puts "-" * 40

# find devuelve el primer elemento que cumple la condición.
primer_mayor_a_tres = numeros.find do |numero|
  numero > 3
end

puts primer_mayor_a_tres

# find también se llama detect.
primer_par = numeros.detect(&:even?)

puts primer_par

puts
puts "find_all"
puts "-" * 40

# find_all es equivalente a select.
p numeros.find_all(&:odd?)

puts
puts "any?"
puts "-" * 40

# any? comprueba si al menos un elemento cumple la condición.
puts numeros.any?(&:even?)
puts numeros.any? { |numero| numero > 10 }

puts
puts "all?"
puts "-" * 40

# all? comprueba si todos los elementos cumplen la condición.
puts numeros.all? { |numero| numero.positive? }
puts numeros.all?(&:even?)

puts
puts "none?"
puts "-" * 40

# none? comprueba que ningún elemento cumpla la condición.
puts numeros.none?(&:negative?)
puts numeros.none? { |numero| numero > 10 }

puts
puts "one?"
puts "-" * 40

# one? comprueba que exactamente un elemento cumpla la condición.
puts numeros.one? { |numero| numero == 3 }
puts numeros.one?(&:even?)

puts
puts "count"
puts "-" * 40

puts numeros.count
puts numeros.count(&:even?)
puts numeros.count(3)

puts
puts "sum"
puts "-" * 40

puts numeros.sum

productos = [
  { nombre: "Teclado", precio: 1_200.0 },
  { nombre: "Mouse", precio: 500.0 },
  { nombre: "Monitor", precio: 4_500.0 }
]

total = productos.sum do |producto|
  producto[:precio]
end

puts format("Total: $%.2f", total)

puts
puts "reduce"
puts "-" * 40

# reduce también se conoce como inject.
suma = numeros.reduce(0) do |acumulador, numero|
  acumulador + numero
end

puts suma

# Forma abreviada.
puts numeros.reduce(0, :+)
puts numeros.inject(1, :*)

puts
puts "min y max"
puts "-" * 40

puts numeros.min
puts numeros.max

producto_mas_barato = productos.min_by do |producto|
  producto[:precio]
end

producto_mas_caro = productos.max_by do |producto|
  producto[:precio]
end

puts "Más barato: #{producto_mas_barato[:nombre]}"
puts "Más caro: #{producto_mas_caro[:nombre]}"

puts
puts "minmax"
puts "-" * 40

p numeros.minmax

puts
puts "sort"
puts "-" * 40

numeros_desordenados = [5, 2, 8, 1, 3]

p numeros_desordenados.sort
p numeros_desordenados.sort.reverse

puts
puts "sort_by"
puts "-" * 40

productos_ordenados = productos.sort_by do |producto|
  producto[:precio]
end

productos_ordenados.each do |producto|
  puts format("%s: $%.2f", producto[:nombre], producto[:precio])
end

puts
puts "group_by"
puts "-" * 40

usuarios = [
  { nombre: "Ana", rol: :admin },
  { nombre: "Edwin", rol: :developer },
  { nombre: "Luis", rol: :developer },
  { nombre: "María", rol: :designer },
  { nombre: "Carlos", rol: :developer }
]

usuarios_por_rol = usuarios.group_by do |usuario|
  usuario[:rol]
end

usuarios_por_rol.each do |rol, usuarios_del_rol|
  nombres = usuarios_del_rol.map { |usuario| usuario[:nombre] }

  puts "#{rol}: #{nombres.join(", ")}"
end

puts
puts "partition"
puts "-" * 40

# partition divide una colección en dos grupos.
pares, impares = numeros.partition(&:even?)

p pares
p impares

puts
puts "each_with_index"
puts "-" * 40

productos.each_with_index do |producto, indice|
  puts "#{indice + 1}. #{producto[:nombre]}"
end

puts
puts "each_with_object"
puts "-" * 40

# each_with_object permite construir un nuevo objeto.
precios_por_nombre = productos.each_with_object({}) do |producto, resultado|
  resultado[producto[:nombre]] = producto[:precio]
end

p precios_por_nombre

puts
puts "filter_map"
puts "-" * 40

# filter_map filtra y transforma en una sola operación.
numeros_pares_duplicados = numeros.filter_map do |numero|
  numero * 2 if numero.even?
end

p numeros_pares_duplicados

# Equivalente aproximado:
resultado = numeros
  .select(&:even?)
  .map { |numero| numero * 2 }

p resultado

puts
puts "flat_map"
puts "-" * 40

usuarios = [
  {
    nombre: "Edwin",
    lenguajes: ["Ruby", "Python"]
  },
  {
    nombre: "Ana",
    lenguajes: ["JavaScript", "Ruby"]
  }
]

lenguajes = usuarios.flat_map do |usuario|
  usuario[:lenguajes]
end

p lenguajes
p lenguajes.uniq

puts
puts "take y drop"
puts "-" * 40

p numeros.take(3)
p numeros.drop(3)

puts
puts "take_while y drop_while"
puts "-" * 40

p numeros.take_while { |numero| numero < 4 }
p numeros.drop_while { |numero| numero < 4 }

puts
puts "first"
puts "-" * 40

puts numeros.first
p numeros.first(3)

puts
puts "each_slice"
puts "-" * 40

# Divide una colección en grupos.
(1..10).each_slice(3) do |grupo|
  p grupo
end

puts
puts "each_cons"
puts "-" * 40

# Recorre grupos consecutivos.
[10, 20, 30, 40].each_cons(2) do |anterior, actual|
  diferencia = actual - anterior

  puts "#{anterior} -> #{actual}: diferencia #{diferencia}"
end

puts
puts "zip"
puts "-" * 40

nombres = ["Ana", "Edwin", "Luis"]
edades = [25, 26, 30]

p nombres.zip(edades)

nombres.zip(edades).each do |nombre, edad|
  puts "#{nombre} tiene #{edad} años."
end

puts
puts "tally"
puts "-" * 40

lenguajes = [
  "Ruby",
  "Python",
  "Ruby",
  "Go",
  "Python",
  "Ruby"
]

p lenguajes.tally

puts
puts "Métodos encadenados"
puts "-" * 40

productos = [
  { nombre: "Teclado", precio: 1_200.0, stock: 4 },
  { nombre: "Mouse", precio: 500.0, stock: 0 },
  { nombre: "Monitor", precio: 4_500.0, stock: 2 },
  { nombre: "Webcam", precio: 900.0, stock: 3 },
  { nombre: "Audífonos", precio: 1_500.0, stock: 0 }
]

nombres_disponibles = productos
  .select { |producto| producto[:stock].positive? }
  .sort_by { |producto| producto[:precio] }
  .map { |producto| producto[:nombre] }

p nombres_disponibles

puts
puts "Ejemplo práctico: reporte de ventas"
puts "-" * 40

ventas = [
  {
    producto: "Teclado",
    categoria: :accesorios,
    cantidad: 2,
    precio_unitario: 1_200.0
  },
  {
    producto: "Mouse",
    categoria: :accesorios,
    cantidad: 4,
    precio_unitario: 500.0
  },
  {
    producto: "Monitor",
    categoria: :monitores,
    cantidad: 1,
    precio_unitario: 4_500.0
  },
  {
    producto: "Webcam",
    categoria: :accesorios,
    cantidad: 3,
    precio_unitario: 900.0
  }
]

ventas_con_total = ventas.map do |venta|
  total_venta = venta[:cantidad] * venta[:precio_unitario]

  venta.merge(total: total_venta)
end

ventas_con_total.each do |venta|
  puts format(
    "%s: %d unidades - $%.2f",
    venta[:producto],
    venta[:cantidad],
    venta[:total]
  )
end

total_general = ventas_con_total.sum do |venta|
  venta[:total]
end

puts format("Total general: $%.2f", total_general)

ventas_por_categoria = ventas_con_total.group_by do |venta|
  venta[:categoria]
end

puts
puts "Totales por categoría:"

ventas_por_categoria.each do |categoria, ventas_de_categoria|
  total_categoria = ventas_de_categoria.sum do |venta|
    venta[:total]
  end

  puts format("%s: $%.2f", categoria, total_categoria)
end

producto_mas_vendido = ventas.max_by do |venta|
  venta[:cantidad]
end

puts
puts "Producto con más unidades vendidas:"
puts "#{producto_mas_vendido[:producto]}: #{producto_mas_vendido[:cantidad]}"