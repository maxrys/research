
import Foundation

class Parent {

    let x: Int
    let y: Int

    init(x: Int, y: Int) {
        self.x = x
        self.y = y
    }

    init(y: Int) {
        self.x = 0
        self.y = y
    }

    convenience init(x: Int) {
        self.init(x: x, y: 0)
    }

}

class Child: Parent {

    let z: Int

    override init(x: Int, y: Int) {
        self.z = 0
        super.init(x: x, y: y)
    }

    init(x: Int, y: Int, z: Int) {
        self.z = z
        super.init(x: x, y: y)
    }

    convenience init(z: Int) {
        self.init(x: 0, y: 0, z: z)
    }

}

let parent = Parent(x: 1, y: 2)
let child1 = Child(x: 1, y: 2, z: 3)
let child2 = Child(x: 1, y: 2)
let child3 = Child(z: 3)
