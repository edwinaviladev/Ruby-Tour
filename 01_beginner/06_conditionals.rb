# frozen_string_literal: true

# 06_conditionals.rb
# Tema: Condicionales
# Nivel: Básico
#
# Condicionales if, elsif, else, unless y case.

edad = 26

if edad >= 18
  puts "La persona es mayor de edad."
else
  puts "La persona es menor de edad."
end

# Varias condiciones.
calificacion = 85

if calificacion >= 90
  puts "Excelente"
elsif calificacion >= 80
  puts "Muy bien"
elsif calificacion >= 70
  puts "Aprobado"
else
  puts "Necesitas seguir practicando"
end

# Condición en una sola línea.
puts "Puedes registrarte." if edad >= 18

# unless significa "a menos que" o "si no".
cuenta_bloqueada = false

unless cuenta_bloqueada
  puts "Puedes iniciar sesión."
end

puts "No hay productos disponibles." unless 0 > 0

# case compara un valor contra distintas opciones.
rol = :editor

case rol
when :admin
  puts "Acceso completo."
when :editor
  puts "Puede crear y modificar contenido."
when :viewer
  puts "Solo puede consultar contenido."
else
  puts "Rol desconocido."
end

# case también permite trabajar con rangos.
temperatura = 28

case temperatura
when -Float::INFINITY..10
  puts "Hace frío."
when 11..20
  puts "El clima es fresco."
when 21..30
  puts "El clima es agradable."
else
  puts "Hace mucho calor."
end

# Valores truthy y falsy.
# En Ruby solamente false y nil son falsy.
if 0
  puts "El número 0 se considera verdadero en Ruby."
end

if ""
  puts "Una cadena vacía también se considera verdadera."
end

# Ejemplo práctico: autorización de usuario.
usuario = {
  nombre: "Edwin",
  activo: true,
  rol: :admin
}

if !usuario[:activo]
  puts "La cuenta está desactivada."
elsif usuario[:rol] == :admin
  puts "#{usuario[:nombre]} puede acceder al panel administrativo."
else
  puts "#{usuario[:nombre]} puede acceder al panel general."
end

# Ejemplo práctico: costo de envío.
total_compra = 850

costo_envio =
  if total_compra >= 1_000
    0
  else
    99
  end

puts "Costo de envío: $#{costo_envio}"