package main

import (
	"fmt"
	"os"
	"strings"
)

func main() {
	path := "input.txt"
	if _, err := os.Stat(path); err != nil {
		path = "example.txt"
	}
	data, err := os.ReadFile(path)
	if err != nil {
		panic(err)
	}
	text := strings.TrimRight(string(data), "\n")
	lines := []string{}
	if text != "" {
		lines = strings.Split(text, "\n")
	}
	fmt.Printf("Go: read %d lines from %s\n", len(lines), path)
	fmt.Println("Part 1: TODO")
	fmt.Println("Part 2: TODO")
}
