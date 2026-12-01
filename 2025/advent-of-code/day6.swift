//
//  day6.swift
//  advent-of-code
//
//  Created by Sandy Chapman on 2025-12-08.
//

import Foundation

func day6() {
    let data = try! load(day: 6, sample: false)
    func part1() {
        let part1 = data.split(separator: "\n")
            .map { $0.split(separator: " ").enumerated() }
            .map { Dictionary(grouping: $0) { $0.offset } }
            .reduce([Int: [(offset: Int, element: Substring)]]()) { $1.merging($0) { $1 + $0 }}
            .mapValues { $0.map { $0.element } }
            .map { keyValue in
                let nums: [Int] = keyValue.value[0..<keyValue.value.count-1].map { Int($0)! }
                return (nums, keyValue.value.last!)
            }
        print(part1.map { $0.0.reduce($0.1 == "*" ? 1 : 0, $0.1 == "*" ? (*) : (+)) } .reduce(0, +))
    }
    
    func part2() {
        let data: [Character] = Array(data)
        let rowLength = data.distance(from: data.startIndex, to: data.firstIndex(of: "\n")!) + 1
        let colLength = data.count { $0 == "\n" }
        var nums: [Int] = []
        var sum = 0
        for col in (0..<rowLength-1).reversed() {
            var num: [Character] = []
            for row in 0..<colLength {
                let char = data[col+row*rowLength]
                switch char {
                case "0"..."9":
                    num.append(char)
                case "+":
                    nums.append(Int(String(num))!)
                    sum += nums.reduce(0, +)
                    num = []
                    nums = []
                    break
                case "*":
                    nums.append(Int(String(num))!)
                    sum += nums.reduce(1, *)
                    num = []
                    nums = []
                    break
                default:
                    break
                }
            }
            if num.count > 0 {
                nums.append(Int(String(num))!)
            }
        }
        print(sum)
    }
    part1()
    part2()
}
