import 'package:flutter/material.dart';

class ProfileChangeDialog extends StatefulWidget {
  // Adicionamos os parâmetros para receber os dados iniciais
  final String initialName;
  final String initialAvatar;
  final Function(String, String) onSave;

  ProfileChangeDialog({
    required this.onSave,
    required this.initialName,
    required this.initialAvatar,
  });

  @override
  _ProfileChangeDialogState createState() => _ProfileChangeDialogState();
}

class _ProfileChangeDialogState extends State<ProfileChangeDialog> {
  // Variáveis de estado para o diálogo
  late String newName;
  late String newAvatarPath;
  late TextEditingController _nameController;

  @override
  void initState() {
    super.initState();
    // Inicializamos o estado com os valores recebidos do widget
    newName = widget.initialName;
    newAvatarPath = widget.initialAvatar;
    // O controller do TextField é inicializado com o nome atual
    _nameController = TextEditingController(text: newName);
  }

  @override
  void dispose() {
    // É importante fazer o dispose do controller para liberar memória
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              // Usamos o controller para gerenciar o estado do TextField
              controller: _nameController,
              onChanged: (value) {
                newName = value;
              },
              decoration: InputDecoration(labelText: 'Nome do Usuário'),
            ),
            SizedBox(height: 10),
            Text("Escolha um Avatar:"),
            SizedBox(height: 10),
            GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                childAspectRatio: 1,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: 18,
              itemBuilder: (context, index) {
                String avatar = 'assets/perfil/${index + 1}.png';
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      newAvatarPath = avatar;
                    });
                  },
                  child: CircleAvatar(
                    radius: 30,
                    backgroundImage: AssetImage(avatar),
                    // Lógica para destacar o avatar selecionado
                    backgroundColor: newAvatarPath == avatar
                        ? Colors.blueAccent.withOpacity(0.7)
                        : Colors.transparent,
                    child: newAvatarPath == avatar
                        ? Icon(Icons.check, color: Colors.white, size: 30)
                        : null,
                  ),
                );
              },
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                // Passamos o nome atual do controller ao salvar
                widget.onSave(_nameController.text, newAvatarPath);
              },
              child: Text("Salvar"),
            ),
          ],
        ),
      ),
    );
  }
}