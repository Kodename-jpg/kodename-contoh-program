use std::io;
use std::io::Write;

fn baca_angka(prompt: &str) -> f64 {
    print!("{}", prompt);
    io::stdout().flush().unwrap();
    let mut teks = String::new();
    io::stdin().read_line(&mut teks).expect("Gagal membaca input");
    teks.trim().parse().expect("Masukkan angka yang valid")
}

fn main() {
    print!("Siapa namamu? ");
    io::stdout().flush().unwrap();
    let mut nama = String::new();
    io::stdin().read_line(&mut nama).expect("Gagal membaca input");
    println!("Halo, {}!", nama.trim());

    let a = baca_angka("Angka pertama: ");
    let b = baca_angka("Angka kedua: ");

    println!("Tambah: {}", a + b);
    println!("Kurang: {}", a - b);
    println!("Kali: {}", a * b);
    println!("Bagi: {}", a / b);
}
