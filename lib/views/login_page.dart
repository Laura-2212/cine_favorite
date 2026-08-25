import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../models/user.dart';
import '../services/user_service.dart';
import 'home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController nameController =
      TextEditingController();

  final ImagePicker picker = ImagePicker();

  String? profileImage;

  bool loading = false;

  // =====================================
  // ESCOLHER FOTO
  // =====================================

  Future<void> pickImage() async {
    final XFile? image = await picker.pickImage(
      source: ImageSource.gallery,
    );

    if (image == null) {
      return;
    }

    setState(() {
      profileImage = image.path;
    });
  }

  // =====================================
  // ENTRAR
  // =====================================

  Future<void> login() async {
    final name = nameController.text.trim();

    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Digite seu nome!',
          ),
        ),
      );

      return;
    }

    setState(() {
      loading = true;
    });

    final user = User(
      name: name,
      profileImage: profileImage,
    );

    await UserService.saveUser(user);

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const HomePage(),
      ),
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  // =====================================
  // TELA
  // =====================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(25),
            child: Column(
              mainAxisAlignment:
                  MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.movie,
                  size: 80,
                ),

                const SizedBox(height: 20),

                const Text(
                  'CineFavorite',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  'Crie seu perfil',
                  style: TextStyle(
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 35),

                // FOTO
                GestureDetector(
                  onTap: pickImage,
                  child: CircleAvatar(
                    radius: 65,
                    backgroundColor:
                        Colors.grey.shade300,
                    backgroundImage:
                        profileImage != null
                            ? FileImage(
                                File(profileImage!),
                              )
                            : null,
                    child: profileImage == null
                        ? const Icon(
                            Icons.add_a_photo,
                            size: 40,
                          )
                        : null,
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  'Toque para escolher uma foto',
                ),

                const SizedBox(height: 30),

                // NOME
                TextField(
                  controller: nameController,
                  decoration:
                      const InputDecoration(
                    labelText: 'Seu nome',
                    hintText:
                        'Digite seu nome',
                    prefixIcon:
                        Icon(Icons.person),
                    border:
                        OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 20),

                // BOTÃO
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed:
                        loading ? null : login,
                    child: loading
                        ? const SizedBox(
                            width: 25,
                            height: 25,
                            child:
                                CircularProgressIndicator(
                              strokeWidth: 2,
                            ),
                          )
                        : const Text(
                            'ENTRAR',
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}