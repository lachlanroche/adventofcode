import Foundation
import aoc23_Sources

func digitValue(_ digit: String) -> Int {
    switch digit {
    case "1", "one": return 1
    case "2", "two": return 2
    case "3", "three": return 3
    case "4", "four": return 4
    case "5", "five": return 5
    case "6", "six": return 6
    case "7", "seven": return 7
    case "8", "eight": return 8
    case "9", "nine": return 9
    default: break
    }
    switch String(digit.reversed()) {
    case "1", "one": return 1
    case "2", "two": return 2
    case "3", "three": return 3
    case "4", "four": return 4
    case "5", "five": return 5
    case "6", "six": return 6
    case "7", "seven": return 7
    case "8", "eight": return 8
    case "9", "nine": return 9
    default: break
    }
    return 0
}

func firstNumber(_ line: String) -> Int {
    let digits = [
        "one", "two", "three", "four", "five", "six", "seven", "eight", "nine",
        "1", "2", "3", "4", "5", "6", "7", "8", "9",
    ]

    var line = line
    while !line.isEmpty {
        for (_, str) in digits.enumerated() {
            if line.hasPrefix(str) {
                return digitValue(str)
            }
        }
        line.removeFirst()
    }
    return 0
}

func lastNumber(_ line: String) -> Int {
    let digits = [
        "one", "two", "three", "four", "five", "six", "seven", "eight", "nine",
        "1", "2", "3", "4", "5", "6", "7", "8", "9",
    ].map { String($0.reversed()) }

    var line = String(line.reversed())
    while !line.isEmpty {
        for (_, str) in digits.enumerated() {
            if line.hasPrefix(str) {
                return digitValue(str)
            }
        }
        line.removeFirst()
    }
    return 0
}

public func part1() -> Int {
    var result = 0
    for line in stringsFromFile() where !line.isEmpty {
        let digits = line.filter { $0.isNumber }
        guard let number = Int(String(digits.prefix(1)) + String(digits.suffix(1))) else { continue }
        result += number
    }
    return result
}

public func part2() -> Int {
    var result = 0
    for line in stringsFromFile() where !line.isEmpty {
        result += 10 * firstNumber(line) + lastNumber(line)
    }
    return result
}
