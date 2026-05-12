import ballerina/http;
import ballerina/io;
import ballerina/log;
import ballerina/mime;
import ballerinax/rabbitmq;

listener http:Listener httpDefaultListener = http:getDefaultListener();

listener http:Listener httpDefaultListenerResult = http:getDefaultListener();

service /student on httpDefaultListenerResult {
    resource function get id/[string id]() returns error|json {
        do {
            Person var1 = {
                id: "1234",
                firstName: "hasintha",
                lastName: "indrajee",
                age: 40,
                country: "United States"
            };
            Courses courses = [];
            Course course1 = {
                id: "course1",
                name: "course1",
                credits: 3
            };
            courses.push(course1);
            Student student = transform(var1, courses);
            return student;

        } on fail error err {
            // handle error
            return error("unhandled error", err);
        }
    }

}

listener http:Listener httpDefaultListenerOut = http:getDefaultListener();

service /insurance on httpDefaultListenerOut {
    resource function post newinsurance(@http:Payload Insurance payload) returns error|json {
        do {

            check rabbitmqClient->publishMessage({
                content: payload.toJson(),
                routingKey: "1234"
            });

        } on fail error err {
            // handle error
            return error("unhandled error", err);
        }
    }

}

listener rabbitmq:Listener rabbitmqListener = new ("localhost", 5672);

@rabbitmq:ServiceConfig {
    queueName: "1234",
    config: {
        durable: true,
        exclusive: false,
        autoDelete: false
    }
}

service "1234" on rabbitmqListener {
    remote function onMessage(RabbitMQAnydataMessage message, rabbitmq:Caller caller) returns error? {
        do {
            log:printInfo(string `${message.content.policyId} + "message recived and wow"`);
        } on fail error err {
            // handle error
            return error("unhandled error", err);
        }
    }

}

listener http:Listener httpDefaultListenerValue = http:getDefaultListener();

listener http:Listener b = http:getDefaultListener();

listener http:Listener fileUploadListener = http:getDefaultListener();

service /files on fileUploadListener {
    resource function post upload(http:Request request) returns json|error {
        do {
            // Get the multipart body parts from the request
            mime:Entity[] bodyParts = check request.getBodyParts();
            
            foreach mime:Entity part in bodyParts {
                // Get the content disposition to extract file name
                mime:ContentDisposition contentDisposition = part.getContentDisposition();
                string fileName = contentDisposition.fileName;
                
                // Get the file content as byte array
                byte[] fileContent = check part.getByteArray();
                
                // Define the storage path (storing in current directory)
                string filePath = string `./uploads/${fileName}`;
                
                // Write the file to the filesystem
                check io:fileWriteBytes(filePath, fileContent);
                
                log:printInfo(string `File uploaded successfully: ${fileName}`);
            }
            
            return {"message": "File uploaded successfully"};
            
        } on fail error err {
            log:printError("File upload failed", 'error = err);
            return error("File upload failed", err);
        }
    }
}

