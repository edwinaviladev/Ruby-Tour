# frozen_string_literal: true

# 08_methods.rb
# Tema: Métodos
# Nivel: Básico
#
# Definición y uso de métodos.

def saludar
  puts "Hola desde un método."
end

saludar

# Método con parámetros.
def saludar_usuario(nombre)
  puts "Hola, #{nombre}."
end

saludar_usuario("Edwin")
saludar_usuario("Ana")

# Parámetros con valores predeterminados.
def crear_saludo(nombre, saludo = "Hola")
  "#{saludo}, #{nombre}."
end

puts crear_saludo("Edwin")
puts crear_saludo("Edwin", "Buenos días")

# Ruby devuelve automáticamente la última expresión.
def sumar(numero_a, numero_b)
  numero_a + numero_b
end

resultado = sumar(10, 5)
puts "Resultado: #{resultado}"

# return puede utilizarse para terminar anticipadamente.
def dividir(dividendo, divisor)
  return "No se puede dividir entre cero." if divisor.zero?

  dividendo.to_f / divisor
end

puts dividir(10, 2)
puts dividir(10, 0)

# Argumentos nombrados.
def crear_usuario(nombre:, edad:, activo: true)
  {
    nombre: nombre,
    edad: edad,
    activo: activo
  }
end

usuario = crear_usuario(
  nombre: "Edwin",
  edad: 26
)

p usuario

# Cantidad variable de argumentos.
def calcular_promedio(*calificaciones)
  return 0 if calificaciones.empty?

  calificaciones.sum.to_f / calificaciones.length
end

puts calcular_promedio(80, 90, 100)
puts calcular_promedio(75, 85)
puts calcular_promedio

# Método que recibe un bloque.
def ejecutar_tarea(nombre)
  puts "Iniciando: #{nombre}"

  yield if block_given?

  puts "Finalizando: #{nombre}"
end

ejecutar_tarea("Generar reporte") do
  puts "Procesando información..."
end

# Métodos de validación.
def mayor_de_edad?(edad)
  edad >= 18
end

puts mayor_de_edad?(26)
puts mayor_de_edad?(15)

# Métodos que modifican valores suelen terminar con !.
def normalizar_nombre!(nombre)
  nombre.strip!
  nombre.downcase!
  nombre.capitalize!
end

nombre = "  EDWIN  "

normalizar_nombre!(nombre)

puts nombre

# Ejemplo práctico: calcular el total de una compra.
def calcular_total(precio:, cantidad:, descuento: 0)
  subtotal = precio * cantidad
  monto_descuento = subtotal * descuento
  subtotal - monto_descuento
end

total = calcular_total(
  precio: 1_200,
  cantidad: 2,
  descuento: 0.10
)

puts format("Total de la compra: $%.2f", total)

# Ejemplo práctico: mostrar información de un producto.
def mostrar_producto(producto)
  estado = producto[:stock].positive? ? "Disponible" : "Agotado"

  puts "-" * 30
  puts "Producto: #{producto[:nombre]}"
  puts format("Precio: $%.2f", producto[:precio])
  puts "Stock: #{producto[:stock]}"
  puts "Estado: #{estado}"
end

producto = {
  nombre: "Teclado mecánico",
  precio: 1_299.99,
  stock: 5
}

mostrar_producto(producto)

# Ejemplo práctico: aplicar impuestos.
def aplicar_impuesto(precio, porcentaje: 0.16)
  precio + (precio * porcentaje)
end

puts format("Precio con IVA: $%.2f", aplicar_impuesto(1_000))
puts format(
  "Precio con impuesto del 8%%: $%.2f",
  aplicar_impuesto(1_000, porcentaje: 0.08)
)