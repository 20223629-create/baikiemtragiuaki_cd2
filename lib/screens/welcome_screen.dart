import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/news_provider.dart';
import 'detail_screen.dart';
import 'favorite_screen.dart';

class WelcomeScreen extends StatefulWidget {
  final Function(bool) onThemeChanged;
  final bool isDark;

  const WelcomeScreen({super.key, required this.onThemeChanged, required this.isDark});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _fetchNews());
  }

  Future<void> _fetchNews() async {
    await context.read<NewsProvider>().fetchArticles();
    if (!mounted) return;
    final error = context.read<NewsProvider>().errorMessage;
    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error), backgroundColor: Colors.redAccent, behavior: SnackBarBehavior.floating),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<NewsProvider>();
    const Color officeBlue = Color(0xFF1A5276);

    return Scaffold(
      appBar: AppBar(
        title: const Text("TIN TỨC HOÀNG", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: officeBlue,
        elevation: 0.5,
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite, color: Colors.red),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const FavoriteScreen())),
          )
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(70),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Tìm kiếm bài viết...",
                prefixIcon: const Icon(Icons.search, color: officeBlue),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
                filled: true,
                fillColor: widget.isDark ? Colors.grey[800] : Colors.grey[100],
              ),
              onChanged: (value) => provider.setSearchQuery(value),
            ),
          ),
        ),
      ),
      drawer: Drawer(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(top: 60, bottom: 30, left: 20),
              decoration: const BoxDecoration(gradient: LinearGradient(colors: [officeBlue, Color(0xFF2980B9)])),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CircleAvatar(radius: 35, backgroundImage: AssetImage('assets/images/anhnen.jpg')),
                  const SizedBox(height: 15),
                  const Text("Trần Huy Hoàng", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                  const Text("MSSV: 20223629", style: TextStyle(color: Colors.white70, fontSize: 13)),
                ],
              ),
            ),
            _buildDrawerItem(Icons.person, "Hồ sơ sinh viên", officeBlue, () => Navigator.pushNamed(context, '/about')),
            _buildDrawerItem(Icons.settings, "Cài đặt hệ thống", officeBlue, () => Navigator.pushNamed(context, '/settings')),
            const Spacer(),
            SwitchListTile(
              secondary: const Icon(Icons.dark_mode_outlined, color: officeBlue),
              title: const Text("Chế độ tối"),
              value: widget.isDark,
              onChanged: widget.onThemeChanged,
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator(color: officeBlue))
          : RefreshIndicator(
        onRefresh: () => _fetchNews(),
        child: ListView.builder(
          itemCount: provider.articles.length,
          padding: const EdgeInsets.only(top: 10, bottom: 80),
          itemBuilder: (context, index) {
            final item = provider.articles[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: Colors.grey.shade200)),
              child: ListTile(
                contentPadding: const EdgeInsets.all(12),
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(item.imageUrl, width: 80, height: 80, fit: BoxFit.cover, errorBuilder: (c, e, s) => const Icon(Icons.image_not_supported)),
                ),
                title: Text(item.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 5),
                    Text(item.body, maxLines: 2, overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 10),
                    const Row(
                      children: [
                        Icon(Icons.calendar_today, size: 12, color: officeBlue),
                        SizedBox(width: 5),
                        Text("Ngày đăng: 16/04/2026", style: TextStyle(fontSize: 11, color: officeBlue, fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ],
                ),
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailScreen(article: item))),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _fetchNews(),
        backgroundColor: officeBlue,
        child: const Icon(Icons.restart_alt, color: Colors.white),
      ),
    );
  }

  Widget _buildDrawerItem(IconData icon, String title, Color color, VoidCallback onTap) {
    return ListTile(leading: Icon(icon, color: color), title: Text(title), onTap: onTap);
  }
}