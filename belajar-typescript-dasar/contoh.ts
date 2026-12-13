function sapa(nama: string): string {
  return "Halo, " + nama + "!";
}

function tambah(a: number, b: number): number {
  return a + b;
}

function kurang(a: number, b: number): number {
  return a - b;
}

function kali(a: number, b: number): number {
  return a * b;
}

function bagi(a: number, b: number): number {
  return a / b;
}

const nama: string = "Briyan";
const a: number = 10;
const b: number = 4;

console.log(sapa(nama));
console.log("Tambah:", tambah(a, b));
console.log("Kurang:", kurang(a, b));
console.log("Kali:", kali(a, b));
console.log("Bagi:", bagi(a, b));
