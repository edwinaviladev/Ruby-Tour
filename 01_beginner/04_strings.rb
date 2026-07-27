# frozen_string_literal: true

# 04_strings.rb
# Tema: Strings
# Nivel: Básico
#
# Creación y manipulación de cadenas de texto.

nombre = "Edwin"
lenguaje = "Ruby"

# Interpolación.
mensaje = "Hola, #{nombre}. Estás aprendiendo #{lenguaje}."
puts mensaje

# Las comillas simples no procesan interpolación.
puts 'Hola, #{nombre}'

# Concatenación.
saludo = "Hola, " + nombre
puts saludo

# Métodos comunes.
texto = "  ruby es divertido  "

puts texto.upcase
puts texto.downcase
puts texto.capitalize
puts texto.strip
puts texto.length
puts texto.empty?

# Consultar contenido.
frase = "Estoy aprendiendo Ruby"

puts frase.include?("Ruby")
puts frase.start_with?("Estoy")
puts frase.end_with?("Ruby")

# Reemplazar contenido.
puts frase.gsub("Ruby", "Ruby on Rails")

# Separar una cadena.
tecnologias = "Ruby,Python,Go,JavaScript"
lista = tecnologias.split(",")

p lista

# Unir un array.
puts lista.join(" | ")

# Acceder a caracteres y secciones.
palabra = "Ruby"

puts palabra[0]
puts palabra[-1]
puts palabra[0, 2]

# Repetir cadenas.
puts "=" * 40
puts "REPORTE".center(40)
puts "=" * 40

# Heredoc para textos de varias líneas.
descripcion = <<~TEXT
  Ruby es un lenguaje dinámico.
  Fue diseñado para ser agradable de escribir.
  Ruby on Rails es uno de sus frameworks más conocidos.
TEXT

puts descripcion

# Ejemplo práctico: crear un nombre de usuario.
nombre_completo = "Edwin Ávila García"

nombre_usuario = nombre_completo
  .downcase
  .strip
  .gsub("á", "a")
  .gsub("é", "e")
  .gsub("í", "i")
  .gsub("ó", "o")
  .gsub("ú", "u")
  .gsub(" ", "_")

puts "Nombre de usuario: #{nombre_usuario}"

# Ejemplo práctico: ocultar parte de un correo.
correo = "edwin@example.com"
usuario, dominio = correo.split("@")

usuario_oculto = "#{usuario[0]}#{'*' * (usuario.length - 1)}"

puts "Correo protegido: #{usuario_oculto}@#{dominio}"