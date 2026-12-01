//
//  day9.swift
//  advent-of-code
//
//  Created by Sandy Chapman on 2025-12-09.
//

import Foundation

struct CoordPair: Hashable, CustomStringConvertible {
    let a, b: Coord
    let area: Int
    
    init(_ a: Coord, _ b: Coord) {
        self.a = a
        self.b = b
        self.area = (abs(a.col-b.col)+1) * (abs(a.row-b.row)+1)
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(a.hashValue ^ b.hashValue)
    }
    
    static func == (lhs: CoordPair, rhs: CoordPair) -> Bool {
        return (lhs.a == rhs.a && lhs.b == rhs.b) ||  (lhs.a == rhs.b && lhs.b == rhs.a)
    }
    
    var description: String {
        return "(\(a)<->\(b): \(area))"
    }
}

func day9() {
    let tiles = try! load(day: 9, sample: false)
        .split(separator: "\n")
        .map { $0.split(separator: ",").map { Int($0)! } }
        .map { Coord($0[1], $0[0]) }
    let pairs = Set(
        tiles.flatMap { outer in
            tiles.compactMap { inner in
                inner != outer ? CoordPair(outer, inner) : nil
            }
        }
    ).sorted(using: KeyPathComparator(\.area, order: .reverse))
    print(pairs.first!.area)
    
    // For part 2:
    // Idea:
    // * Build the set of all edges. If any edges intersect a square, it's invalid.
    // * Also, squares need to be clockwise using edge direction
}
