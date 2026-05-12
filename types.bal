import ballerinax/rabbitmq;

type Person record {|
    string id;
    string firstName;
    string lastName;
    int age;
    string country;
|};

type Course record {|
    string id;
    string name;
    int credits;
|};

type Courses Course[];

type Student record {|
    string id;
    string fullName;
    string age;
    Courses courses;
    int totalCredits;
    string visaType;
|};

type Insurance record {|
    string policyId;
    string customerName;
    string policyType;
    int coverageAmount;
    string effectiveDate;
|};

type insruanceOjb record {|
|};

type RabbitMQAnydataMessage record {|
    *rabbitmq:AnydataMessage;
    Insurance content;
|};
