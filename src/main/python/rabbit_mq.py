
import pika
import json

class RabbitMQ:

    def __init__(self, host="localhost", port=5672,
                 username="guest", password="guest"):

        credentials = pika.PlainCredentials(username, password)

        self.parameters = pika.ConnectionParameters(
            host=host,
            port=port,
            credentials=credentials
        )

        self.connection = None
        self.channel = None
        
    def connect(self, queue_name):
        self.connection = pika.BlockingConnection(self.parameters)
        self.channel = self.connection.channel()

        self.channel.queue_declare(
            queue=queue_name,
            durable=True
        )

    def consume(self, queue_name, callback):
        def handler(ch, method, properties, body):
            try:
                message = json.loads(body.decode("utf-8"))
                callback(message)
                ch.basic_ack(method.delivery_tag)
            except Exception:
                ch.basic_nack(
                    method.delivery_tag,
                    requeue=True
                )

        self.channel.basic_consume(
            queue=queue_name,
            on_message_callback=handler,
            auto_ack=False
        )

        self.channel.start_consuming()
