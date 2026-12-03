package main

import (
	"bufio"
	"fmt"
	"os"
	"slices"
	"strconv"
	"strings"
)

type KV struct {
	key   int
	value int
}

func main() {

	count := map[int]int{}

	scanner := bufio.NewScanner(os.Stdin)

	for scanner.Scan() {
		text := strings.TrimSpace(scanner.Text())

		if text == "" {
			break
		}

		key, err := strconv.Atoi(text)

		if err != nil {
			fmt.Println("failed to parse to int")
			return
		}
		count[key] += 1
	}
	kvs := []KV{}
	for k, v := range count {
		kvs = append(kvs, KV{
			key:   k,
			value: v,
		})

		fmt.Println(kvs)
	}

	slices.SortFunc(kvs, func(a, b KV) int {
		return b.value - a.value
	})

	ret := 1

	for i := range 3 {
		ret *= kvs[i].key
	}

	fmt.Println("answer:", ret)

	if err := scanner.Err(); err != nil {
		fmt.Fprintln(os.Stderr, "reading standard input:", err)
	}
}
