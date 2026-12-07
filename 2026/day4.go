package main

import (
	"fmt"
	"os"
	"strings"
)

func consistent_barcode(mod int, barcode string) bool {
	char_map := make([]rune, mod)
	for n, c := range barcode {
		index := n % mod
		if char_map[index] == c || c == '?' {
			continue
		}
		if char_map[index] == 0 {
			char_map[index] = c
			continue
		}
		return false
	}
	return true
}

func day4() {
	data, err := os.ReadFile("./data/day4.txt")
	if err != nil {
		fmt.Println("Error reading file:", err)
		return
	}

	// Part 1
	barcodes := strings.Split(string(data), "\n")
	sum := 0
	for _, barcode := range barcodes {
		mod := 1
		for mod = 1; !consistent_barcode(mod, barcode); mod++ {
			continue
		}
		sum += mod
	}
	fmt.Printf("%d\n", sum)

	// Part 2
	mod := 1
	for mod = 1; !consistent_barcode(mod, strings.ReplaceAll(string(data), "\n", "")); mod++ {
		continue
	}
	fmt.Printf("%d\n", mod)
}
