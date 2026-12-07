package main

import (
	"fmt"
	"os"
	"strings"
)

func count_squares(rot int, lines []string) int {
	square_count := 0
	for row, line := range lines {
		for col, c := range line {
			if c != '#' {
				continue
			}
			for col2 := col + 1; col2 < len(line); col2++ {
				if row+rot >= len(lines) {
					continue
				}
				c2 := lines[row+rot][col2]
				if c2 != '#' {
					continue
				}
				dist := col2 - col
				if row+dist >= len(lines) {
					continue
				}
				if col-rot < 0 {
					continue
				}
				c3 := lines[row+dist][col-rot]
				if c3 != '#' {
					continue
				}
				if col2-rot < 0 || row+dist+rot >= len(lines) {
					continue
				}
				c4 := lines[row+dist+rot][col2-rot]
				if c4 == '#' {
					square_count++
				}
			}
		}
	}
	return square_count
}

func day3() {
	input, err := os.ReadFile("./data/day3.txt")
	if err != nil {
		fmt.Println("Error reading file:", err)
		return
	}

	lines := strings.Split(string(input), "\n")

	square_count := 0
	for i := 0; i < len(lines); i++ {
		square_count += count_squares(i, lines)
		if i == 0 { // Part 1
			fmt.Printf("%d\n", square_count)
		}
	}
	fmt.Printf("%d\n", square_count) // Part 2
}
