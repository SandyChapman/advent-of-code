//
//  day.swift
//  advent-of-code
//
//  Created by Sandy Chapman on 2025-12-08.
//


func day7() {
    let data = Array(try! load(day: 7, sample: false))
    let rowLength = data.firstIndex(of: "\n")!
    var dataNums: [Int] = data.compactMap { $0 == "S" ? 1 : $0 == "^" ? -1 : $0 == "." ? 0 : nil }
    var count = 0
    for i in rowLength..<dataNums.count {
        if dataNums[i] == -1 {
            continue
        }
        switch dataNums[i-rowLength]  {
        case -1:
            let n = dataNums[i-rowLength-rowLength]
            if n > 0 {
                count += 1
                let nLeft = dataNums[i-1-rowLength]
                dataNums[i-1-rowLength] = nLeft+n
                dataNums[i-1] = nLeft+n
                let nRight = dataNums[i+1-rowLength-rowLength]
                dataNums[i+1-rowLength] = nRight+n
                dataNums[i+1] = nRight+n
            }
        default:
            dataNums[i] = dataNums[i-rowLength] 
        }
    }
    print(count) // Part 1: 1638
    print(dataNums.suffix(rowLength).reduce(0, +)) // Part 2: 7759107121385
}
