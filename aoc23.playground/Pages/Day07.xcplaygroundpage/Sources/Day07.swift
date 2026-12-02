import Foundation
import aoc23_Sources

func inputData(jokers: Bool = false) -> [(String, Int)] {
    var result = [(String, Int)]()
    for line in stringsFromFile() where !line.isEmpty {
        let parts = line.components(separatedBy: " ")
        guard
            parts.count == 2,
            let hand = parts.first,
            let scoreStr = parts.last,
            let score = Int(scoreStr)
        else {
            continue
        }
        if jokers {
            result.append((hand.replacingOccurrences(of: "J", with: "?"), score))
        } else {
            result.append((hand, score))
        }
    }
    return result
}

enum CamelType: Int {
    case highCard = 0
    case onePair = 1
    case twoPair = 2
    case threeOfAKind = 3
    case fullHouse = 4
    case fourOfAKind = 5
    case fiveOfAKind = 6
    
    init(_ hand: String) {
        var cards = Dictionary(grouping: hand, by: { $0 })
        if hand == "?????" {
            self = .fiveOfAKind
        } else if let jokers = cards["?"] {
            cards.removeValue(forKey: "?")
            if let card = cards.sorted(by: { $0.value.count > $1.value.count }).first?.key {
                cards[card] = cards[card, default: []] + jokers
            }
        }
        switch cards.values.map(\.count).sorted(by: >) {
        case [1, 1, 1, 1, 1]: self = .highCard
        case [2, 1, 1, 1]: self = .onePair
        case [2, 2, 1]: self = .twoPair
        case [3, 1, 1]: self = .threeOfAKind
        case [3, 2]: self = .fullHouse
        case [4, 1]: self = .fourOfAKind
        case [5]: self = .fiveOfAKind
        default: self = .highCard
        }
    }
}

func cardValue(_ card: Character) -> Int {
    return switch card {
    case "A": 14
    case "K": 13
    case "Q": 12
    case "J": 11
    case "T": 10
    case "9": 9
    case "8": 8
    case "7": 7
    case "6": 6
    case "5": 5
    case "4": 4
    case "3": 3
    case "2": 2
    default: 0
    }
}

func compareStrong(_ left: String, _ right: String) -> Bool {
    for (l, r) in zip(left, right) {
        guard l != r else { continue }
        return cardValue(l) < cardValue(r)
    }
    return true
}

func compareHand(_ left: String, _ right: String) -> Bool {
    let leftType = CamelType(left)
    let rightType = CamelType(right)
    return if leftType.rawValue < rightType.rawValue {
        true
    } else if leftType.rawValue > rightType.rawValue {
        false
    } else {
        compareStrong(left, right)
    }
}

public func part1() -> Int {
    inputData()
        .sorted(by: { compareHand($0.0, $1.0) })
        .enumerated()
        .reduce(0) { (acc, value) in
            let (index, hand) = value
            return acc + hand.1 * (index + 1)
        }
}

public func part2() -> Int {
    inputData(jokers: true)
        .sorted(by: { compareHand($0.0, $1.0) })
        .enumerated()
        .reduce(0) { (acc, value) in
            let (index, hand) = value
            return acc + hand.1 * (index + 1)
        }
}
