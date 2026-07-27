# frozen_string_literal: true

# 07_dates.rb
# Tema: Fechas y tiempo
# Nivel: Intermedio
#
# Ruby proporciona:
#
# Time     -> fecha y hora
# Date     -> fechas sin hora
# DateTime -> fecha y hora, aunque normalmente se prefiere Time

require "date"
require "time"

# Fecha y hora actual.

current_time = Time.now

puts current_time
puts current_time.class

puts "-" * 40

# Componentes de Time.

puts "Año: #{current_time.year}"
puts "Mes: #{current_time.month}"
puts "Día: #{current_time.day}"
puts "Hora: #{current_time.hour}"
puts "Minuto: #{current_time.min}"
puts "Segundo: #{current_time.sec}"
puts "Día de la semana: #{current_time.wday}"
puts "Día del año: #{current_time.yday}"

puts "-" * 40

# Crear un Time específico.

birthday = Time.new(
  2000,
  5,
  15,
  10,
  30,
  0,
  "-06:00"
)

puts birthday

puts "-" * 40

# Date representa una fecha sin hora.

today = Date.today

puts today
puts today.class

specific_date = Date.new(2026, 12, 25)

puts specific_date

puts "-" * 40

# Componentes de Date.

puts "Año: #{today.year}"
puts "Mes: #{today.month}"
puts "Día: #{today.day}"
puts "Lunes: #{today.monday?}"
puts "Fin de semana: #{today.saturday? || today.sunday?}"

puts "-" * 40

# Sumar y restar días.

tomorrow = today + 1
yesterday = today - 1
next_week = today + 7

puts "Hoy: #{today}"
puts "Mañana: #{tomorrow}"
puts "Ayer: #{yesterday}"
puts "Próxima semana: #{next_week}"

puts "-" * 40

# Sumar segundos a Time.

one_hour_later = current_time + 3_600
one_day_ago = current_time - 86_400

puts "Dentro de una hora: #{one_hour_later}"
puts "Hace un día: #{one_day_ago}"

puts "-" * 40

# Comparar fechas.

deadline = Date.today + 10

puts "Fecha límite: #{deadline}"
puts "¿Ya venció?: #{deadline < Date.today}"
puts "¿Es hoy?: #{deadline == Date.today}"
puts "¿Está próxima?: #{deadline <= Date.today + 15}"

puts "-" * 40

# Diferencia entre fechas.

start_date = Date.new(2026, 7, 1)
end_date = Date.new(2026, 7, 26)

difference = end_date - start_date

puts "Diferencia: #{difference.to_i} días"

puts "-" * 40

# Formatear fechas con strftime.

puts current_time.strftime("%Y-%m-%d")
puts current_time.strftime("%d/%m/%Y")
puts current_time.strftime("%H:%M:%S")
puts current_time.strftime("%d/%m/%Y %H:%M")
puts current_time.strftime("%A, %d de %B de %Y")

puts "-" * 40

# Algunos códigos de formato:
#
# %Y -> año con cuatro dígitos
# %m -> mes
# %d -> día
# %H -> hora en formato 24 horas
# %M -> minutos
# %S -> segundos
# %A -> nombre del día
# %B -> nombre del mes

# Parsear textos como fechas.

parsed_date = Date.parse("2026-12-25")

puts parsed_date
puts parsed_date.class

parsed_time = Time.parse("2026-12-25 18:30:00")

puts parsed_time

puts "-" * 40

# strptime permite indicar un formato específico.

mexican_date = Date.strptime(
  "26/07/2026",
  "%d/%m/%Y"
)

puts mexican_date

puts "-" * 40

# Manejar fechas inválidas.

begin
  Date.parse("fecha desconocida")
rescue Date::Error => error
  puts "Fecha inválida: #{error.message}"
end

puts "-" * 40

# Rangos de fechas.

start_date = Date.today
end_date = start_date + 5

(start_date..end_date).each do |date|
  puts date.strftime("%d/%m/%Y")
end

puts "-" * 40

# Filtrar días laborales.

workdays = (Date.today..Date.today + 10).select do |date|
  !date.saturday? && !date.sunday?
end

workdays.each do |date|
  puts "Día laboral: #{date}"
end

puts "-" * 40

# Inicio y final de mes.

date = Date.new(2026, 7, 15)

first_day_of_month = Date.new(
  date.year,
  date.month,
  1
)

last_day_of_month = Date.new(
  date.year,
  date.month,
  -1
)

puts "Primer día: #{first_day_of_month}"
puts "Último día: #{last_day_of_month}"

puts "-" * 40

# Calcular edad aproximada correctamente por fecha.

def calculate_age(birth_date, reference_date = Date.today)
  age = reference_date.year - birth_date.year

  birthday_this_year = Date.new(
    reference_date.year,
    birth_date.month,
    birth_date.day
  )

  age -= 1 if reference_date < birthday_this_year

  age
end

birth_date = Date.new(2000, 10, 15)

puts "Edad: #{calculate_age(birth_date)}"

puts "-" * 40

# Ejemplo práctico: tarea con fecha límite.

class Task
  attr_reader :name, :due_date

  def initialize(name:, due_date:)
    @name = name
    @due_date = due_date
    @completed = false
  end

  def complete
    @completed = true
  end

  def completed?
    @completed
  end

  def overdue?(reference_date = Date.today)
    !completed? && @due_date < reference_date
  end

  def days_remaining(reference_date = Date.today)
    (@due_date - reference_date).to_i
  end

  def summary(reference_date = Date.today)
    status =
      if completed?
        :completed
      elsif overdue?(reference_date)
        :overdue
      else
        :pending
      end

    puts "Tarea: #{@name}"
    puts "Fecha límite: #{@due_date.strftime("%d/%m/%Y")}"
    puts "Estado: #{status}"

    return unless status == :pending

    puts "Días restantes: #{days_remaining(reference_date)}"
  end
end

reference_date = Date.new(2026, 7, 26)

task = Task.new(
  name: "Terminar ejemplos de Ruby",
  due_date: Date.new(2026, 7, 30)
)

task.summary(reference_date)

puts

overdue_task = Task.new(
  name: "Entregar reporte",
  due_date: Date.new(2026, 7, 20)
)

overdue_task.summary(reference_date)