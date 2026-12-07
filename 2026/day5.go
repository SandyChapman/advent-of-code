package main

import (
	"fmt"
	"os"
	"strconv"
	"strings"
)

func btn_append(A string) func(int) int {
	a, _ := strconv.Atoi(A)
	return func(value int) int {
		return value*10 + a
	}
}

func btn_mul(A string) func(int) int {
	a, _ := strconv.Atoi(A)
	return func(value int) int {
		return value * a
	}
}

func btn_div(A string) func(int) int {
	a, _ := strconv.Atoi(A)
	return func(value int) int {
		return value / a
	}
}

func btn_replace(A string, B string) func(int) int {
	return func(value int) int {
		i, _ := strconv.Atoi(strings.ReplaceAll(strconv.FormatInt(int64(value), 10), A, B))
		return i
	}
}

func btn_oct() func(int) int {
	return func(value int) int {
		i, _ := strconv.Atoi(strconv.FormatInt(int64(value), 8))
		return i
	}
}

func btn_bksp() func(int) int {
	return func(value int) int {
		return value / 10
	}
}

func day5() {
	data, err := os.ReadFile("./data/day5.txt")
	if err != nil {
		fmt.Println("Error reading file:", err)
		return
	}

	buttons := []func(int) int{}
	var button string
	read_button := false
	for _, c := range data {
		if c == '[' {
			button = ""
			read_button = true
			continue
		}
		if !read_button {
			continue
		}
		if c == ']' {
			read_button = false
			if strings.HasPrefix(button, "*") {
				buttons = append(buttons, btn_mul(button[1:]))
			} else if strings.HasPrefix(button, "/") {
				buttons = append(buttons, btn_div(button[1:]))
			} else if button == "oct" {
				buttons = append(buttons, btn_oct())
			} else if button == "bksp" {
				buttons = append(buttons, btn_bksp())
			} else if strings.Contains(button, "->") {
				ab := strings.Split(button, "->")
				buttons = append(buttons, btn_replace(ab[0], ab[1]))
			} else {
				buttons = append(buttons, btn_append(button))
			}
			continue
		}
		button += string(c)
	}

	// Part 1:
	values := make(map[int]struct{}, 0)
	for i := 0; i < len(buttons); i++ {
		for j := 0; j < len(buttons); j++ {
			for k := 0; k < len(buttons); k++ {
				v := buttons[i](buttons[j](buttons[k](0)))
				values[v] = struct{}{}
			}
		}
	}
	sum := 0
	for k := range values {
		sum += k
	}
	fmt.Printf("%d\n", sum)

	// Part 2:
	// Values are encoded by vvvvi where v is the value and i is the index of the button
	stack := []int{}
	visited := map[int]struct{}{}
	for i := 0; i < len(buttons); i++ {
		stack = append(stack, i)
	}
	for len(stack) > 0 {
		op := stack[len(stack)-1]
		stack = stack[:len(stack)-1]
		value := op / 10
		btn_index := op % 10
		v := buttons[btn_index](value)
		if v > 9999 {
			continue
		}
		if _, ok := visited[v]; ok {
			continue
		}
		visited[v] = struct{}{}
		for i := 0; i < len(buttons); i++ {
			stack = append(stack, v*10+i)
		}
	}
	sum = 0
	for k := range visited {
		sum += k
	}
	fmt.Printf("%d\n", sum)
}
