package main

import (
	"net/http"
)

func main() {
	fs := http.FileServer(http.Dir("./build/public"))
	http.Handle("/", fs)

	http.ListenAndServe(":3002", nil)
}