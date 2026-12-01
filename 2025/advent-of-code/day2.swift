//
//  day2.swift
//  advent-of-code
//
//  Created by Sandy Chapman on 2025-12-02.
//

import Foundation

func day2() {
    let productIds = try! load(day: 2, sample: false)
        .trimmingCharacters(in: .whitespacesAndNewlines)
        .split(separator: ",")
        .map { $0.split(separator: "-").map{ Int($0)! } }
        .map { $0[0]...$0[1] }
        .flatMap { $0 }
    
    let part1 = productIds
        .filter { Int(log10(Double($0))) % 2 == 1 }
        .filter {
            let string = String($0)
            let prefix = string.prefix(string.count/2)
            let suffix = string.suffix(string.count/2)
            return prefix.elementsEqual(suffix)
        }
        .reduce(0, +)
    print(part1) // 28146997880
    
    let part2 = productIds
        .filter {
            let string = String($0)
            return string.count > 1 && (1...string.count/2).first {
                string.count.isMultiple(of: $0) && String(repeating: String(string.prefix($0)), count: string.count / $0).elementsEqual(string)
            } != nil
        }
        .reduce(0, +)
    print(part2) // 40028128307
}
