import 'package:flutter/material.dart';

void main() => runApp(const StudentApp());

class StudentApp extends StatelessWidget {
  const StudentApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Form Data Siswa",
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const StudentProfilePage(),
    );
  }
}

class StudentProfilePage extends StatefulWidget {
  const StudentProfilePage({super.key});

  @override
  State<StudentProfilePage> createState() => _StudentProfilePageState();
}

class _StudentProfilePageState extends State<StudentProfilePage> {
  final List<Map<String, String>> students = [];

  // Controller
  final nisnController = TextEditingController();
  final namaController = TextEditingController();
  String? selectedGender;
  String? selectedReligion;
  final tempatLahirController = TextEditingController();
  final tanggalController = TextEditingController();
  DateTime? selectedDate;
  final hpController = TextEditingController();
  final nikController = TextEditingController();

  final jalanController = TextEditingController();
  final rtrwController = TextEditingController();
  final dusunController = TextEditingController();
  final desaController = TextEditingController();
  final kecController = TextEditingController();
  final kabController = TextEditingController();
  final provController = TextEditingController();
  final kodeposController = TextEditingController();

  final ayahController = TextEditingController();
  final ibuController = TextEditingController();
  final waliController = TextEditingController();
  final alamatWaliController = TextEditingController();

  int? editingIndex; // null berarti tambah baru, bukan edit

  // Simpan Data
  void _saveStudent() {
    if (nisnController.text.isEmpty || namaController.text.isEmpty) return;

    final data = {
      "nisn": nisnController.text,
      "nama": namaController.text,
      "jk": selectedGender ?? "",
      "agama": selectedReligion ?? "",
      "tempat": tempatLahirController.text,
      "tanggal": tanggalController.text,
      "hp": hpController.text,
      "nik": nikController.text,
      "jalan": jalanController.text,
      "rt_rw": rtrwController.text,
      "dusun": dusunController.text,
      "desa": desaController.text,
      "kecamatan": kecController.text,
      "kabupaten": kabController.text,
      "provinsi": provController.text,
      "kodepos": kodeposController.text,
      "ayah": ayahController.text,
      "ibu": ibuController.text,
      "wali": waliController.text,
      "alamatWali": alamatWaliController.text,
    };

    setState(() {
      if (editingIndex == null) {
        students.add(data);
      } else {
        students[editingIndex!] = data;
        editingIndex = null; // reset ke tambah baru
      }
      _clearForm();
    });
  }

  void _clearForm() {
    nisnController.clear();
    namaController.clear();
    selectedGender = null;
    selectedReligion = null;
    tempatLahirController.clear();
    tanggalController.clear();
    selectedDate = null;
    hpController.clear();
    nikController.clear();
    jalanController.clear();
    rtrwController.clear();
    dusunController.clear();
    desaController.clear();
    kecController.clear();
    kabController.clear();
    provController.clear();
    kodeposController.clear();
    ayahController.clear();
    ibuController.clear();
    waliController.clear();
    alamatWaliController.clear();
  }

  void _editStudent(int index) {
    final student = students[index];
    nisnController.text = student["nisn"] ?? "";
    namaController.text = student["nama"] ?? "";
    selectedGender = student["jk"];
    selectedReligion = student["agama"];
    tempatLahirController.text = student["tempat"] ?? "";
    tanggalController.text = student["tanggal"] ?? "";
    hpController.text = student["hp"] ?? "";
    nikController.text = student["nik"] ?? "";
    jalanController.text = student["jalan"] ?? "";
    rtrwController.text = student["rt_rw"] ?? "";
    dusunController.text = student["dusun"] ?? "";
    desaController.text = student["desa"] ?? "";
    kecController.text = student["kecamatan"] ?? "";
    kabController.text = student["kabupaten"] ?? "";
    provController.text = student["provinsi"] ?? "";
    kodeposController.text = student["kodepos"] ?? "";
    ayahController.text = student["ayah"] ?? "";
    ibuController.text = student["ibu"] ?? "";
    waliController.text = student["wali"] ?? "";
    alamatWaliController.text = student["alamatWali"] ?? "";

    setState(() {
      editingIndex = index;
    });
  }

