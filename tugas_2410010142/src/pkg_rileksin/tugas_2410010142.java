
package pkg_rileksin;

public class tugas_2410010142 {

    public static void main(String[] args) {
        crud obj = new crud();

        // Uji Simpan Data (PreparedStatement)
        obj.simpanBreathingPreparedStatement(
            "Box Breathing",
            "Teknik pernapasan untuk relaksasi",
            "Box Breathing",
            4, 4, 4, 5,
            "box.png",
            1
        );

        // Uji Ubah Data
        obj.ubahBreathing(
            1,
            "Box Breathing",
            "Teknik pernapasan untuk mengurangi stres",
            "Box Breathing",
            4, 4, 4, 6,
            "box.png",
            1
        );

        // Uji Tampil Data (ResultSet)
        obj.tampilBreathing();

        // Uji Hapus Data
        // obj.deleteBreathing(1);
    }
}
