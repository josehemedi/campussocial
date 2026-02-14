import 'package:flutter/material.dart';

// ================= ENUM ADAPTÉ =================
enum UserRole { Etudiant, Professeur, Administration }

UserRole parseRole(String role) {
  switch (role) {
    case 'Etudiant':
      return UserRole.Etudiant;
    case 'Professeur':
      return UserRole.Professeur;
    case 'Administration':
      return UserRole.Administration;
    default:
      return UserRole.Etudiant;
  }
}

// ================= HOMESCREEN =================
class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.userRole,
    required this.userName,
    required this.userSMS,
  });

  final String userRole;
  final String userName;
  final String userSMS;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  late UserRole role;

  @override
  void initState() {
    super.initState();
    role = parseRole(widget.userRole);
  }

  final Color primaryPurple = const Color(0xFF7B61FF);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        centerTitle: true,
        title: const Text(
          "Accueil",
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.settings),
          color: Colors.black87,
          onPressed: () {},
        ),
      ),
      body: _buildBody(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: primaryPurple,
        unselectedItemColor: Colors.grey,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Accueil"),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: "Messages"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profil"),
        ],
      ),
    );
  }

  Widget _buildBody() {
    switch (_selectedIndex) {
      case 0:
        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                _buildProfileCard(),
                const SizedBox(height: 20),
                _buildSectionHeader("Action requise"),
                const SizedBox(height: 10),
                ..._buildActionList(),
                const SizedBox(height: 20),
                _buildSectionHeader("Galerie", seeAll: true),
                const SizedBox(height: 10),
                _buildGallery(),
              ],
            ),
          ),
        );
      case 1:
        return const Center(child: Text("Messages"));
      case 2:
        return const Center(child: Text("Profil"));
      default:
        return const SizedBox.shrink();
    }
  }

  // ================= PROFILE CARD =================
  Widget _buildProfileCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: primaryPurple,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          const CircleAvatar(
            radius: 40,
            backgroundImage: NetworkImage("https://via.placeholder.com/150"),
          ),
          const SizedBox(height: 10),
          Text(
            widget.userName,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            "SMS: ${widget.userSMS}",
            style: const TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: _buildStatCards(),
          ),
        ],
      ),
    );
  }

  // ================= ACTION LIST =================
  List<Widget> _buildActionList() {
    switch (role) {
      case UserRole.Etudiant:
        return [_buildActionCard("Soumettre devoir", "Math 101 est dû", "2h")];
      case UserRole.Professeur:
        return [_buildActionCard("Valider les posts", "Nouveaux posts", "1h")];
      case UserRole.Administration:
        return [_buildActionCard("Approuver annonces", "En attente", "30m")];
    }
  }

  Widget _buildActionCard(String title, String desc, String time) {
    return Container(
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: Colors.green),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(desc, style: const TextStyle(color: Colors.grey)),
              ],
            ),
          ),
          Text(time, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  // ================= GALLERY =================
  Widget _buildGallery() {
    return SizedBox(
      height: 140,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: List.generate(5, (index) => _buildGalleryCard()),
      ),
    );
  }

  Widget _buildGalleryCard() {
    return Container(
      width: 120,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        image: const DecorationImage(
          image: NetworkImage("https://via.placeholder.com/120"),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  // ================= STATS =================
  List<Widget> _buildStatCards() {
    switch (role) {
      case UserRole.Etudiant:
        return [_buildStatCard("5", "Crédits"), _buildStatCard("3", "Devoirs")];
      case UserRole.Professeur:
        return [
          _buildStatCard("4", "Corrections"),
          _buildStatCard("2", "Posts"),
        ];
      case UserRole.Administration:
        return [
          _buildStatCard("2", "Approbations"),
          _buildStatCard("15", "Inscrits"),
        ];
    }
  }

  Widget _buildStatCard(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(label, style: const TextStyle(color: Colors.white70)),
      ],
    );
  }

  // ================= HEADER =================
  Widget _buildSectionHeader(String title, {bool seeAll = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        if (seeAll)
          const Text("Voir tout", style: TextStyle(color: Colors.purple)),
      ],
    );
  }
}
