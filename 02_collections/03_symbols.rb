# frozen_string_literal: true

# 03_symbols.rb
# Tema: Symbols
# Nivel: Básico
#
# Los símbolos representan nombres o identificadores inmutables.
# Se utilizan frecuentemente como claves de hashes, estados y opciones.

nombre_como_string = "admin"
nombre_como_symbol = :admin

puts nombre_como_string
puts nombre_como_symbol

puts nombre_como_string.class
puts nombre_como_symbol.class

puts "-" * 40

# Un string y un símbolo no son iguales.
puts "admin" == :admin

# Pueden convertirse entre sí.
puts "admin".to_sym
puts :admin.to_s

puts "-" * 40

# Los símbolos con el mismo valor representan el mismo objeto.
puts :ruby.object_id
puts :ruby.object_id
puts :ruby.object_id

# Dos strings diferentes pueden tener identificadores distintos.
puts "ruby".object_id
puts "ruby".object_id
puts "ruby".object_id

puts "-" * 40

# Los símbolos se utilizan comúnmente como claves de hashes.
usuario = {
  nombre: "Edwin",
  rol: :admin,
  activo: true
}

puts usuario[:nombre]
puts usuario[:rol]

puts "-" * 40

# Esta sintaxis:
configuracion = {
  tema: "oscuro",
  idioma: "es"
}

# Es equivalente a:
otra_configuracion = {
  :tema => "oscuro",
  :idioma => "es"
}

p configuracion
p otra_configuracion

puts "-" * 40

# Símbolos como estados.
estado = :pendiente

case estado
when :pendiente
  puts "La tarea aún no ha comenzado."
when :en_progreso
  puts "La tarea está siendo realizada."
when :completada
  puts "La tarea fue completada."
else
  puts "Estado desconocido."
end

puts "-" * 40

# Símbolos como roles.
rol = :editor

permisos = {
  admin: ["crear", "editar", "eliminar"],
  editor: ["crear", "editar"],
  viewer: ["consultar"]
}

puts "Permisos de #{rol}:"
puts permisos[rol].join(", ")

puts "-" * 40

# Símbolos como argumentos.
def cambiar_estado(nuevo_estado)
  estados_validos = [
    :pendiente,
    :en_progreso,
    :completada,
    :cancelada
  ]

  unless estados_validos.include?(nuevo_estado)
    return "Estado no válido: #{nuevo_estado}"
  end

  "El estado cambió a: #{nuevo_estado}"
end

puts cambiar_estado(:en_progreso)
puts cambiar_estado(:desconocido)

puts "-" * 40

# El operador & convierte un símbolo en un bloque.
nombres = ["edwin", "ana", "luis"]

# Forma extensa.
nombres_mayusculas = nombres.map do |nombre|
  nombre.upcase
end

p nombres_mayusculas

# Forma abreviada utilizando un símbolo.
p nombres.map(&:upcase)

# Equivale aproximadamente a:
#
# nombres.map do |nombre|
#   nombre.upcase
# end

puts "-" * 40

numeros = [1, 2, 3, 4, 5, 6]

p numeros.select(&:even?)
p numeros.reject(&:odd?)

puts "-" * 40

# Métodos de consulta que terminan en ?.
productos = [
  { nombre: "Teclado", disponible: true },
  { nombre: "Mouse", disponible: false },
  { nombre: "Monitor", disponible: true }
]

productos.each do |producto|
  estado = producto[:disponible] ? :disponible : :agotado

  puts "#{producto[:nombre]}: #{estado}"
end

puts "-" * 40

# Ejemplo práctico: sistema de pedidos.
pedido = {
  id: 1001,
  cliente: "Edwin",
  estado: :pendiente
}

transiciones = {
  pendiente: [:pagado, :cancelado],
  pagado: [:enviado, :cancelado],
  enviado: [:entregado],
  entregado: [],
  cancelado: []
}

nuevo_estado = :pagado
estado_actual = pedido[:estado]

if transiciones[estado_actual].include?(nuevo_estado)
  pedido[:estado] = nuevo_estado
  puts "Estado actualizado a: #{pedido[:estado]}"
else
  puts "No se puede cambiar de #{estado_actual} a #{nuevo_estado}."
end