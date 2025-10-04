//
//  Student.swift
//  Project103
//
//  Created by daniel neeley on 10/1/25.
//

class Student{
    //attributes
    let name: String
    var grade: Float
    
    init(name: String, grade: Double){
        self.name = name
        self.grade = Float(grade)
    }
}
