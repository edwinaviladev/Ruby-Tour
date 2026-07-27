# frozen_string_literal: true

# 08_regex.rb
# Tema: Expresiones regulares
# Nivel: Intermedio
#
# Una expresión regular permite buscar y validar
# patrones dentro de textos.

text = "Estoy aprendiendo Ruby"

# Una expresión regular se escribe entre / /.

pattern = /Ruby/

puts text.match?(pattern)
puts text.include?("Ruby")

puts "-" * 40

# =~ devuelve la posición de la coincidencia.
# Devuelve nil cuando no encuentra nada.

position = text =~ /Ruby/

puts position.inspect

missing_position = text =~ /Python/

puts missing_position.inspect

puts "-" * 40

# match devuelve un objeto MatchData.

match = text.match(/Ruby/)

puts match.inspect
puts match[0]
puts match.begin(0)
puts match.end(0)

puts "-" * 40

# Ignorar mayúsculas y minúsculas con i.

puts "ruby".match?(/Ruby/i)
puts "RUBY".match?(/Ruby/i)
puts "RuBy".match?(/Ruby/i)

puts "-" * 40

# Punto:
# representa casi cualquier carácter.

puts "Ruby".match?(/R.by/)
puts "Raby".match?(/R.by/)
puts "R1by".match?(/R.by/)

puts "-" * 40

# Clases de caracteres.

puts "Ruby3".match?(/[0-9]/)
puts "Ruby".match?(/[A-Z]/)
puts "ruby".match?(/[a-z]/)

puts "-" * 40

# Atajos comunes:
#
# \d -> dígito
# \w -> letra, número o guion bajo
# \s -> espacio en blanco
#
# \D -> no es dígito
# \W -> no es carácter de palabra
# \S -> no es espacio

puts "Ruby 3".match?(/\d/)
puts "Ruby".match?(/\w/)
puts "Ruby 3".match?(/\s/)

puts "-" * 40

# Cuantificadores:
#
# *  cero o más
# +  uno o más
# ?  cero o uno
# {n} cantidad exacta
# {n,m} entre n y m

puts "12345".match?(/\d+/)
puts "12345".match?(/\d{5}/)
puts "123".match?(/\d{4,6}/)
puts "12345".match?(/\d{4,6}/)

puts "-" * 40

# Anclas:
#
# ^  inicio de línea
# $  final de línea
# \A inicio completo del texto
# \z final completo del texto

puts "Ruby developer".match?(/^Ruby/)
puts "Learning Ruby".match?(/Ruby$/)

puts "Ruby\nPython".match?(/\ARuby/)
puts "Ruby\nPython".match?(/Python\z/)

puts "-" * 40

# Alternativas con |.

language_pattern = /Ruby|Python|Go/

puts "Estoy aprendiendo Ruby".match?(language_pattern)
puts "Estoy aprendiendo Java".match?(language_pattern)

puts "-" * 40

# Grupos de captura.

date_text = "2026-07-26"

date_match = date_text.match(
  /(\d{4})-(\d{2})-(\d{2})/
)

if date_match
  puts "Fecha completa: #{date_match[0]}"
  puts "Año: #{date_match[1]}"
  puts "Mes: #{date_match[2]}"
  puts "Día: #{date_match[3]}"
end

puts "-" * 40

# Grupos con nombre.

named_date_match = date_text.match(
  /(?<year>\d{4})-(?<month>\d{2})-(?<day>\d{2})/
)

if named_date_match
  puts "Año: #{named_date_match[:year]}"
  puts "Mes: #{named_date_match[:month]}"
  puts "Día: #{named_date_match[:day]}"
end

puts "-" * 40

# scan encuentra todas las coincidencias.

text = "Productos: 10 teclados, 5 mouse y 2 monitores"

numbers = text.scan(/\d+/)

p numbers
p numbers.map(&:to_i)

puts "-" * 40

# gsub reemplaza todas las coincidencias.

phone = "229-123-4567"