  Widget _buildTextField(TextEditingController c, String label,
      {bool readOnly = false, VoidCallback? onTap}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: TextField(
        controller: c,
        readOnly: readOnly,
        onTap: onTap,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
          suffixIcon: readOnly ? const Icon(Icons.calendar_today) : null,
        ),
      ),
    );
  }

  Widget _buildProfileCard(Map<String, String> student, int index) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ExpansionTile(
        leading: const Icon(Icons.person, color: Colors.indigo),
        title: Text(student["nama"] ?? "No Name"),
        subtitle: Text("NISN: ${student["nisn"] ?? "-"}"),
        children: [
          ListTile(title: Text("Jenis Kelamin: ${student["jk"]}")),
          ListTile(title: Text("Agama: ${student["agama"]}")),
          ListTile(title: Text("Tempat Lahir: ${student["tempat"]}")),
          ListTile(title: Text("Tanggal Lahir: ${student["tanggal"]}")),
          ListTile(title: Text("HP: ${student["hp"]}")),
          ListTile(title: Text("NIK: ${student["nik"]}")),
          const Divider(),
          ListTile(
            title: Text(
                "Alamat: ${student["jalan"]}, RT/RW ${student["rt_rw"]}, ${student["dusun"]}, ${student["desa"]}, ${student["kecamatan"]}, ${student["kabupaten"]}, ${student["provinsi"]}, ${student["kodepos"]}"),
          ),
          const Divider(),
          ListTile(
            title: Text(
                "Orang Tua: Ayah ${student["ayah"]}, Ibu ${student["ibu"]}, Wali ${student["wali"]}"),
          ),
          ListTile(title: Text("Alamat Wali: ${student["alamatWali"]}")),
          ButtonBar(
            children: [
              IconButton(
                icon: const Icon(Icons.edit, color: Colors.blue),
                onPressed: () => _editStudent(index),
              ),
              IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () {
                  setState(() {
                    students.removeAt(index);
                  });
                },
              ),
            ],
          )
        ],
      ),
    );
  }

  // Pick Date
  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime(2005),
      firstDate: DateTime(1990),
      lastDate: DateTime(2025),
    );
    if (picked != null) {
      setState(() {
        selectedDate = picked;
        tanggalController.text =
            "${picked.day.toString().padLeft(2, '0')}-${picked.month.toString().padLeft(2, '0')}-${picked.year}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Input Data Siswa")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTextField(nisnController, "NISN"),
            _buildTextField(namaController, "Nama Lengkap"),

            DropdownButtonFormField<String>(
              value: selectedGender,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Jenis Kelamin",
              ),
              items: const [
                DropdownMenuItem(value: "Laki-laki", child: Text("Laki-laki")),
                DropdownMenuItem(value: "Perempuan", child: Text("Perempuan")),
              ],
              onChanged: (val) => setState(() => selectedGender = val),
            ),
            const SizedBox(height: 8),

            DropdownButtonFormField<String>(
              value: selectedReligion,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Agama",
              ),
              items: const [
                DropdownMenuItem(value: "Islam", child: Text("Islam")),
                DropdownMenuItem(value: "Kristen", child: Text("Kristen")),
                DropdownMenuItem(value: "Katolik", child: Text("Katolik")),
                DropdownMenuItem(value: "Hindu", child: Text("Hindu")),
                DropdownMenuItem(value: "Buddha", child: Text("Buddha")),
                DropdownMenuItem(value: "Konghucu", child: Text("Konghucu")),
              ],
              onChanged: (val) => setState(() => selectedReligion = val),
            ),
            const SizedBox(height: 8),

            _buildTextField(tempatLahirController, "Tempat Lahir"),
            _buildTextField(
              tanggalController,
              "Tanggal Lahir",
              readOnly: true,
              onTap: _pickDate,
            ),
            const SizedBox(height: 8),

            _buildTextField(hpController, "No HP"),
            _buildTextField(nikController, "NIK"),

            const SizedBox(height: 10),
            const Text("Alamat", style: TextStyle(fontWeight: FontWeight.bold)),
            _buildTextField(jalanController, "Jalan"),
            _buildTextField(rtrwController, "RT/RW"),
            _buildTextField(dusunController, "Dusun"),
            _buildTextField(desaController, "Desa"),
            _buildTextField(kecController, "Kecamatan"),
            _buildTextField(kabController, "Kabupaten"),
            _buildTextField(provController, "Provinsi"),
            _buildTextField(kodeposController, "Kode Pos"),

            const SizedBox(height: 10),
            const Text("Orang Tua / Wali",
                style: TextStyle(fontWeight: FontWeight.bold)),
            _buildTextField(ayahController, "Nama Ayah"),
            _buildTextField(ibuController, "Nama Ibu"),
            _buildTextField(waliController, "Nama Wali"),
            _buildTextField(alamatWaliController, "Alamat Wali"),

            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _saveStudent,
              child: Text(editingIndex == null ? "Simpan Data" : "Update Data"),
            ),

            const SizedBox(height: 20),
            students.isEmpty
                ? const Text("Belum ada data siswa")
                : Column(
                    children: students
                        .asMap()
                        .entries
                        .map((e) => _buildProfileCard(e.value, e.key))
                        .toList(),
                  ),
          ],
        ),
      ),
    );
  }
}
