import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const GithubApp());
}

class GithubApp extends StatelessWidget {
  const GithubApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF020617),
        fontFamily: 'Roboto',
      ),
      home: const GithubAssignment(),
    );
  }
}

/* ================= MAIN SCREEN ================= */

class GithubAssignment extends StatefulWidget {
  const GithubAssignment({super.key});

  @override
  State<GithubAssignment> createState() => _GithubAssignmentState();
}

class _GithubAssignmentState extends State<GithubAssignment> {
  String avatar = "";
  String username = "";
  List followers = [];
  List following = [];
  List repos = [];

  final TextEditingController _controller = TextEditingController();

  Future<void> fetchUser(String user) async {
    try {
      final profileRes =
          await http.get(Uri.parse("https://api.github.com/users/$user"));

      if (profileRes.statusCode != 200) return;

      final profile = jsonDecode(profileRes.body);

      final followersRes = await http.get(Uri.parse(profile['followers_url']));
      final followingRes = await http
          .get(Uri.parse("https://api.github.com/users/$user/following"));
      final reposRes = await http.get(Uri.parse(profile['repos_url']));

      setState(() {
        avatar = profile['avatar_url'];
        username = profile['login'];
        followers = jsonDecode(followersRes.body);
        following = jsonDecode(followingRes.body);
        repos = jsonDecode(reposRes.body);
      });
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("GitHub Explorer"),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF020617),
              Color(0xFF0F172A),
              Color(0xFF020617),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _searchBar(),
              const SizedBox(height: 30),
              _profileCard(),
            ],
          ),
        ),
      ),
    );
  }

  /* = UI WIDGETS =*/

  Widget _searchBar() {
    return Container(
      height: 55,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white12),
      ),
      child: Row(
        children: [
          const Icon(Icons.search, color: Colors.white54),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: _controller,
              onSubmitted: fetchUser,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                hintText: "Search GitHub username",
                hintStyle: TextStyle(color: Colors.white38),
                border: InputBorder.none,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _profileCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.06),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 45,
            backgroundImage: avatar.isNotEmpty ? NetworkImage(avatar) : null,
            child: avatar.isEmpty
                ? const Icon(Icons.person, size: 40)
                : null,
          ),
          const SizedBox(height: 16),
          Text(
            username.isEmpty ? "No user loaded" : username,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _statCard("Followers", followers.length,
                  () => _openUsers("Followers", followers)),
              _statCard("Following", following.length,
                  () => _openUsers("Following", following)),
              _statCard("Repos", repos.length, _openRepos),
            ],
          )
        ],
      ),
    );
  }

  Widget _statCard(String label, int value, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: 90,
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.08),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white12),
        ),
        child: Column(
          children: [
            Text(
              value.toString(),
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF38BDF8),
              ),
            ),
            const SizedBox(height: 6),
            Text(label, style: const TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }

  /* ================= NAVIGATION ================= */

  void _openUsers(String title, List users) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => UsersScreen(title: title, users: users),
      ),
    );
  }

  void _openRepos() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ReposScreen(repos: repos),
      ),
    );
  }
}

/* ================= USERS SCREEN ================= */

class UsersScreen extends StatelessWidget {
  final String title;
  final List users;

  const UsersScreen({super.key, required this.title, required this.users});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: ListView.builder(
        itemCount: users.length,
        itemBuilder: (_, i) {
          final u = users[i];
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              leading: CircleAvatar(
                backgroundImage: NetworkImage(u['avatar_url']),
              ),
              title: Text(u['login']),
            ),
          );
        },
      ),
    );
  }
}

/* ================= REPOS SCREEN ================= */

class ReposScreen extends StatelessWidget {
  final List repos;

  const ReposScreen({super.key, required this.repos});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Repositories")),
      body: ListView.builder(
        itemCount: repos.length,
        itemBuilder: (_, i) {
          final r = repos[i];
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              title: Text(r['name']),
              subtitle: Text(
                r['description'] ?? "No description",
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: const Icon(Icons.code),
            ),
          );
        },
      ),
    );
  }
}