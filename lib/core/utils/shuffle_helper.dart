import 'dart:math';

class ShuffleHelper {
  ShuffleHelper._();

  static List<T> shuffleList<T>(List<T> list) {
    final random = Random();
    final shuffled = List<T>.from(list);

    for (int i = shuffled.length - 1; i > 0; i--) {
      int j = random.nextInt(i + 1);
      final temp = shuffled[i];
      shuffled[i] = shuffled[j];
      shuffled[j] = temp;
    }

    return shuffled;
  }
}