import Foundation
import aoc25_Sources

func inputData() -> [(Int, Int)] {
    var result = [(Int, Int)]()
    for line in stringFromFile().components(separatedBy: ",") {
        let numbers = line.components(separatedBy: "-").compactMap(Int.init)
        guard let first = numbers.first, let last = numbers.last else { continue }
        result.append((first, last))
    }
    return result
}

public func part1() -> Int {
    var result = 0
    for (first, last) in inputData() {
        for number in first...last {
            let string = String(number)
            guard string.count % 2 == 0 else { continue }
            let half = string.count / 2
            if string.prefix(half) == string.suffix(half) {
                result += number
            }
        }
    }
    return result
}

public func part2() -> Int {
    return 2
}
