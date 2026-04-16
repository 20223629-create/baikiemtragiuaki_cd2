import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Màu xanh dương chủ đạo phong cách văn phòng
    const Color officeBlue = Color(0xFF1A5276);
    const Color lightBlue = Color(0xFFEBF5FB);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "HỒ SƠ NHÂN VIÊN / SINH VIÊN",
          style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        backgroundColor: officeBlue,
        centerTitle: true,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Phần Header xanh dương đậm
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: officeBlue,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              padding: const EdgeInsets.only(bottom: 40, top: 20),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 60,
                    backgroundColor: Colors.white,
                    child: CircleAvatar(
                      radius: 56,
                      backgroundImage: AssetImage('assets/images/anhnen.jpg'),
                    ),
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    "TRẦN HUY HOÀNG",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const Text(
                    "Lập trình viên Flutter",
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionTitle("THÔNG TIN CƠ BẢN", officeBlue),
                  const SizedBox(height: 10),
                  _buildOfficeCard([
                    _buildInfoRow(Icons.badge, "Mã số sinh viên", "20223629"),
                    _buildInfoRow(Icons.account_balance, "Cơ quan/Trường", "ĐH Công Nghệ Đông Á"),
                    _buildInfoRow(Icons.business_center, "Vị trí", "Sinh viên thực tập"),
                  ]),

                  const SizedBox(height: 25),

                  _buildSectionTitle("THÔNG TIN LIÊN HỆ", officeBlue),
                  const SizedBox(height: 10),
                  _buildOfficeCard([
                    _buildInfoRow(Icons.email, "Email công việc", "20223629@eaut.edu.vn"),
                    _buildInfoRow(Icons.phone_android, "Số điện thoại", "0363613804"),
                    _buildInfoRow(Icons.location_on, "Văn phòng", "Hà Nội, Việt Nam"),
                  ]),

                  const SizedBox(height: 25),

                  _buildSectionTitle("DỰ ÁN ĐANG THỰC HIỆN", officeBlue),
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: lightBlue,
                      border: Border.all(color: officeBlue.withOpacity(0.3)),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Text(
                      "Xây dựng ứng dụng tin tức (News App) đa nền tảng sử dụng Flutter và Provider.",
                      style: TextStyle(color: officeBlue, fontStyle: FontStyle.italic),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, Color color) {
    return Row(
      children: [
        Container(width: 4, height: 18, color: color),
        const SizedBox(width: 10),
        Text(
          title,
          style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 14),
        ),
      ],
    );
  }

  Widget _buildOfficeCard(List<Widget> rows) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(children: rows),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF1A5276), size: 20),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                Text(
                  value,
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Color(0xFF2C3E50)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}