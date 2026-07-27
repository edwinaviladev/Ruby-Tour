# frozen_string_literal: true

# 02_hashes.rb
# Tema: Hashes
# Nivel: Básico
#
# Un hash almacena información mediante pares de clave y valor.

usuario = {
  nombre: "Edwin",
  edad: 26,
  activo: true
}

p usuario

puts "-" * 40

# Acceder a valores.
puts usuario[:nombre]
puts usuario[:edad]
puts usuario[:activo]

puts "-" * 40

# También pueden utilizarse strings como claves.
configuracion = {
  "tema" => "oscuro",
  "idioma" => "es",
  "notificaciones" => true
}

puts configuracion["tema"]
puts configuracion["idioma"]

# :tema y "tema" son claves diferentes.
ejemplo = {
  tema: "claro",
  "tema" => "oscuro"
}

puts ejemplo[:tema]
puts ejemplo["tema"]

puts "-" * 40

# Agregar y modificar valores.
producto = {
  nombre: "Teclado",
  precio: 1_200.0
}

producto[:stock] = 5
producto[:precio] = 1_099.99

p producto

puts "-" * 40

# Eliminar elementos.
stock_eliminado = producto.delete(:stock)

puts "Stock eliminado: #{stock_eliminado}"
p producto

puts "-" * 40

# Consultar información.
usuario = {
  nombre: "Edwin",
  edad: 26,
  activo: true
}

puts "Cantidad de propiedades: #{usuario.size}"
puts "¿Está vacío?: #{usuario.empty?}"
puts "¿Tiene la clave nombre?: #{usuario.key?(:nombre)}"
puts "¿Tiene el valor Edwin?: #{usuario.value?("Edwin")}"

puts "-" * 40

# Obtener claves y valores.
p usuario.keys
p usuario.values

puts "-" * 40

# fetch permite obtener una clave con mayor control.
puts usuario.fetch(:nombre)

# Valor predeterminado cuando la clave no existe.
puts usuario.fetch(:rol, :invitado)

# La siguiente línea produciría KeyError:
# puts usuario.fetch(:correo)

puts "-" * 40

# Valores predeterminados para un hash.
contador = Hash.new(0)

contador[:ruby] += 1
contador[:ruby] += 1
contador[:python] += 1

p contador

puts "-" * 40

# Recorrer un hash.
usuario.each do |clave, valor|
  puts "#{clave}: #{valor}"
end

puts "-" * 40

# Recorrer solamente las claves.
usuario.each_key do |clave|
  puts "Clave: #{clave}"
end

# Recorrer solamente los valores.
usuario.each_value do |valor|
  puts "Valor: #{valor}"
end

puts "-" * 40

# Combinar hashes.
datos_personales = {
  nombre: "Edwin",
  edad: 26
}

datos_profesionales = {
  puesto: "Desarrollador",
  lenguaje: "Ruby"
}

perfil = datos_personales.merge(datos_profesionales)

p perfil

# Si existen claves repetidas, prevalece el hash recibido.
configuracion_base = {
  tema: "claro",
  idioma: "es"
}

configuracion_usuario = {
  tema: "oscuro"
}

configuracion_final = configuracion_base.merge(configuracion_usuario)

p configuracion_final

puts "-" * 40

# Hashes anidados.
usuario = {
  id: 1,
  nombre: "Edwin",
  direccion: {
    pais: "México",
    estado: "Veracruz"
  },
  tecnologias: {
    backend: ["Ruby", "Python"],
    frontend: ["JavaScript", "React"]
  }
}

puts usuario[:direccion][:pais]
puts usuario[:tecnologias][:backend].first

puts "-" * 40

# dig permite acceder de forma segura a valores anidados.
puts usuario.dig(:direccion, :estado)
puts usuario.dig(:direccion, :ciudad).inspect
puts usuario.dig(:tecnologias, :backend, 1)

puts "-" * 40

# transform_keys y transform_values.
precios = {
  teclado: 1_200,
  mouse: 500,
  monitor: 4_500
}

precios_como_texto = precios.transform_keys(&:to_s)

p precios_como_texto

precios_con_iva = precios.transform_values do |precio|
  precio * 1.16
end

p precios_con_iva

puts "-" * 40

# select filtra pares de clave y valor.
productos_economicos = precios.select do |_producto, precio|
  precio < 1_000
end

p productos_economicos

puts "-" * 40

# reject elimina los elementos que cumplen la condición.
productos_sin_monitor = precios.reject do |producto, _precio|
  producto == :monitor
end

p productos_sin_monitor

puts "-" * 40

# Invertir claves y valores.
codigos = {
  success: 200,
  not_found: 404,
  server_error: 500
}

p codigos.invert

puts "-" * 40

# Convertir un hash en array.
p usuario.to_a

puts "-" * 40

# Keyword arguments y hashes.
def mostrar_usuario(nombre:, edad:, activo: true)
  puts "Nombre: #{nombre}"
  puts "Edad: #{edad}"
  puts "Activo: #{activo}"
end

datos = {
  nombre: "Edwin",
  edad: 26,
  activo: true
}

mostrar_usuario(**datos)

puts "-" * 40

# Ejemplo práctico: inventario.
inventario = {
  teclado: {
    nombre: "Teclado mecánico",
    precio: 1_200.0,
    stock: 4
  },
  mouse: {
    nombre: "Mouse inalámbrico",
    precio: 500.0,
    stock: 0
  },
  monitor: {
    nombre: "Monitor 24 pulgadas",
    precio: 4_500.0,
    stock: 2
  }
}

puts "INVENTARIO"
puts "-" * 40

inventario.each do |codigo, producto_actual|
  estado = producto_actual[:stock].positive? ? "Disponible" : "Agotado"

  puts "Código: #{codigo}"
  puts "Producto: #{producto_actual[:nombre]}"
  puts format("Precio: $%.2f", producto_actual[:precio])
  puts "Stock: #{producto_actual[:stock]}"
  puts "Estado: #{estado}"
  puts
end

valor_total = inventario.sum do |_codigo, producto_actual|
  producto_actual[:precio] * producto_actual[:stock]
end

puts format("Valor total del inventario: $%.2f", valor_total)