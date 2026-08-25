import 'dart:io';

import 'package:flutter/material.dart';

import '../models/user.dart';
import '../services/user_service.dart';

import 'search_page.dart';
import 'favorites_page.dart';
import 'login_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentIndex = 0;

  User? user;

  // Páginas principais
  final List<Widget> pages = const [
    SearchPage(),
    FavoritesPage(),
  ];

  @override
  void initState() {
    super.initState();
    loadUser();
  }

  // ==========================================
  // CARREGAR USUÁRIO
  // ==========================================

  Future<void> loadUser() async {
    final savedUser = await UserService.getUser();

    if (!mounted) return;

    setState(() {
      user = savedUser;
    });
  }

  // ==========================================
  // SAIR DA CONTA
  // ==========================================

  Future<void> logout() async {
    await UserService.logout();

    if (!mounted) return;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (context) => const LoginPage(),
      ),
      (route) => false,
    );
  }

  // ==========================================
  // MENU DO USUÁRIO
  // ==========================================

  void showUserMenu() {
    if (user == null) return;

    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // FOTO
                CircleAvatar(
                  radius: 45,
                  backgroundImage:
                      user!.profileImage != null
                          ? FileImage(
                              File(user!.profileImage!),
                            )
                          : null,
                  child: user!.profileImage == null
                      ? const Icon(
                          Icons.person,
                          size: 45,
                        )
                      : null,
                ),

                const SizedBox(height: 12),

                // NOME
                Text(
                  user!.name,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                // SAIR
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pop(context);
                      logout();
                    },
                    icon: const Icon(
                      Icons.logout,
                    ),
                    label: const Text(
                      'Sair da conta',
                    ),
                  ),
                ),

                const SizedBox(height: 10),
              ],
            ),
          ),
        );
      },
    );
  }

  // ==========================================
  // INTERFACE
  // ==========================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ======================================
      // APP BAR
      // ======================================

      appBar: AppBar(
        title: Text(
          currentIndex == 0
              ? '🎬 CineFavorite'
              : '❤️ Favoritos',
        ),

        actions: [
          if (user != null)
            Padding(
              padding: const EdgeInsets.only(
                right: 10,
              ),
              child: GestureDetector(
                onTap: showUserMenu,
                child: CircleAvatar(
                  radius: 20,

                  backgroundImage:
                      user!.profileImage != null
                          ? FileImage(
                              File(
                                user!.profileImage!,
                              ),
                            )
                          : null,

                  child:
                      user!.profileImage == null
                          ? const Icon(
                              Icons.person,
                            )
                          : null,
                ),
              ),
            ),
        ],
      ),

      // ======================================
      // PÁGINA
      // ======================================

      body: pages[currentIndex],

      // ======================================
      // MENU INFERIOR
      // ======================================

      bottomNavigationBar:
          BottomNavigationBar(
        currentIndex: currentIndex,

        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },

        items: const [
          BottomNavigationBarItem(
            icon: Icon(
              Icons.search,
            ),
            label: 'Buscar',
          ),

          BottomNavigationBarItem(
            icon: Icon(
              Icons.favorite,
            ),
            label: 'Favoritos',
          ),
        ],
      ),
    );
  }
}