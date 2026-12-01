//
//  day1.swift
//  advent-of-code
//
//  Created by Sandy Chapman on 2025-12-01.
//

infix operator +%: MultiplicationPrecedence
func +% (left: Int, right: Int) -> Int {
    return ((left % right) + right) % right
}

func day1() {
    let rotations = (try! load(day: 1, sample: false)).split(separator: "\n").map {
        ($0.prefix(1) == "L" ? -1 : +1) * Int($0.suffix($0.count-1))!
    }
    
    func part1() {
        print(rotations.reduce((50, 0)) {
            ($0.0 + $1, $0.1 + (($0.0 + $1) % 100 == 0 ? 1 : 0))
        }.1) // 1066
    }
    
    func part2() {
        print(rotations.reduce((dial: 50, zeroCounts: 0)) {
            let nextDial = $0.dial + ($1 % 100)
            let turns =  abs($1 / 100) + ($0.dial != 0 && nextDial <= 0 || nextDial >= 100 ? 1 : 0)
            return (nextDial +% 100, $0.zeroCounts + turns)
        }.1) // 6223
    }
    part1()
    part2()
}
