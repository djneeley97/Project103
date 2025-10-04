import SwiftUI

struct StudentsListView: View {
    @State private var students: [Student] = [
        Student(name: "Daniel", grade: 78.66),
        Student(name: "Sam", grade: 99.99),
        Student(name: "Fernanda", grade: 100.00),
    ]
    
    //define state variable for input
    @State private var newStudentName: String = ""
    @State private var newStudentGrade: String = ""
    
    var body: some View {
        
        List(students, id: \.name) { student in
            Text(" \(student.name) - \(student.grade, specifier: "%.2f")")
        }
        
        HStack {
            TextField("Name", text: $newStudentName)
                .padding()
                .background(Color(.systemBackground))
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                    .stroke(Color.gray, lineWidth: 1)
                    .opacity(0.2)
                )
            TextField("Grade", text: $newStudentGrade)
                .padding()
                .background(Color(.systemBackground))
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                    .stroke(Color.gray, lineWidth: 1)
                    .opacity(0.2)
                )
            
            Button("Add") {
                if let grade = Float(newStudentGrade) {
                    
                    let student = Student(name: newStudentName, grade: Double(grade))
                    
                    students.append(student)
                    
                    newStudentName = ""
                    newStudentGrade = ""
                    
                }
            }
            .padding()
        }
        .padding()
    }
}

#Preview {
    StudentsListView()
}
