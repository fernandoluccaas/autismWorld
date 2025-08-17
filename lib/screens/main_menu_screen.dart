import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/profile_provider.dart';
import '../widgets/profile_change_dialog.dart';

class MainMenu extends StatefulWidget {
  @override
  _MainMenuState createState() => _MainMenuState();
}

class _MainMenuState extends State<MainMenu> with SingleTickerProviderStateMixin {
  // REMOVEMOS AS VARIÁVEIS DE ESTADO LOCAIS
  // String avatarPath = 'assets/perfil/1.png';
  // String userName = 'Nome do Usuário';

  late AnimationController _controller;
  late Animation<Color?> _colorAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..repeat(reverse: true);

    _colorAnimation = ColorTween(
      begin: Colors.blue,
      end: Colors.pink,
    ).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // MÉTODO ATUALIZADO PARA USAR O PROVIDER
  void _changeProfile() {
    // Usamos context.read para obter o provider uma única vez, sem ouvir por atualizações.
    final profileProvider = context.read<ProfileProvider>();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Alterar Perfil"),
          content: ProfileChangeDialog(
            // Passamos os dados atuais do provider para o diálogo
            initialName: profileProvider.userName,
            initialAvatar: profileProvider.avatarPath,
            // A função onSave agora chama o método do provider para salvar as alterações
            onSave: (newName, newAvatar) {
              profileProvider.changeProfile(newName, newAvatar);
              Navigator.of(context).pop();
            },
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // AQUI USAMOS O PROVIDER PARA OBTER OS DADOS E OUVIR POR MUDANÇAS
    final profileProvider = context.watch<ProfileProvider>();

    return Scaffold(
      body: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      _colorAnimation.value!.withOpacity(0.4),
                      Colors.yellow.withOpacity(0.4),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ),
              Opacity(
                opacity: 1.0,
                child: Image.asset(
                  'assets/back2.png',
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: double.infinity,
                ),
              ),
              Center(
                child: Container(
                  constraints: BoxConstraints(maxWidth: 400),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Stack(
                        alignment: Alignment.topRight,
                        children: [
                          Column(
                            children: [
                              Image.asset('assets/logo1.png', width: 180, height: 180),
                              SizedBox(height: 0),
                              CircleAvatar(
                                radius: 50,
                                // DADO VINDO DO PROVIDER
                                backgroundImage: AssetImage(profileProvider.avatarPath),
                              ),
                              SizedBox(height: 5),
                              Text(
                                // DADO VINDO DO PROVIDER
                                profileProvider.userName,
                                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black),
                              ),
                              SizedBox(height: 20),
                            ],
                          ),
                          Positioned(
                            top: 155,
                            right: 10,
                            child: IconButton(
                              icon: Icon(Icons.edit, size: 30),
                              onPressed: _changeProfile,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      _buildAnimatedBanner(
                        color: Color.fromARGB(255, 163, 33, 26),
                        image: 'assets/quebra_cabeca.png',
                        onTap: () => Navigator.pushNamed(context, '/puzzle'),
                        label: "Quebra-cabeça",
                      ),
                      SizedBox(height: 10),
                      _buildAnimatedBanner(
                        color: Color.fromARGB(255, 187, 170, 21),
                        image: 'assets/jogo_memoria.png',
                        onTap: () => Navigator.pushNamed(context, '/memory'),
                        label: "Jogo Memória",
                      ),
                      SizedBox(height: 10),
                      _buildAnimatedBanner(
                        color: Color.fromARGB(255, 119, 40, 216),
                        image: 'assets/forca.png',
                        onTap: () => Navigator.pushNamed(context, '/hangman'),
                        label: "Jogo da Forca",
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildAnimatedBanner({
    required Color color,
    required String image,
    required VoidCallback onTap,
    required String label,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        width: 250,
        height: 120,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              offset: Offset(0, 4),
              blurRadius: 8,
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(image, fit: BoxFit.cover, width: 100, height: 120),
            ),
            SizedBox(width: 10),
            Expanded(
              child: Text(
                label,
                style: TextStyle(fontSize: 18, color: Colors.white),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}