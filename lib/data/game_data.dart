// lib/data/game_data.dart

import 'dart:math';

class HangmanData {
  static final Map<int, List<String>> _wordsByLevel = {
    1: ["gato", "cachorro", "peixe", "hamster", "coelho"],
    2: ["leao", "girafa", "tigre", "zebra", "onca"],
    3: ["galinha", "vaca", "cavalo", "porco", "cabra", "ovelha"],
    4: ["carro", "moto", "aviao", "helicoptero", "navio"],
    5: ["vermelho", "azul", "amarelo", "verde", "rosa", "laranja"],
    6: ["medico", "policial", "professor", "motorista", "pintor"],
    7: ["futebol", "volei", "nataçao", "ginastica", "basquete", "handebol"],
    8: ["lapis", "caderno", "caneta", "quadro", "tesoura", "borracha"],
    9: ["fogao", "panela", "louca", "talher", "geladeira"],
  };

  static final List<String> _themes = [
    "Animais Domésticos", "Animais Silvestres", "Animais da Fazenda",
    "Veículos", "Cores", "Profissões", "Esportes",
    "Objetos da Escola", "Objetos de Cozinha",
  ];

  static String getWordForLevel(int level) {
    if (_wordsByLevel.containsKey(level)) {
      final words = _wordsByLevel[level]!;
      final random = Random();
      return words[random.nextInt(words.length)];
    }
    return "flutter"; // Palavra padrão caso o nível não exista
  }

  static String getThemeForLevel(int level) {
    if (level > 0 && level <= _themes.length) {
      return _themes[level - 1];
    }
    return "Tema Padrão"; // Tema padrão caso o nível não exista
  }
}