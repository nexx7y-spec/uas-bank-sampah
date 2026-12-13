// Jalankan file ini (Run File) untuk mengecek 4 pilar OOP berjalan dengan baik
public class TestOOP {
    public static void main(String[] args) {
        Nasabah budi = new Nasabah("Budi Santoso", "Jl. Merdeka No. 1", "081234567890");
        ProsesSetoran proses = new ProsesSetoran();

        // Polymorphism: array bertipe induk Sampah berisi berbagai jenis sampah
        Sampah[] daftarSampah = {
            new SampahOrganik("Sisa Sayur", 500),
            new SampahAnorganik("Botol Plastik", 3000),
            new SampahAnorganik("Kardus", 2000)
        };
        double[] beratSetoran = {4, 12, 5};

        for (int i = 0; i < daftarSampah.length; i++) {
            double hasil = proses.setor(budi, daftarSampah[i], beratSetoran[i]);
            daftarSampah[i].tampilkanInfo();
            System.out.println("  Berat : " + beratSetoran[i] + " kg -> Dapat Rp" + hasil);
        }

        System.out.println();
        budi.tampilkanInfo();
    }
}