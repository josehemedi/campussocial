import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  final String userRole; // 'Etudiant', 'Professeur', 'Admin'
  final String userName;
  final String userHandle;

  const ProfileScreen({
    super.key,
    this.userRole = 'Etudiant',
    this.userName = 'Austin Martin',
    this.userHandle = '@austinmartin',
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            _buildHeader(),
            const SizedBox(height: 25),
            _buildDynamicBanner(),
            const SizedBox(height: 30),
            _buildActionList(),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // ================= HEADER =================

  Widget _buildHeader() {
    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 110,
              height: 110,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: _getRoleColor().withOpacity(0.3),
                  width: 2,
                ),
              ),
            ),
            const CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage('https://via.placeholder.com/150'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          userName,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        Text(
          userHandle,
          style: const TextStyle(color: Colors.lightBlue, fontSize: 14),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: _getRoleColor().withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            userRole,
            style: TextStyle(
              color: _getRoleColor(),
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ),
      ],
    );
  }

  // ================= BANNER =================

  Widget _buildDynamicBanner() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [_getRoleColor(), _getRoleColor().withOpacity(0.6)],
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            const CircleAvatar(
              backgroundColor: Colors.white24,
              child: Icon(Icons.star, color: Colors.white),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    userRole == 'Admin'
                        ? "Panel de Modération"
                        : "Explore Pro Membership",
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    userRole == 'Admin'
                        ? "Gérer les signalements"
                        : "Accès aux fonctionnalités spéciales",
                    style: const TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_outward, color: Colors.white),
          ],
        ),
      ),
    );
  }

  // ================= MENU =================

  Widget _buildActionList() {
    return Column(
      children: [
        _buildMenuItem(Icons.person_outline, "Edit Profile"),

        if (userRole == 'Etudiant' || userRole == 'Professeur')
          _buildMenuItem(
            Icons.folder_open_outlined,
            "Mes Documents & Archives",
          ),

        if (userRole == 'Admin' || userRole == 'Super Admin')
          _buildMenuItem(
            Icons.admin_panel_settings_outlined,
            "Gestion Utilisateurs",
          ),

        _buildMenuItem(Icons.lock_outline, "Payment & Security"),
        _buildMenuItem(Icons.help_outline, "Help & Support"),
      ],
    );
  }

  Widget _buildMenuItem(IconData icon, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: ListTile(
        tileColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        leading: Icon(icon, color: Colors.grey[600]),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
        trailing: const Icon(Icons.arrow_outward, size: 18, color: Colors.grey),
        onTap: () {
          // Action à implémenter plus tard
        },
      ),
    );
  }

  // ================= APPBAR =================

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.black),
        onPressed: () {
          Navigator.pop(context);
        },
      ),
      title: const Text(
        'Profile',
        style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
      ),
      actions: const [
        Padding(
          padding: EdgeInsets.only(right: 10),
          child: Icon(Icons.more_vert, color: Colors.black),
        ),
      ],
    );
  }

  // ================= BOTTOM NAV =================

  Widget _buildBottomNav() {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF1C1F26),
        borderRadius: BorderRadius.circular(35),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Icon(Icons.home_outlined, color: Colors.white54),
          Icon(Icons.calendar_month_outlined, color: Colors.white54),
          Icon(Icons.favorite_border, color: Colors.white54),
          Icon(Icons.person, color: Colors.white),
        ],
      ),
    );
  }

  // ================= ROLE COLOR =================

  Color _getRoleColor() {
    if (userRole == 'Admin') return Colors.redAccent;
    if (userRole == 'Professeur') return Colors.purple;
    return const Color(0xFF007BFF);
  }
}
