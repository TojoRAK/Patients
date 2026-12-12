package config;


import com.rabbitmq.client.Connection;
import com.rabbitmq.client.ConnectionFactory;

import java.io.IOException;
import java.nio.charset.StandardCharsets;

// import com.rabbitmq.client.AMQP.Channel;
import com.rabbitmq.client.*;
public class RabbitMQ {

    public static Connection connect() throws Exception {
        ConnectionFactory factory = new ConnectionFactory();

        factory.setHost("localhost");
        factory.setPort(5672);
        factory.setUsername("guest");
        factory.setPassword("guest");

        return factory.newConnection();
    }

    public static void envoyerMessage(String message) throws IOException, Exception{
        Channel channel = connect().createChannel();
        channel.queueDeclarePassive("patients");
        channel.basicPublish("", "patients", null, message.getBytes(StandardCharsets.UTF_8));
    }

}



