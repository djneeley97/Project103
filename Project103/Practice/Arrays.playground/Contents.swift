import UIKit

var fruits: [String] = ["Banana", "Apple", "Orange"]


print("The first value is: ", fruits[0])
print("The second value is \(fruits[1])")

// Travel an Array
for fruit in fruits {
    print(fruit)
}

// enumerated
for (index, fruit) in fruits.enumerated() {
    print("\n The \(index) fruit is: \(fruit)")
}

// Add a value to an Array?
fruits.append("Mango")
print(fruits)

// Adding multiple items
fruits.append(contentsOf: ["Grapes", "Piña", "Cherry"])
print(fruits)

// Removing items
print("Deleted value: ", fruits.remove(at: 0))
print(fruits)

// Removing all the items
// fruits.removeAll()
// print(fruits)

// Searching an item
print(fruits.contains("Mango")) // Case sensitive

// Sorting
print(fruits)
print(fruits.sorted(by: >))

print(fruits.reversed())
