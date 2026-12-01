package main

import (
	"fmt"
	"os"
	"sort"
	"strconv"
	"strings"
)

type pair struct {
	a int
	b int
}

func day1() {
	data, err := os.ReadFile("./data/day1.txt")
	if err != nil {
		fmt.Println("Error reading file:", err)
		return
	}

	counts := make(map[int]int)

	for _, line := range strings.Split(string(data), "\n") {
		line_int, err := strconv.Atoi(strings.TrimSpace(line))
		if err != nil {
			fmt.Println("Error converting line to int:", err)
			continue
		}
		counts[line_int]++
	}

	pairs := make([]pair, 0, len(counts))
	for key, count := range counts {
		pairs = append(pairs, pair{a: key, b: count})
	}

	sort.Slice(pairs, func(i, j int) bool {
		return pairs[i].b > pairs[j].b
	})

	part1product := 1
	part2product := 1
	for i := 0; i < len(pairs) && i < 3; i++ {
		part1product *= pairs[i].a
		part2product *= pairs[len(pairs)-1-i].a
	}
	fmt.Println(part1product)
	fmt.Println(part2product)
}
