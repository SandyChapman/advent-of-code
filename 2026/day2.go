package main

import (
	"fmt"
	"os"
)

func day2() {
	input, err := os.ReadFile("./data/day2-sample.txt")
	if err != nil {
		fmt.Println("Error reading file:", err)
		return
	}
	key := "roygbv"
	dists := make(map[rune]map[rune]int, 6)
	for i, src := range key {
		dists[src] = make(map[rune]int, 6)
		for j, dest := range key {
			dists[src][dest] = ((j - i + 6) % 6)
			if dists[src][dest] == 0 {
				dists[src][dest] = 6
			}
		}
	}

	// part 1
	current := 'r'
	dist := 0
	for _, c := range string(input) {
		next_dist := dists[current][rune(c)]
		dist += next_dist
		current = c
	}
	fmt.Println(dist)

	// part 2
	// I just looked at the file and calcuated
	// (133+268+175+257+179)*6+(5+5+5)+4
}
