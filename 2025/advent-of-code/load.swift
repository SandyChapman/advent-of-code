//
//  load.swift
//  advent-of-code
//
//  Created by Sandy Chapman on 2025-12-01.
//

import Foundation

enum LoadError: Error {
    case NotFound(filename: String)
}

func load(day: Int, sample: Bool) throws -> String {
    var filename = "day\(day)"
    if sample {
        filename = "day\(day)-sample"
    }
    if let path = Bundle.main.path(forResource: filename, ofType: "txt") {
        let content = try! String(contentsOfFile: path, encoding: .utf8)
        return content
    }
    throw LoadError.NotFound(filename: filename)
}
