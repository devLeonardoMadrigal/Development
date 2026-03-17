import UIKit

/*
 Here is the assignment for Day 1.
 Assignment 1 In Swift playgorund have multiple examples to show usage of below:
 1.Constants - Done
 2.Variables - Done
 3.Type inferincing - Done
 4.Explicit Inference - Done
 5.What all data types we have in swift print those - Done
 6.Class example of your choice and show inheritance and object creation and function calling - Done
 7.Differnt collections- Array, set, dictionary usages - Done
 8.Differnt Loops (for loop , while loop, repeat while) usage for Array, set, dictionary - Done
 9.Struct Usage and example for it - Done
 10.Create a dictionary mapping product IDs (String) to stock counts (Int). Update stock for a product. Done
 Optionals and optionals unwrapping - Done
 Tomorrow in classroom you need to explain your written code, so dont rush in finishing the assignment, take your time and do it throughly.
 Once Completed this and push to code to githib and share link of it in this group itself.
 */

class Person{
    
    private var name: String //2.Variables && 4.Explicit Inference
    private var age = 0 //2.Variables && 3.Type inferincing
    
    init(name: String) {
        self.name = name
    }
    
    init(name: String, age: Int) {
        self.name = name
        self.age = age
    }
    
    func getAge() -> String{
        if(age == 0){
            return "Newborn"
        }
        return "\(age)"
    }
    
    func increaseAgeBy(yearsPast: Int){
        self.age += yearsPast
    }
        
    func getName() -> String{
        return name
    }
}



print("-----------------------------")
let person1 = Person(name: "Leo", age: 28)
print("PERSON 1 data:")
print("Name: \(person1.getName())")
print("Age: \(person1.getAge())")
print("-----------------------------")

print("-----------------------------")
let person2 = Person(name: "David")
print("PERSON 2 data:")
print("Name: \(person2.getName())")
print("Age: \(person2.getAge())")
print("-----------------------------")




class Developer : Person { // 6.Class example of your choice and show inheritance and object creation and function calling
    private var preferredProgrammingLanguage: String?
    
    init(name: String, age: Int?, preferredProgrammingLanguage: String?) {
        self.preferredProgrammingLanguage = preferredProgrammingLanguage
        if(age != nil){
            super.init(name: name, age: age!) //Forced unwrapping
        } else{
            super.init(name: name)
        }
    }
    
    func getPreferredProgrammingLanguage() -> String?{
        return preferredProgrammingLanguage
    }
    
    func setPreferredProgrammingLanguage(newLanguage: String){
        self.preferredProgrammingLanguage = newLanguage
    }
    
    func getKnownDataTypesInSwift() { //5.What all data types we have in swift print those
        
        if(getAge() == "Newborn"){
            print("Just born! Doesn't know about data types!")
        } else{
            KotlinKnowledge.printDatatypes()
        }
    }
}




print("--------------------------------------------------------------------------------------------------------------------")
let developer1 = Developer(name: "Leo", age: 28, preferredProgrammingLanguage: "JS")// 6.object creation and function calling
print("---Developer 1 data:---")
print("Name: \(developer1.getName())")//6.object creation and function calling
print("Age: \(developer1.getAge())")
print("PreferredLanguage: \(developer1.getPreferredProgrammingLanguage() ?? "None")")
developer1.getKnownDataTypesInSwift()
print("--------------------------------------------------------------------------------------------------------------------")

print("--------------------------------------------------------------------------------------------------------------------")
let developer2 = Developer(name: "David",age:nil,preferredProgrammingLanguage:nil)
print("---Developer 2 data:---")
print("Name: \(developer2.getName())")
print("Age: \(developer2.getAge())")
print("PreferredLanguage: \(developer2.getPreferredProgrammingLanguage() ?? "None")") //"Nil-Coalescing"
developer2.getKnownDataTypesInSwift()
print("--------------------------------------------------------------------------------------------------------------------")

print("Years pass...")


// 8.Differnt Loops (for loop , while loop, repeat while) usage for Array, set, dictionary
while(Int(developer2.getAge()) != 20){
    developer2.increaseAgeBy(yearsPast: 1)
    print("\(developer2.getName())'s age: "+developer2.getAge())
}

print("\(developer2.getName()) now nows about iOS development!")
developer2.setPreferredProgrammingLanguage(newLanguage: "Swift")
print("--------------------------------------------------------------------------------------------------------------------")
print("---Developer 2 UPDATED data:---")
print("Name: \(developer2.getName())")
print("Age: \(developer2.getAge())")
print("PreferredLanguage: \(developer2.getPreferredProgrammingLanguage() ?? "None")")
developer2.getKnownDataTypesInSwift()
KotlinKnowledge.printStructUsage()
KotlinKnowledge.printLoopsUsage()
KotlinKnowledge.printOptinalsUsage()
print("--------------------------------------------------------------------------------------------------------------------")



struct KotlinKnowledge{
    static let name = "Kotlin"
    
    static let dataTypes: Dictionary = [
        "Primitives":[
            "Int",
            "Double",
            "Float",
            "Bool",
            "Character"
        ],
        "Collections": [
            "Array",
            "Dictionary",
            "Set"
        ],
        "Custom Structs":[
            "struct"
        ],
        "Enums":Set([
            "enum",
            "enum",
            "enum",
            "enum"
        ])
    ]
    
    static let loops: Dictionary = [
        "for-in": "Iterate over a sequence",
        "while":"Iterate while a condition is true",
        "repeat-while":"Iterate at least one and continue if the condition is true"
    ]
    
    
    
    static func printDatatypes(){
        print("----DATA TYPES----")
        for group in dataTypes {
            print(group.key)
            
            for dataType in group.value{
                print("     \(dataType)")
            }
        }
    }
    
    static func printLoopsUsage(){
        print("----LOOPS USAGE----")
        for currentLoop in loops {
            print("\(currentLoop.key) : \(currentLoop.value)")
        }
    }
    
    static func printStructUsage(){
        print("----STRUCT USAGE----")
        print("Structs are used to group related properties and functionality together. \nExample usage could be a struct that contains static properties / methods!")
    }
    
    static func printOptinalsUsage(){
        print("----OPTIONALS USAGE----")
        print("Optionals are used to handle nil values")
        
        var optionalResult: String?
        
        print("Nil Coalescing (??)")
        print("Prints a fallback value if variable does not contain a result")
        print(optionalResult ?? "No value was retrieved")

        print("if let (Optional Binding): Allows to execute a block of code if the optional variable contains a value")
        optionalResult = "Optional Result"
        
        if let actualResult = optionalResult {
            print("\(actualResult) (retrieved through an actual if let statement)")
        }
        
        print("guard let: Used inside functions to ensure a value exists or exit the function")
        guard let actualFunctionReturn = optionalResult else{
            return
        }
        print("(guard let didn't execute because optionalResult has a value)")

    }
}

// 10.Create a dictionary mapping product IDs (String) to stock counts (Int). Update stock for a product.


var products: Dictionary = [
    "1": 1,
    "2": 2,
    "3": 3,
    "4": 4
]

print(products)
products["1"] = 11
print(products)
