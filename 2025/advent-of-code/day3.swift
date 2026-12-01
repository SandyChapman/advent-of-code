//
//  day3.swift
//  advent-of-code
//
//  Created by Sandy Chapman on 2025-12-03.
//

func day3() {
    let data = try! load(day: 3, sample: false)
    let digits = (0...9).reversed()
    let blankMap = Dictionary(uniqueKeysWithValues: digits.map { ($0, [Int]()) })
    
    func nextJoltageDigit(digitLocationsMap: [Int:[Int]], previousIndex: Int, digitsRemaining: Int, joltage: Int) -> Int {
        guard digitsRemaining > 0 else {
            return joltage
        }
        for n in digits {
            guard let mapIndex = digitLocationsMap[n]!.firstIndex(where:{ $0 > previousIndex }) else {
                continue
            }
            let newJoltage = nextJoltageDigit(digitLocationsMap: digitLocationsMap, previousIndex: digitLocationsMap[n]![mapIndex], digitsRemaining: digitsRemaining-1, joltage: joltage * 10 + n)
            if newJoltage != -1 {
                return newJoltage
            }
        }
        return -1
    }
    
    let result = data
        .split(separator: "\n")
        .map { $0.map { Int(String($0))! } }
        .map {
            var digitLocationsMap: [Int:[Int]] = Dictionary(grouping: $0.enumerated(), by: { $0.element }).mapValues({ $0.map { $0.offset } })
            digitLocationsMap.merge(blankMap, uniquingKeysWith: { k1, k2 in k1 })
            return (
                nextJoltageDigit(digitLocationsMap: digitLocationsMap, previousIndex: -1, digitsRemaining: 2, joltage: 0),
                nextJoltageDigit(digitLocationsMap: digitLocationsMap, previousIndex: -1, digitsRemaining: 12, joltage: 0)
            )
        }
        .reduce((part1: 0, part2: 0)) { (part1: $0.0 + $1.0, part2: $0.1 + $1.1) }
    
    print(result) // (part1: 16854, part2: 167526011932478)
}
