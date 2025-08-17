import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileProvider extends ChangeNotifier {
  String _userName = 'Jogador';
  String _avatarPath = 'assets/perfil/1.png';

  String get userName => _userName;
  String get avatarPath => _avatarPath;

  ProfileProvider() {
    loadProfile(); // Carrega o perfil assim que o provider é criado
  }

  // Carrega os dados salvos no dispositivo
  Future<void> loadProfile() async {
    final prefs = await SharedPreferences.getInstance();
    _userName = prefs.getString('userName') ?? 'Jogador';
    _avatarPath = prefs.getString('avatarPath') ?? 'assets/perfil/1.png';
    notifyListeners(); // Notifica a UI que os dados foram carregados
  }

  // Altera o perfil e salva os novos dados
  Future<void> changeProfile(String newName, String newAvatar) async {
    _userName = newName;
    _avatarPath = newAvatar;
    
    // Salva os novos dados no dispositivo
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('userName', newName);
    await prefs.setString('avatarPath', newAvatar);
    
    notifyListeners(); // Notifica a UI que os dados mudaram
  }
}