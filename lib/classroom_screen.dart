import 'package:flutter/material.dart';

class LopHoc {
  final String tenMonHoc;
  final String maLop;
  final int soHocVien;
  final List<Color> mauNen;
  final String hinhNenAsset;

  LopHoc({
    required this.tenMonHoc,
    required this.maLop,
    required this.soHocVien,
    required this.mauNen,
    this.hinhNenAsset = "",
  });
}

final List<LopHoc> danhSachLop = [
  LopHoc(
    tenMonHoc: "XML và ứng dụng - Nhóm 1",
    maLop: "2025-2026.1.TIN4583.001",
    soHocVien: 58,
    mauNen: [const Color(0xFF37474F), const Color(0xFF263238)],
  ),
  LopHoc(
    tenMonHoc: "Lập trình ứng dụng thiết bị di động",
    maLop: "2025-2026.1.TIN4403.006",
    soHocVien: 55,
    mauNen: [const Color(0xFFE65100), const Color(0xFFF57C00)],
  ),
  LopHoc(
    tenMonHoc: "Công nghệ phần mềm",
    maLop: "2025-2026.1.TIN4403.005",
    soHocVien: 52,
    mauNen: [const Color(0xFF1565C0), const Color(0xFF1976D2)],
  ),
  LopHoc(
    tenMonHoc: "Nhập môn Trí tuệ nhân tạo",
    maLop: "2025-2026.1.TIN4403.003",
    soHocVien: 52,
    mauNen: [const Color(0xFF37474F), const Color(0xFF263238)],
  ),
];

class LopHocCard extends StatelessWidget {
  final LopHoc lopHoc;
  const LopHocCard({super.key, required this.lopHoc});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 130,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: LinearGradient(
          colors: lopHoc.mauNen,
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      lopHoc.tenMonHoc,
                      style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w400),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      lopHoc.maLop,
                      style: const TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.more_horiz, color: Colors.white),
            ],
          ),
          Text(
            "${lopHoc.soHocVien} học viên",
            style: const TextStyle(color: Colors.white70, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class ClassroomScreen extends StatelessWidget {
  const ClassroomScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Google Classroom"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          itemCount: danhSachLop.length,
          itemBuilder: (context, index) {
            return LopHocCard(lopHoc: danhSachLop[index]);
          },
        ),
      ),
    );
  }
}