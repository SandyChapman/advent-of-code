//
//  main.swift
//  advent-of-code
//
//  Created by Sandy Chapman on 2025-12-01.
//

import Foundation

func time_run(_ f: ()->()) {
    let start = CFAbsoluteTimeGetCurrent()
    f()
    let elapsed = CFAbsoluteTimeGetCurrent() - start
    print("Execution time: \(elapsed) seconds")
}

//day1()
//day2()
//time_run(day3)
//time_run(day4)
//time_run(day5)
//time_run(day6)
//day7()
//time_run(day8)
day9()
