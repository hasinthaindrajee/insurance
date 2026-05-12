
function mapArrayToInt1(Course[] courses) returns int {
    int totalCredits = 0;
    foreach Course course in courses {
        totalCredits = totalCredits + course.credits;

    }
    return totalCredits;
}
