import Foundation
import aoc23_Sources


func inputData() -> [String] {
    stringsFromFile().filter { !$0.isEmpty }
}

public func part1() -> Int {
    var result = 0
    for line in inputData() {
        let digits = line.filter { $0.isNumber }
        guard let number = Int(String(digits.prefix(1)) + String(digits.suffix(1))) else { continue }
        result += number
    }
    return result
}

