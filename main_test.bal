import ballerina/http;
import ballerina/io;
import ballerina/mime;
import ballerina/test;

final http:Client clientEp = check new ("http://localhost:9090");

@test:Config {}
function testFileUpload() returns error? {
    // Create a test file content
    string testContent = "This is a test file content for upload testing.";
    byte[] fileContent = testContent.toBytes();
    
    // Create the file locally first for testing
    string testFileName = "test_upload.txt";
    check io:fileWriteBytes(string `./test_files/${testFileName}`, fileContent);
    
    // Create multipart request
    mime:Entity filePart = new;
    filePart.setContentDisposition(mime:getContentDispositionObject(string `form-data; name="file"; filename="${testFileName}"`));
    filePart.setByteArray(fileContent);
    
    mime:Entity[] bodyParts = [filePart];
    http:Request request = new;
    request.setBodyParts(bodyParts);
    
    // Send the upload request
    json response = check clientEp->/files/upload.post(request);
    
    // Verify the response
    test:assertEquals(response.message, "File uploaded successfully");
}

@test:Config {}
function testMultipleFileUpload() returns error? {
    // Create multiple test files
    string testContent1 = "First test file content.";
    string testContent2 = "Second test file content.";
    
    byte[] fileContent1 = testContent1.toBytes();
    byte[] fileContent2 = testContent2.toBytes();
    
    // Create first file part
    mime:Entity filePart1 = new;
    filePart1.setContentDisposition(mime:getContentDispositionObject("form-data; name=\"file1\"; filename=\"test1.txt\""));
    filePart1.setByteArray(fileContent1);
    
    // Create second file part
    mime:Entity filePart2 = new;
    filePart2.setContentDisposition(mime:getContentDispositionObject("form-data; name=\"file2\"; filename=\"test2.txt\""));
    filePart2.setByteArray(fileContent2);
    
    mime:Entity[] bodyParts = [filePart1, filePart2];
    http:Request request = new;
    request.setBodyParts(bodyParts);
    
    // Send the upload request
    json response = check clientEp->/files/upload.post(request);
    
    // Verify the response
    test:assertEquals(response.message, "File uploaded successfully");
}
