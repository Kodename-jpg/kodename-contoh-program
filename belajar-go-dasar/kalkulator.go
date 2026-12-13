package main

import "fmt"

func main() {
	var a, b float64

	fmt.Print("Angka pertama: ")
	fmt.Scan(&a)
	fmt.Print("Angka kedua: ")
	fmt.Scan(&b)

	fmt.Println("Tambah:", a+b)
	fmt.Println("Kurang:", a-b)
	fmt.Println("Kali:", a*b)
	fmt.Println("Bagi:", a/b)
}
