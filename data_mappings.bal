
function transform(Person person, Courses courses) returns Student => {
    id: person.id,
    age: person.age.toString(),
    visaType: person.country,
    courses: courses,
    fullName: person.firstName + " " + person.lastName,
    totalCredits: mapArrayToInt1(courses)

};
