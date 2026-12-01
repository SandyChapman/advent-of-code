//
//  day5.swift
//  advent-of-code
//
//  Created by Sandy Chapman on 2025-12-05.
//

func day5() {
    let data = try! load(day: 5, sample: false).split(separator: "\n\n")
    let fresh = data[0].split(separator: "\n").map { $0.split(separator: "-") }.map { Int($0[0])!...Int($0[1])! }
    let available = data[1].split(separator: "\n").map { Int($0)! }
    let result = available.filter { id in fresh.first { $0.contains(id) } != nil }
    print(result.count) // Part 1: 598
    
    var freshSet = Set(fresh)
    var contiguousRanges = [ClosedRange<Int>]()
    while freshSet.count > 0 {
        var range = freshSet.removeFirst()
        var mergeCount = 1
        while mergeCount > 0 {
            mergeCount = 0
            var removed = Set<ClosedRange<Int>>()
            for fresh in freshSet {
                if range.overlaps(fresh) {
                    mergeCount += 1
                    range = (Swift.min(range.lowerBound, fresh.lowerBound)...Swift.max(range.upperBound, fresh.upperBound))
                    removed.insert(fresh)
                }
            }
            freshSet.subtract(removed)
        }
        contiguousRanges.append(range)
    }
    print(contiguousRanges.reduce(0) { $0 + $1.count }) // Part 2: 360341832208407
}
