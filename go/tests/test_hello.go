//go:build ignore

package main

import (
	"fmt"
	"os"
)

func greeting() string { return "Hello World!" }

func main() {
	if greeting() != "Hello World!" {
		fmt.Fprintln(os.Stderr, "FAIL: unexpected greeting:", greeting())
		os.Exit(1)
	}
	fmt.Println("ok")
}
