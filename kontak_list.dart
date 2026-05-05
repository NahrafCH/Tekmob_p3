import 'package:flutter/material.dart';
import 'kontak_card.dart';

class KontakListScreen extends StatefulWidget {
  const KontakListScreen({super.key});

  @override
  State<KontakListScreen> createState() => _KontakListScreenState();
}

class _KontakListScreenState extends State<KontakListScreen> {
  late List<Map<String, dynamic>> kontakList;
  late List<Map<String, dynamic>> filteredList;
  bool isLoading = false;
  bool isSearching = false;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadKontak();
    _searchController.addListener(_filterKontak);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _loadKontak() {
    setState(() => isLoading = true);

    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        kontakList = [
          // 22 KONTAK - ENGINEERING
          {'nama': 'Budi Santoso', 'deskripsi': 'Software Engineer', 'icon': '👨‍💻', 'color': Colors.blue},
          {'nama': 'Rina Permata', 'deskripsi': 'Frontend Developer', 'icon': '💻', 'color': Colors.cyan},
          {'nama': 'Doni Setiawan', 'deskripsi': 'Backend Developer', 'icon': '🖥️', 'color': Colors.indigo},
          {'nama': 'Maya Lestari', 'deskripsi': 'Mobile Developer', 'icon': '📱', 'color': Colors.teal},
          {'nama': 'Agus Pratama', 'deskripsi': 'DevOps Engineer', 'icon': '☁️', 'color': Colors.purple},

          // DESIGN
          {'nama': 'Sari Wijaya', 'deskripsi': 'UI/UX Designer', 'icon': '🎨', 'color': Colors.pink},
          {'nama': 'Citra Dewi', 'deskripsi': 'Graphic Designer', 'icon': '🖌️', 'color': Colors.orange},
          {'nama': 'Fajar Nugroho', 'deskripsi': 'Motion Designer', 'icon': '🎬', 'color': Colors.amber},
          {'nama': 'Larasati', 'deskripsi': 'Product Designer', 'icon': '✏️', 'color': Colors.deepOrange},

          // MANAGEMENT
          {'nama': 'Ahmad Fauzi', 'deskripsi': 'Product Manager', 'icon': '📋', 'color': Colors.green},
          {'nama': 'Indra Wijaya', 'deskripsi': 'CEO & Founder', 'icon': '👨‍💼', 'color': Colors.red},
          {'nama': 'Siti Aminah', 'deskripsi': 'HR Manager', 'icon': '👩‍💼', 'color': Colors.pink[300]},
          {'nama': 'Hendra Kurniawan', 'deskripsi': 'CTO', 'icon': '🔬', 'color': Colors.lightBlue},

          // MARKETING & SALES
          {'nama': 'Dewi Lestari', 'deskripsi': 'Marketing Specialist', 'icon': '📈', 'color': Colors.lime},
          {'nama': 'Ricky Pratama', 'deskripsi': 'Sales Manager', 'icon': '💰', 'color': Colors.amber},
          {'nama': 'Nadia Putri', 'deskripsi': 'Digital Marketer', 'icon': '📱', 'color': Colors.yellow},
          {'nama': 'Bayu Aditya', 'deskripsi': 'Business Development', 'icon': '🤝', 'color': Colors.brown},

          // DATA & ANALYTICS
          {'nama': 'Lina Mariam', 'deskripsi': 'Data Analyst', 'icon': '📊', 'color': Colors.blueGrey},
          {'nama': 'Vino Kenzo', 'deskripsi': 'Data Scientist', 'icon': '🧮', 'color': Colors.grey},
          {'nama': 'Tika Ramadhani', 'deskripsi': 'Business Analyst', 'icon': '📉', 'color': Colors.lightGreen},
          {'nama': 'Eko Sudarsono', 'deskripsi': 'QA Engineer', 'icon': '🧪', 'color': Colors.cyan},
          {'nama': 'Putri Ayu', 'deskripsi': 'Content Writer', 'icon': '✍️', 'color': Colors.purple},
        ];
        filteredList = List.from(kontakList);
        isLoading = false;
      });
    });
  }

  void _filterKontak() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      isSearching = query.isNotEmpty;
      filteredList = query.isEmpty
          ? List.from(kontakList)
          : kontakList.where((kontak) =>
      kontak['nama'].toString().toLowerCase().contains(query) ||
          kontak['deskripsi'].toString().toLowerCase().contains(query)).toList();
    });
  }

  Future<void> _refreshKontak() async {
    _loadKontak();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: isSearching
            ? TextField(
          controller: _searchController,
          autofocus: true,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintText: 'Cari kontak...',
            hintStyle: TextStyle(color: Colors.white70),
            border: InputBorder.none,
            filled: true,
            fillColor: Colors.white24,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            suffixIcon: IconButton(
              icon: const Icon(Icons.clear, color: Colors.white),
              onPressed: () => _searchController.clear(),
            ),
          ),
        )
            : Text('Kontak (${filteredList.length})', style: const TextStyle(fontWeight: FontWeight.bold)),
        elevation: 0,
        backgroundColor: Colors.blue[600],
        foregroundColor: Colors.white,
        leading: isSearching
            ? IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            _searchController.clear();
            setState(() => isSearching = false);
          },
        )
            : null,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => setState(() => isSearching = true),
          ),
          IconButton(icon: const Icon(Icons.refresh), onPressed: _refreshKontak),
        ],
      ),
      body: isLoading
          ? const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text('Memuat 22 kontak...', style: TextStyle(fontSize: 16)),
          ],
        ),
      )
          : filteredList.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off, size: 80, color: Colors.grey),
            const SizedBox(height: 16),
            Text(isSearching ? 'Tidak ditemukan' : 'Belum ada kontak', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: isSearching ? () => _searchController.clear() : _refreshKontak,
              child: Text(isSearching ? 'Hapus Filter' : 'Muat Ulang'),
            ),
          ],
        ),
      )
          : RefreshIndicator(
        onRefresh: _refreshKontak,
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: filteredList.length,
          itemBuilder: (context, index) {
            final kontak = filteredList[index];
            return KontakCard(
              nama: kontak['nama'],
              deskripsi: kontak['deskripsi'],
              icon: kontak['icon'],
              color: kontak['color'],
            );
          },
        ),
      ),
    );
  }
}