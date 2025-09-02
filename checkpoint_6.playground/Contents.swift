import UIKit

struct car {
    let model: String
    let seatCount: Int
    private(set) var currentGear = 1

    
    enum GearDirection {
        case up, down, neutral
    }
    public mutating func changeGear (_ direction: GearDirection) {
        switch direction {
        case .down : currentGear -= 1
            if currentGear < 1 {currentGear = 1}
        case .up : currentGear += 1
            if currentGear > 10 {currentGear = 10}
        case .neutral:
            currentGear = 1
        }
        print("The \(model) is in gear: \(currentGear)")
    }
}

var prefect = car(model: "Ford Prefect", seatCount: 6, currentGear: 5)
prefect.changeGear(.up)
prefect.changeGear(.neutral)
prefect.changeGear(.down)
