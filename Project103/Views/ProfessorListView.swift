//
//  ProfessorListView.swift
//  Project103
//
//  Created by daniel neeley on 10/4/25.
//

import SwiftUI

struct ProfessorListView: View {
    @State private var professors: [Professor] = [
        Professor(name: "Daniel", last: "Neeley", phone: "111-222-333"),
        Professor(name: "Richard", last: "Dillard", phone:" 222-333-1111"),
        Professor(name: "Fernanda", last: "Murrillo", phone: "333-222-1111"),
    ]
    //define state variable for input
    @State private var newProfessorName: String = ""
    @State private var newProfessorLast: String = ""
    @State private var newProfessorPhone: String = ""
    
    var body: some View {
        
        List(professors, id: \.name) { professor in
            Text(" \(professor.name) \(professor.last) - \(professor.phone)")
        }
        
        HStack {
            TextField("Name", text: $newProfessorName)
                .padding()
                .background(Color(.systemBackground))
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.gray, lineWidth: 1)
                        .opacity(0.2)
                )
            TextField("Last", text: $newProfessorLast)
                .padding()
                .background(Color(.systemBackground))
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.gray, lineWidth: 1)
                        .opacity(0.2)
                )
            TextField("Phone", text: $newProfessorPhone)
                .padding()
                .background(Color(.systemBackground))
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.gray, lineWidth: 1)
                        .opacity(0.2)
                )
            
            Button("Add") {
                    
                    let professor = Professor(name: newProfessorName, last: newProfessorLast, phone: newProfessorPhone)
                    
                    professors.append(professor)
                    
                    newProfessorName = ""
                    newProfessorLast = ""
                    newProfessorPhone = ""
                    
                }
            }
        .padding()
        }
    }

#Preview {
    ProfessorListView()
}
