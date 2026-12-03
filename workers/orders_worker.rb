$stdout.sync = true
$stderr.sync = true

require_relative '../config/mongodb'
require_relative '../config/rabbitmq'
require_relative '../app/consumers/order_created_consumer'

puts '[Worker] Starting orders worker'

consumer = OrderCreatedConsumer.new(
  RabbitMQ.connection
)

consumer.listen
