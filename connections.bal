import ballerinax/rabbitmq;

final rabbitmq:Client rabbitmqClient = check new ("127.0.0.1", 5672);
