package main

import (
    "fmt"
    "net/http"
)

func handler(w http.ResponseWriter, r *http.Request) {
    fmt.Fprintln(w, "Hello from Go WebApp!")
    fmt.Fprintln(w, "Build, scan, sign and deploy with DevSecOps.")
}

func main() {
    http.HandleFunc("/", handler)

    fmt.Println("Server running on port 8080")
    http.ListenAndServe(":8080", nil)
}