import java.util.Scanner;

public class SapaKalkulator {
    public static void main(String[] args) {
        Scanner input = new Scanner(System.in);

        System.out.print("Siapa namamu? ");
        String nama = input.nextLine();
        System.out.println("Halo, " + nama + "!");

        System.out.print("Angka pertama: ");
        int a = input.nextInt();
        System.out.print("Angka kedua: ");
        int b = input.nextInt();

        System.out.println("Tambah: " + (a + b));
        System.out.println("Kurang: " + (a - b));
        System.out.println("Kali: " + (a * b));
        System.out.println("Bagi: " + ((double) a / b));

        input.close();
    }
}
