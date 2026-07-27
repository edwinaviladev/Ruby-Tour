# frozen_string_literal: true

# 03_types.rb
# Tema: Tipos de datos
# Nivel: Básico
#
# Tipos de datos comunes en Ruby.

texto = "Ruby"
entero = 42
decimal = 19.99
verdadero = true
falso = false
sin_valor = nil
simbolo = :admin
lista = ["Ruby", "Rails", "Sinatra"]
usuario = {
  nombre: "Edwin",
  edad: 26
}
rango = 1..5

puts texto.class
puts entero.class
puts decimal.class
puts verdadero.class
puts falso.class
puts sin_valor.class
puts simbolo.class
puts lista.class
puts usuario.class
puts rango.class

puts "-" * 40

# Conversión entre tipos.
edad_texto = "26"
edad_numero = edad_texto.to_i

puts edad_texto
puts edad_texto.class
puts edad_numero
puts edad_numero.class

precio_texto = "149.95"
precio_numero = precio_texto.to_f

puts precio_numero
puts precio_numero.class

numero = 100
puts numero.to_s
puts numero.to_s.class

# Cualquier objeto puede consultarse con métodos como nil? o is_a?
valor = nil

puts "¿Es nil?: #{valor.nil?}"
puts "¿42 es un Integer?: #{42.is_a?(Integer)}"
puts "¿Ruby es un String?: #{"Ruby".is_a?(String)}"

# Símbolos.
# Se utilizan frecuentemente como identificadores y claves de hashes.
rol = :admin

if rol == :admin
  puts "El usuario tiene permisos de administrador."
end

# Arrays.
lenguajes = ["Ruby", "Python", "Go"]

puts "Primer lenguaje: #{lenguajes[0]}"
puts "Cantidad de lenguajes: #{lenguajes.length}"

# Hashes.
persona = {
  nombre: "Edwin",
  edad: 26,
  lenguajes: lenguajes
}

puts "Nombre: #{persona[:nombre]}"
puts "Lenguajes: #{persona[:lenguajes].join(", ")}"

# Rangos.
puts "Números del 1 al 5: #{(1..5).to_a}"
puts "Números del 1 al 4: #{(1...5).to_a}"