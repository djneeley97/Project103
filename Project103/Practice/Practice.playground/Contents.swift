import UIKit

var names: [String] = ["Richard", "Ramses", "Nar", "Emiliano", "Ramses"]

var ages: Set<Int> = [22, 30, 23]






var persons: [String: Int] = ["Richard": 22, "Ramses": 30, "Nar": 23];

persons.updateValue(42, forKey: "Ramses");

print(persons);

func calculateAverage(grades: [Double]) -> Double {
    var total: Double = 0;

    for grade in grades {
        total += grade;
    }

    return total / Double(grades.count);
}

let studentNames: [String] = ["Richard", "Nar", "Ramses", "Emiliano", "Daniel", "Rowan"];

let studentGrades: [String: [Double]] = [
    "Richard": [80.0, 90.0, 85.0],
    "Nar": [80.0, 90.0, 85.0],
    "Ramses": [80.0, 90.0, 85.0],
    "Emiliano": [80.0, 90.0, 85.0],
    "Daniel": [80.0, 90.0, 85.0]
];

print("Students Record Summary: \n");

for studentName in studentNames {
    print("Student: \(studentName) \n");
    print("Grades: \(studentGrades[studentName]!) \n");

    let avgNumber = calculateAverage(grades: studentGrades[studentName]!);
    let avgFormattedString = String(format: "Avg: %.3f", avgNumber);

    print(avgFormattedString);
}