normalized_phone = phone.gsub(/\D/, "")

puts normalized_phone

puts "-" * 40

# sub reemplaza solamente la primera coincidencia.

text = "Ruby Ruby Ruby"

puts text.sub(/Ruby/, "Python")
puts text.gsub(/Ruby/, "Python")

puts "-" * 40

# split puede recibir una expresión regular.

technologies = "Ruby, Python;Go | JavaScript"

list = technologies.split(/\s*[,;|]\s*/)

p list

puts "-" * 40

# Validar un nombre de usuario.

username_pattern = /\A[a-zA-Z][a-zA-Z0-9_]{2,15}\z/

usernames = [
  "edwin",
  "edwin_26",
  "26edwin",
  "a",
  "nombre-demasiado-largo"
]

usernames.each do |username|
  valid = username.match?(username_pattern)

  puts "#{username}: #{valid ? "válido" : "inválido"}"
end

puts "-" * 40

# Validación básica de correo.
#
# Las direcciones de correo reales pueden ser muy complejas.
# Este patrón es deliberadamente sencillo para aprendizaje.

email_pattern = /\A[\w.+-]+@[\w.-]+\.[a-zA-Z]{2,}\z/

emails = [
  "edwin@example.com",
  "user.name+tag@example.com",
  "invalid-email",
  "user@localhost",
  "@example.com"
]

emails.each do |email|
  valid = email.match?(email_pattern)

  puts "#{email}: #{valid ? "válido" : "inválido"}"
end

puts "-" * 40

# Validar una fecha con formato.
#
# Esto comprueba el formato, pero no que la fecha exista.
# Por ejemplo, también aceptaría 2026-99-99.

date_pattern = /\A\d{4}-\d{2}-\d{2}\z/

puts "2026-07-26".match?(date_pattern)
puts "26/07/2026".match?(date_pattern)

puts "-" * 40

# Reemplazar información sensible.

text = "Mi tarjeta termina en 1234 y mi código es 9876."

protected_text = text.gsub(/\d{4}/, "****")

puts protected_text

puts "-" * 40

# Capturas en gsub.

full_name = "Edwin Avila"

reversed_name = full_name.gsub(
  /(\w+)\s+(\w+)/,
  '\2, \1'
)

puts reversed_name

puts "-" * 40

# Utilizar bloques con gsub.

text = "Los precios son 100, 250 y 500."

updated_text = text.gsub(/\d+/) do |number|
  (number.to_i * 2).to_s
end

puts updated_text

puts "-" * 40

# Escapar texto dinámico.
#
# Regexp.escape evita que caracteres especiales
# sean interpretados como parte del patrón.

search_term = "Ruby 3.3+"

safe_pattern = Regexp.new(
  Regexp.escape(search_term),
  Regexp::IGNORECASE
)

puts "Curso de Ruby 3.3+".match?(safe_pattern)

puts "-" * 40

# Ejemplo práctico: analizar una línea de log.

log_line = "[2026-07-26 18:30:15] [ERROR] No se pudo conectar a PostgreSQL"

log_pattern = /
  \[
    (?<date>\d{4}-\d{2}-\d{2})
    \s
    (?<time>\d{2}:\d{2}:\d{2})
  \]
  \s
  \[
    (?<level>[A-Z]+)
  \]
  \s
  (?<message>.+)
/x

log_match = log_line.match(log_pattern)

if log_match
  log_data = {
    date: log_match[:date],
    time: log_match[:time],
    level: log_match[:level],
    message: log_match[:message]
  }

  p log_data
end

puts "-" * 40

# Ejemplo práctico: extraer menciones y etiquetas.

post = <<~TEXT
  Estoy aprendiendo #Ruby con @Edwin.
  También quiero estudiar #Rails y #Backend.
TEXT

hashtags = post.scan(/#[\p{L}\d_]+/)
mentions = post.scan(/@[\p{L}\d_]+/)

p hashtags
p mentions