import UIKit

class Pet:CustomStringConvertible{
    //attributes
    var name: String
    var age: Int
    var owner: String
    
    //Methods
    init (name: String, age: Int, owner: String){
        self.name = name
        self.age = age
        self.owner = owner
    }
    
    var description: String {
        return "Name: \(name), Age: \(age), Owner: \(owner)"
    }
}

let pet1 = Pet(name: "Ghost", age: 1, owner: "Daniel")

print("Pet Name is: \(pet1.name), Age is \(pet1.age)")

print(pet1)
