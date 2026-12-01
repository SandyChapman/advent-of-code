//
//  day4.swift
//  advent-of-code
//
//  Created by Sandy Chapman on 2025-12-04.
//

struct Coord: Hashable, CustomStringConvertible {
    let row, col: Int
    
    init(_ coord: (Int, Int)) {
        self.row = coord.0
        self.col = coord.1
    }
    
    init(_ row: Int, _ col: Int) {
        self.row = row
        self.col = col
    }
    
    var description: String {
        return "(\(row), \(col))"
    }
}

func day4() {
    let adjacentCells = { (coord: Coord) in
        let (row, col) = (coord.row, coord.col)
        return [(row-1, col-1), (row-1, col), (row-1, col+1),
         (row, col-1), /*(row, col),*/ (row, col+1),
         (row+1, col-1), (row+1, col), (row+1, col+1)]
    }
    
    var maxRows = 0
    var maxCols = 0
    
    let rolls = Set(
        try! load(day: 4, sample: false)
            .split(separator: "\n")
            .enumerated()
            .flatMap {
                let row = $0.offset
                return $0.element.enumerated().map {
                    maxRows = max(maxRows, row)
                    maxCols = max(maxCols, $0.offset)
                    return (Coord(row, $0.offset), $0.element == "@")
                }
            }
            .filter { $0.1 }
            .map { $0.0 }
    )
    
    func removeRolls(rolls: Set<Coord>, recurse: Bool) -> Int {
        let adjacentCounts = rolls
            .flatMap { adjacentCells($0).filter { $0 >= 0 && $1 >= 0 && $0 <= maxRows && $1 <= maxCols } }
            .map { Coord($0) }
            .reduce(into: [:]) {
                $0[$1] = ($0[$1] ?? 0) + 1
            }
        let result = rolls
            .intersection(
                adjacentCounts
                    .filter { $0.value <= 3 }
                    .map { $0.key }
            )
            .union(
                rolls.subtracting(adjacentCounts.map { $0.key })
            )
        if !recurse || result.count == 0 {
            return result.count
        }
        return result.count + removeRolls(rolls: rolls.subtracting(result), recurse: recurse)
    }
    print(removeRolls(rolls: rolls, recurse: false)) // Part 1 - 1587
    print(removeRolls(rolls: rolls, recurse: true)) // Part 2 - 8946
}
