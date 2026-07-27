# frozen_string_literal: true

# 03_encapsulation.rb
# Tema: Encapsulación
# Nivel: Intermedio
#
# La encapsulación limita el acceso directo al estado interno de un objeto.
#
# Ruby utiliza:
#
# public    -> accesible desde cualquier lugar
# protected -> accesible entre instancias relacionadas
# private   -> accesible únicamente dentro del objeto

class BankAccount
  attr_reader :owner

  def initialize(owner, initial_balance = 0)
    @owner = owner
    @balance = initial_balance
  end

  # Los métodos son públicos por defecto.

  def deposit(amount)
    validate_positive_amount!(amount)

    @balance += amount
  end

  def withdraw(amount)
    validate_positive_amount!(amount)
    validate_available_balance!(amount)

    @balance -= amount
  end

  def balance
    format("$%.2f", @balance)
  end

  private

  def validate_positive_amount!(amount)
    return if amount.positive?

    raise ArgumentError, "La cantidad debe ser mayor que cero."
  end

  def validate_available_balance!(amount)
    return if amount <= @balance

    raise StandardError, "Saldo insuficiente."
  end
end

account = BankAccount.new("Edwin", 1_000)

account.deposit(500)
account.withdraw(200)

puts account.owner
puts account.balance

# Los siguientes métodos no pueden llamarse desde fuera:
#
# account.validate_positive_amount!(100)
# account.validate_available_balance!(100)

puts "-" * 40

# Un método privado puede llamarse sin receptor explícito.

class User
  def initialize(name, password)
    @name = name
    @password = encrypt(password)
  end

  def authenticate(password)
    @password == encrypt(password)
  end

  private

  def encrypt(value)
    value.reverse
  end
end

user = User.new("Edwin", "ruby123")

puts user.authenticate("ruby123")
puts user.authenticate("incorrecta")

puts "-" * 40

# protected permite que instancias de la misma jerarquía
# accedan al método durante una interacción.

class Player
  attr_reader :name

  def initialize(name, score)
    @name = name
    @score = score
  end

  def higher_score_than?(other_player)
    score > other_player.score
  end

  protected

  attr_reader :score
end

first_player = Player.new("Edwin", 1_500)
second_player = Player.new("Ana", 1_200)

puts first_player.higher_score_than?(second_player)

# Desde el exterior score no está disponible:
#
# puts first_player.score

puts "-" * 40

# Un objeto debería cambiar su estado mediante métodos públicos
# que representen acciones válidas.

class Order
  attr_reader :id, :status

  VALID_TRANSITIONS = {
    pending: [:paid, :cancelled],
    paid: [:shipped, :cancelled],
    shipped: [:delivered],
    delivered: [],
    cancelled: []
  }.freeze

  def initialize(id)
    @id = id
    @status = :pending
  end

  def pay
    change_status(:paid)
  end

  def ship
    change_status(:shipped)
  end

  def deliver
    change_status(:delivered)
  end

  def cancel
    change_status(:cancelled)
  end

  private

  def change_status(new_status)
    available_transitions = VALID_TRANSITIONS.fetch(@status)

    unless available_transitions.include?(new_status)
      raise StandardError,
            "No se puede cambiar de #{@status} a #{new_status}."
    end

    @status = new_status
  end
end

order = Order.new(1001)

puts order.status

order.pay
puts order.status

order.ship
puts order.status

order.deliver
puts order.status

begin
  order.cancel
rescue StandardError => error
  puts "Error: #{error.message}"
end

puts "-" * 40

# Ejemplo práctico: carrito de compras encapsulado.

class ShoppingCart
  def initialize
    @items = []
  end

  def add_product(name:, price:, quantity: 1)
    validate_product!(name, price, quantity)

    existing_item = find_product(name)

    if existing_item
      existing_item[:quantity] += quantity
    else
      @items << {
        name: name,
        price: price.to_f,
        quantity: quantity
      }
    end
  end

  def remove_product(name)
    @items.reject! do |item|
      item[:name] == name
    end
  end

  def total
    @items.sum do |item|
      item[:price] * item[:quantity]
    end
  end

  def empty?
    @items.empty?
  end

  def show
    if empty?
      puts "El carrito está vacío."
      return
    end

    @items.each do |item|
      subtotal = item[:price] * item[:quantity]

      puts "#{item[:name]} x#{item[:quantity]}"
      puts format("  Subtotal: $%.2f", subtotal)
    end

    puts format("Total: $%.2f", total)
  end

  private

  def find_product(name)
    @items.find do |item|
      item[:name] == name
    end
  end

  def validate_product!(name, price, quantity)
    raise ArgumentError, "El nombre es obligatorio." if name.to_s.empty?
    raise ArgumentError, "El precio debe ser positivo." unless price.positive?
    raise ArgumentError, "La cantidad debe ser positiva." unless quantity.positive?
  end
end

cart = ShoppingCart.new

cart.add_product(
  name: "Teclado",
  price: 1_200,
  quantity: 1
)

cart.add_product(
  name: "Mouse",
  price: 500,
  quantity: 2
)

cart.add_product(
  name: "Teclado",
  price: 1_200,
  quantity: 1
)

cart.show