# frozen_string_literal: true

# 05_blocks.rb
# Tema: Blocks
# Nivel: Intermedio
#
# Un bloque es un fragmento de código que puede enviarse a un método.

# Bloque de una sola línea.
3.times { puts "Hola desde un bloque" }

puts "-" * 40

# Bloque de varias líneas.
3.times do |indice|
  puts "Iteración #{indice + 1}"
end

puts "-" * 40

# Parámetros de bloque.
lenguajes = ["Ruby", "Python", "Go"]

lenguajes.each do |lenguaje|
  puts "Lenguaje: #{lenguaje}"
end

puts "-" * 40

# Un bloque puede acceder a variables externas.
prefijo = "Estoy aprendiendo"

lenguajes.each do |lenguaje|
  puts "#{prefijo} #{lenguaje}"
end

puts "-" * 40

# yield ejecuta el bloque recibido por un método.
def ejecutar
  puts "Antes del bloque"

  yield

  puts "Después del bloque"
end

ejecutar do
  puts "Ejecutando el contenido del bloque"
end

puts "-" * 40

# yield también puede enviar argumentos.
def procesar_usuario(nombre)
  puts "Procesando usuario..."

  yield(nombre)

  puts "Usuario procesado."
end

procesar_usuario("Edwin") do |nombre|
  puts "Hola, #{nombre}."
end

puts "-" * 40

# Comprobar si se recibió un bloque.
def ejecutar_tarea
  unless block_given?
    puts "No se recibió ninguna tarea."
    return
  end

  yield
end

ejecutar_tarea

ejecutar_tarea do
  puts "Realizando una tarea."
end

puts "-" * 40

# Capturar un bloque con &block.
def medir_tiempo(&block)
  inicio = Process.clock_gettime(Process::CLOCK_MONOTONIC)

  block.call

  fin = Process.clock_gettime(Process::CLOCK_MONOTONIC)
  duracion = fin - inicio

  puts format("Duración: %.6f segundos", duracion)
end

medir_tiempo do
  total = (1..100_000).sum
  puts "Resultado: #{total}"
end

puts "-" * 40

# Un Proc guarda un bloque para utilizarlo posteriormente.
saludar = Proc.new do |nombre|
  puts "Hola, #{nombre}."
end

saludar.call("Edwin")
saludar.call("Ana")

puts "-" * 40

# Sintaxis abreviada de Proc.
duplicar = proc { |numero| numero * 2 }

puts duplicar.call(5)
puts duplicar.call(10)

puts "-" * 40

# Lambda.
sumar = lambda do |numero_a, numero_b|
  numero_a + numero_b
end

puts sumar.call(10, 5)

# Sintaxis abreviada.
multiplicar = ->(numero_a, numero_b) { numero_a * numero_b }

puts multiplicar.call(4, 3)

puts "-" * 40

# Diferencia entre Proc y lambda en los argumentos.
proc_suma = proc do |numero_a, numero_b|
  numero_a.to_i + numero_b.to_i
end

lambda_suma = lambda do |numero_a, numero_b|
  numero_a + numero_b
end

# Un Proc es más flexible con el número de argumentos.
puts proc_suma.call(10)

# Una lambda exige la cantidad correcta de argumentos.
puts lambda_suma.call(10, 5)

# La siguiente línea produciría ArgumentError:
# puts lambda_suma.call(10)

puts "-" * 40

# Enviar un Proc como bloque con &.
numeros = [1, 2, 3, 4]

elevar_al_cuadrado = proc do |numero|
  numero**2
end

p numeros.map(&elevar_al_cuadrado)

puts "-" * 40

# Un método puede recibir argumentos y un bloque.
def aplicar_descuento(productos, porcentaje)
  productos.map do |producto|
    precio_final = producto[:precio] * (1 - porcentaje)

    yield(producto, precio_final) if block_given?

    producto.merge(precio_final: precio_final)
  end
end

productos = [
  { nombre: "Teclado", precio: 1_200.0 },
  { nombre: "Mouse", precio: 500.0 },
  { nombre: "Monitor", precio: 4_500.0 }
]

productos_con_descuento = aplicar_descuento(productos, 0.10) do |producto, precio_final|
  puts format(
    "%s: $%.2f -> $%.2f",
    producto[:nombre],
    producto[:precio],
    precio_final
  )
end

p productos_con_descuento

puts "-" * 40

# Ejemplo práctico: envolver una operación.
def con_registro(nombre)
  puts "[INICIO] #{nombre}"

  resultado = yield

  puts "[FIN] #{nombre}"

  resultado
rescue StandardError => error
  puts "[ERROR] #{error.message}"
  nil
end

resultado = con_registro("Calcular promedio") do
  calificaciones = [80, 90, 100]
  calificaciones.sum.to_f / calificaciones.length
end

puts "Promedio: #{resultado}"