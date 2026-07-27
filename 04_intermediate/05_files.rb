# frozen_string_literal: true

# 05_files.rb
# Tema: Archivos
# Nivel: Intermedio
#
# Ruby incluye la clase File para leer, escribir
# y administrar archivos.

file_path = "example.txt"

# Escribir un archivo.
#
# El modo "w":
# - crea el archivo si no existe
# - reemplaza el contenido si ya existe

File.open(file_path, "w") do |file|
  file.puts "Primera línea"
  file.puts "Segunda línea"
  file.write "Tercera línea sin salto automático\n"
end

puts "Archivo creado."

puts "-" * 40

# Leer todo el contenido.

content = File.read(file_path)

puts content

puts "-" * 40

# Leer línea por línea.

File.foreach(file_path) do |line|
  puts "Línea: #{line.chomp}"
end

puts "-" * 40

# readlines devuelve un array.

lines = File.readlines(file_path, chomp: true)

p lines

puts "-" * 40

# Agregar contenido con el modo "a".

File.open(file_path, "a") do |file|
  file.puts "Cuarta línea agregada"
end

puts File.read(file_path)

puts "-" * 40

# Comprobar si un archivo existe.

puts "¿Existe?: #{File.exist?(file_path)}"
puts "¿Es archivo?: #{File.file?(file_path)}"
puts "Tamaño: #{File.size(file_path)} bytes"

puts "-" * 40

# Información del archivo.

puts "Nombre: #{File.basename(file_path)}"
puts "Extensión: #{File.extname(file_path)}"
puts "Directorio: #{File.dirname(file_path)}"
puts "Ruta absoluta: #{File.expand_path(file_path)}"

puts "-" * 40

# File.join construye rutas de forma portable.

folder = "data"
filename = "users.txt"

combined_path = File.join(folder, filename)

puts combined_path

puts "-" * 40

# Crear directorios.

require "fileutils"

FileUtils.mkdir_p(folder)

puts "¿Existe el directorio?: #{Dir.exist?(folder)}"

puts "-" * 40

# Escribir dentro del directorio.

users_path = File.join(folder, "users.txt")

File.write(
  users_path,
  "Edwin\nAna\nLuis\n"
)

puts File.read(users_path)

puts "-" * 40

# Listar archivos de un directorio.

Dir.foreach(folder) do |entry|
  next if [".", ".."].include?(entry)

  puts "Entrada: #{entry}"
end

puts "-" * 40

# Dir.glob permite buscar archivos por patrón.

File.write(File.join(folder, "products.txt"), "Teclado\nMouse\n")
File.write(File.join(folder, "README.md"), "# Datos\n")

text_files = Dir.glob(
  File.join(folder, "*.txt")
)

p text_files

puts "-" * 40

# Renombrar un archivo.

old_path = File.join(folder, "products.txt")
new_path = File.join(folder, "inventory.txt")

File.rename(old_path, new_path)

puts "¿Existe el archivo nuevo?: #{File.exist?(new_path)}"

puts "-" * 40

# Copiar y mover archivos con FileUtils.

copy_path = File.join(folder, "inventory_copy.txt")

FileUtils.cp(new_path, copy_path)

puts "Copia creada: #{File.exist?(copy_path)}"

moved_path = File.join(folder, "inventory_backup.txt")

FileUtils.mv(copy_path, moved_path)

puts "Archivo movido: #{File.exist?(moved_path)}"

puts "-" * 40

# Leer archivos de manera segura.

def read_file(path)
  File.read(path)
rescue Errno::ENOENT
  "El archivo no existe: #{path}"
rescue Errno::EACCES
  "No hay permisos para leer: #{path}"
end

puts read_file(users_path)
puts read_file("missing.txt")

puts "-" * 40

# Ejemplo práctico: guardar un registro de actividad.

log_path = File.join(folder, "application.log")

def write_log(path, level, message)
  timestamp = Time.now.strftime("%Y-%m-%d %H:%M:%S")

  File.open(path, "a") do |file|
    file.puts "[#{timestamp}] [#{level.upcase}] #{message}"
  end
end

write_log(log_path, "info", "La aplicación inició.")
write_log(log_path, "warning", "Queda poco espacio.")
write_log(log_path, "error", "No se pudo conectar.")

puts File.read(log_path)

puts "-" * 40

# Ejemplo práctico: pequeño repositorio de tareas.

class TaskRepository
  def initialize(file_path)
    @file_path = file_path

    create_file_unless_exists
  end

  def add(task)
    File.open(@file_path, "a") do |file|
      file.puts task
    end
  end

  def all
    File.readlines(
      @file_path,
      chomp: true
    )
  end

  def clear
    File.write(@file_path, "")
  end

  private

  def create_file_unless_exists
    File.write(@file_path, "") unless File.exist?(@file_path)
  end
end

tasks_path = File.join(folder, "tasks.txt")

repository = TaskRepository.new(tasks_path)

repository.clear
repository.add("Aprender Ruby")
repository.add("Practicar clases")
repository.add("Crear un proyecto")

repository.all.each_with_index do |task, index|
  puts "#{index + 1}. #{task}"
end

puts "-" * 40

# Limpiar los archivos creados por el ejemplo.

File.delete(file_path) if File.exist?(file_path)
FileUtils.rm_rf(folder) if Dir.exist?(folder)

puts "Archivos temporales eliminados."