import Foundation
import aoc25_Sources

func inputData() -> [Int] {
    var result = [Int]()
    for line in stringsFromFile() where line != "" {
        let direction = line.prefix(1)
        let line = String(line.dropFirst(1))
        guard let number = Int(line) else { continue }
        if direction == "R" {
            result.append(number)
        } else {
            result.append(-1 * number)
        }
    }
    return result
}

public func part1() -> Int {
    var count = 0
    var dial = 50
    for turn in inputData() {
        dial = (dial + turn) % 100
        if dial == 0 {
            count += 1
        }
    }
    return count
}

public func part2() -> Int {
    1
}
