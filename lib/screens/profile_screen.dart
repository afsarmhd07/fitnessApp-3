import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final Color accent = const Color(0xFFB8FF00);

  // User data
  String name = "mohamed afsar";
  int age = 22;
  String height = "180 cm";
  String weight = "55 kg";
  String goal = "Build Muscle";
  String imageUrl =
      "https://img.freepik.com/free-photo/portrait-handsome-young-man-smiling-standing-grey-wall_176420-12011.jpg";

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // ---------------- TOP RIGHT ICON BUTTONS ----------------
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              IconButton(
                icon: const Icon(Icons.info_outline, color: Colors.white),
                onPressed: _openAbout,
              ),
              IconButton(
                icon: const Icon(Icons.settings, color: Colors.white),
                onPressed: _openSettings,
              ),
            ],
          ),

          const SizedBox(height: 10),

          // ---------------- PROFILE IMAGE ----------------
          Center(
            child: CircleAvatar(
              radius: 60,
              backgroundImage: NetworkImage(imageUrl),
            ),
          ),

          const SizedBox(height: 15),

          // NAME
          Center(
            child: Text(
              name,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),

          const SizedBox(height: 5),

          const Center(
            child: Text(
              "Fitness Enthusiast",
              style: TextStyle(color: Colors.white70),
            ),
          ),

          const SizedBox(height: 25),

          _buildProfileInfo("Age", "$age"),
          _buildProfileInfo("Height", height),
          _buildProfileInfo("Weight", weight),
          _buildProfileInfo("Goal", goal),

          const SizedBox(height: 30),

          // ---------------- SETTINGS TILE ----------------
          _settingsTile(
            icon: Icons.settings,
            title: "Settings",
            onTap: _openSettings,
          ),

          // ---------------- ABOUT TILE ----------------
          _settingsTile(
            icon: Icons.info_outline,
            title: "About",
            onTap: _openAbout,
          ),

          const SizedBox(height: 25),

          // ---------------- EDIT PROFILE BUTTON ----------------
          Center(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: accent,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(
                    horizontal: 40, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              onPressed: _editProfile,
              child: const Text("Edit Profile"),
            ),
          ),

          const SizedBox(height: 20),

          // ---------------- LOGOUT ----------------
          Center(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                    horizontal: 40, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              onPressed: _logoutUser,
              child: const Text("Logout"),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------- PROFILE INFO BOX ----------------
  Widget _buildProfileInfo(String label, String value) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: const TextStyle(color: Colors.white70, fontSize: 16)),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  // ---------------- SETTINGS / ABOUT TILE ----------------
  Widget _settingsTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(top: 15),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        leading: Icon(icon, color: accent),
        title: Text(title, style: const TextStyle(color: Colors.white)),
        trailing: const Icon(Icons.arrow_forward_ios,
            color: Colors.white54, size: 16),
        onTap: onTap,
      ),
    );
  }

  // ---------------- SETTINGS POPUP ----------------
  void _openSettings() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.grey[900],
        title: const Text("Settings", style: TextStyle(color: Colors.white)),
        content: const Text(
          "Settings page coming soon...",
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK", style: TextStyle(color: Colors.white70)),
          ),
        ],
      ),
    );
  }

  // ---------------- ABOUT POPUP ----------------
  void _openAbout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.grey[900],
        title: const Text("About", style: TextStyle(color: Colors.white)),
        content: const Text(
          "Fitness App v1.0\n\nDeveloped by Mohamed Afsar.\nTrack your fitness progress and stay motivated!",
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child:
                const Text("Close", style: TextStyle(color: Colors.white70)),
          ),
        ],
      ),
    );
  }

  // ---------------- EDIT PROFILE POPUP ----------------
  void _editProfile() {
    final nameController = TextEditingController(text: name);
    final ageController = TextEditingController(text: age.toString());
    final heightController = TextEditingController(text: height);
    final weightController = TextEditingController(text: weight);
    final goalController = TextEditingController(text: goal);
    final imageController = TextEditingController(text: imageUrl);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.grey[900],
        title: const Text("Edit Profile", style: TextStyle(color: Colors.white)),
        content: SingleChildScrollView(
          child: Column(
            children: [
              _inputField("Name", nameController),
              _inputField("Age", ageController,
                  type: TextInputType.number),
              _inputField("Height", heightController),
              _inputField("Weight", weightController),
              _inputField("Goal", goalController),
              _inputField("Profile Image URL", imageController),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child:
                const Text("Cancel", style: TextStyle(color: Colors.white70)),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                name = nameController.text;
                age = int.tryParse(ageController.text) ?? age;
                height = heightController.text;
                weight = weightController.text;
                goal = goalController.text;
                imageUrl = imageController.text;
              });
              Navigator.pop(context);
            },
            child: Text("Save", style: TextStyle(color: accent)),
          ),
        ],
      ),
    );
  }

  // ---------------- INPUT FIELD ----------------
  Widget _inputField(String label, TextEditingController controller,
      {TextInputType type = TextInputType.text}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        keyboardType: type,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.white70),
          enabledBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: Colors.white24),
          ),
          focusedBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: Colors.white),
          ),
        ),
      ),
    );
  }

  // ---------------- LOGOUT ----------------
  void _logoutUser() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.grey[900],
        title: const Text("Logout", style: TextStyle(color: Colors.white)),
        content: const Text(
          "Are you sure you want to logout?",
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child:
                const Text("Cancel", style: TextStyle(color: Colors.white70)),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Logged out successfully"),
                ),
              );
            },
            child: const Text("Logout",
                style: TextStyle(color: Colors.redAccent)),
          ),
        ],
      ),
    );
  }
}
