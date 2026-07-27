# frozen_string_literal: true

# 05_operators.rb
# Tema: Operadores
# Nivel: Básico
#
# Operadores aritméticos, de comparación y lógicos.

numero_a = 10
numero_b = 3

puts "Suma: #{numero_a + numero_b}"
puts "Resta: #{numero_a - numero_b}"
puts "Multiplicación: #{numero_a * numero_b}"
puts "División entera: #{numero_a / numero_b}"
puts "División decimal: #{numero_a.to_f / numero_b}"
puts "Residuo: #{numero_a % numero_b}"
puts "Potencia: #{numero_a**numero_b}"

puts "-" * 40

# Comparación.
edad = 26

puts edad == 26
puts edad != 18
puts edad > 18
puts edad < 30
puts edad >= 26
puts edad <= 26

# Operador combinado de comparación.
puts 10 <=> 20 # -1
puts 20 <=> 20 # 0
puts 30 <=> 20 # 1

puts "-" * 40

# Operadores lógicos.
tiene_cuenta = true
cuenta_activa = true
es_admin = false

puede_ingresar = tiene_cuenta && cuenta_activa
puede_configurar = puede_ingresar && es_admin
puede_ver_inicio = puede_ingresar || es_admin

puts "Puede ingresar: #{puede_ingresar}"
puts "Puede configurar: #{puede_configurar}"
puts "Puede ver inicio: #{puede_ver_inicio}"
puts "No es administrador: #{!es_admin}"

# Operadores de asignación.
puntos = 10

puntos += 5
puts "Después de sumar: #{puntos}"

puntos -= 3
puts "Después de restar: #{puntos}"

puntos *= 2
puts "Después de multiplicar: #{puntos}"

# Operador ternario.
stock = 4
estado = stock > 0 ? "Disponible" : "Agotado"

puts "Estado: #{estado}"

# Operador de valor por defecto.
nombre = nil
nombre_mostrado = nombre || "Invitado"

puts "Usuario: #{nombre_mostrado}"

# ||= asigna solamente cuando el valor es nil o false.
configuracion = nil
configuracion ||= "Configuración predeterminada"

puts configuracion

# Ejemplo práctico: calcular total de una compra.
precio = 800.0
cantidad = 2
tiene_descuento = true

subtotal = precio * cantidad
descuento = tiene_descuento ? subtotal * 0.10 : 0
total = subtotal - descuento

puts
puts format("Subtotal: $%.2f", subtotal)
puts format("Descuento: $%.2f", descuento)
puts format("Total: $%.2f", total)