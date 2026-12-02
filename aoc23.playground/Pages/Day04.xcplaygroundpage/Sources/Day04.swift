import Foundation
import aoc23_Sources

func inputData() -> [([Int], [Int])] {
    var result = [([Int], [Int])]()
    for line in stringsFromFile() where !line.isEmpty {
        let parts = line.components(separatedBy: "|").map({ $0.components(separatedBy: " ").compactMap(Int.init) })
        guard parts.count == 2 else { continue }
        result.append((parts[0], parts[1]))
    }
    return result
}

public func part1() -> Int {
    var result = 0
    for hand in inputData() {
        var match = 0
        for num in hand.1 where hand.0.contains(num) {
            match = match == 0 ? 1 : 2 * match
        }
        result += match
    }
    return result
}

public func part2() -> Int {
    let hands = inputData()
    var cards = Dictionary(uniqueKeysWithValues: (0..<hands.count).map({ ($0, 1) }))
    for (index, hand) in hands.enumerated() {
        var match = 0
        for num in hand.1 where hand.0.contains(num) {
            match += 1
        }
        let value = cards[index, default: 1]
        for i in 0..<match {
            guard let card = cards[i + index + 1] else { continue }
            cards[i + index + 1] = card + value
        }
    }
    return cards.values.reduce(0, +)
}
