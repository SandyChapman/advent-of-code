//
//  day8.swift
//  advent-of-code
//
//  Created by Sandy Chapman on 2025-12-08.
//

import Foundation

struct Coord3D: Hashable {
    let x, y, z: Int
}

struct Coord3DPair: Hashable {
    let a, b: Coord3D
    let distance: Double
    
    init(_ a: Coord3D, _ b: Coord3D) {
        self.a = a
        self.b = b
        let dx = Double(a.x - b.x)
        let dy = Double(a.y - b.y)
        let dz = Double(a.z - b.z)
        self.distance = dx * dx + dy * dy + dz * dz
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(a.hashValue ^ b.hashValue)
    }
    
    static func == (lhs: Coord3DPair, rhs: Coord3DPair) -> Bool {
        return (lhs.a == rhs.a && lhs.b == rhs.b) ||  (lhs.a == rhs.b && lhs.b == rhs.a)
    }
}

func day8() {
    let sample = false
    let junctionBoxCoords = try! load(day: 8, sample: sample).split(separator: "\n").map { $0.split(separator: ",").map { Int($0)! } }.map { Coord3D(x: $0[0], y: $0[1], z: $0[2]) }
    let pairs = Set(
        junctionBoxCoords.flatMap { outer in
            junctionBoxCoords.compactMap { inner in
                inner != outer ? Coord3DPair(outer, inner) : nil
            }
        }
    ).sorted(using: KeyPathComparator(\.distance))
    
    var circuitSets: [Set<Coord3D>] = []
    var count = 0
    var includedJunctionBoxCount = 0
    for pair in pairs {
        let matchingCircuitIndices = circuitSets.indices { $0.contains(pair.a) || $0.contains(pair.b) }.ranges.flatMap { $0 }
        switch matchingCircuitIndices.count {
        case 0:
            includedJunctionBoxCount += 2
            circuitSets.append(Set([pair.a, pair.b]))
        case 1:
            includedJunctionBoxCount += 1
            circuitSets[matchingCircuitIndices[0]].insert(pair.a)
            circuitSets[matchingCircuitIndices[0]].insert(pair.b)
        case 2:
            circuitSets[matchingCircuitIndices[0]].formUnion(circuitSets[matchingCircuitIndices[1]])
            circuitSets.remove(at: matchingCircuitIndices[1])
        default:
            fatalError("This is not possible.")
        }
        count += 1
        if (sample && count == 10) || (!sample && count == 1000) {
            print("Part 1: \(circuitSets.sorted(using: KeyPathComparator(\.count, order: .reverse))[0..<3].reduce(1) { $0 * $1.count })")
        }
        if circuitSets.count == 1 && circuitSets[0].count == junctionBoxCoords.count {
            print("Part 2: \(pair.a.x * pair.b.x)")
            break
        }
    }
}
