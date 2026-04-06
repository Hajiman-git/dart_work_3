import 'dart:io';
import 'dart:math';
import'package:characters/characters.dart';

void main(List<String> arguments) {

  while(true){

      final moods = [
      {'emoji': '😊', 'name': 'радостный', 'energy': 8},
      {'emoji': '😎', 'name': 'уверенный', 'energy': 9},
      {'emoji': '🤔', 'name': 'задумчивый', 'energy': 5},
      {'emoji': '🥱', 'name': 'сонный', 'energy': 4},
      {'emoji': '😭', 'name': 'настроение преподавателя МПТ', 'energy': 2},
      {'emoji': '😢', 'name': 'грустный', 'energy': 3},
      {'emoji': '😍', 'name': 'влюбленный', 'energy': 10},
      {'emoji': '💜', 'name': 'одинокий', 'energy': 0},
    ];

    print("ГЕНЕРАТОР НАСТРОЕНИЯ");
    print(" ");
    print('ВВЕДИТЕ ВАШЕ ИМЯ ИЛИ ВВЕДИТЕ 0 для выхода из программы');
    stdout.write("Введите: ");

    String name = (stdin.readLineSync() ?? 'Пользователь');

    if(name == "0"){
      print("ПРОГРАММА ЗАКРЫТА");
      exit(0); 

    }
    var myMood = getMyMood(moods, name);

    if(name.toLowerCase() == "hajiman"){

        print("Привет $name ${myMood['emoji']}, ну и день, да? Ты опять: ${myMood['emoji']} ${myMood['name']}, твоя энергия снова: ${myMood['energy']}");
        print("she can fix thet");
        return;
    }

    print("\nПривет, $name! Твое настроение: ${myMood['emoji']} ${myMood['name']} (энергия: ${myMood['energy']}/10)");
    print("Юникод вашего эмодзи: ");
    print("\nU+${myMood['emoji']!.runes.first.toRadixString(16).toUpperCase()}\n");


    next();

  }



}

void next(){
  while(true){

    print("ХОТИТЕ ПРОВЕСТИ АНАЛИЗ СТРОКИ? ");
    stdout.write("Введите yes/no :");

    String next = (stdin.readLineSync() ?? 'no');

    if(next.toLowerCase() == 'no'){

      print("ХОТИТЕ ПРОДОЛЖИТЬ?");
      String next = (stdin.readLineSync() ?? 'no');
      if(next.toLowerCase() == 'no'){
        print("ПРОГРАММА ЗАКРЫТА");
        exit(0); 
      }
      else if(next.toLowerCase() == 'yes'){
        emoji();
        return;
      }
      else{
        print("Введено не корректное значение");
      }

    }
    else if(next.toLowerCase() == 'yes'){
      emoji();
      return;
    }
    else{
      print("Введено не корректное значение");
    }

  }
  
}

void emoji(){
  stdout.write("Введите эмодзи: ");
 String emji = (stdin.readLineSync() ?? '💜');
 print("Анализ строки: $emji");
 print("16-битных единиц: ${emji.codeUnits.length}");
 print("Кодовых точек: ${emji.runes.length}");
 print("Реальных символов: ${emji.characters.length}");

 print("Подробный вывод:");

 int i = 1;

  print("\nПодробный вывод юникода:");
  int ind = 1;
  for (int rune in emji.runes) {
    String char = String.fromCharCode(rune);
    String code = rune.toRadixString(16).toUpperCase().padLeft(4, '0');
    
    if (rune == 0x200D) {
      print("Символ $ind: → U+$code (Zero Width Joiner)");

    }
    else {
      print("Символ $ind: $char → U+$code");

    }
    ind++;
  }
  
  print("\nСпасибо, приходите снова!");
 


}

Map<String, dynamic> getMyMood(List<Map<String, dynamic>> moods, String name){
  final random = Random();

  if(name.toLowerCase() == "hajiman"){
    return moods[7];
  }
 return moods[random.nextInt(moods.length - 1)];

}