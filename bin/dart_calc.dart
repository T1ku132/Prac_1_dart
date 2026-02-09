import 'dart:io';
import 'dart:math';

void main() {
  stdout.write('Введите первое значение: ');
  String a = stdin.readLineSync()!.trim();

  stdout.write('Выберите операцию (+, -, *, /, ~/ , %, pow, ==, !=, >, <, >=, <=, &&, ||, !): ');
  String operation = stdin.readLineSync()!.trim();

  if (operation == '!') {
    bool res = inBool(a);
    print('Результат: ${!res}');
    return;
  }

  print('Введите второе значение: ');
  String b = stdin.readLineSync()!.trim();

  if (operation == '&&' || operation == '||') {
    bool c = inBool(a);
    bool d = inBool(b);

    switch (operation) {
      case '&&':
        print('Результат: ${c && d}');
        break;
      case '||':
        print('Результат: ${c || d}');
        break;
    }
    return;
  }

  double c = double.parse(a);
  double d = double.parse(b);

  switch (operation) {
    case '+':
      print('Результат: ${c + d}');
      break;
    case '-':
      print('Результат: ${c - d}');
      break;
    case '*':
      print('Результат: ${c * d}');
      break;
    case '/':
      if (b == 0) {
        print('деление на ноль!');
      } else {
        print('Результат: ${c / d}');
      }
      break;
    case '~/':
      if (b == 0) {
        print('деление на ноль!');
      } else {
        print('Результат: ${c ~/ d}');
      }
      break;
    case '%':
      if (b == 0) {
        print('деление на ноль!');
      } else {
        print('Результат: ${c % d}');
      }
      break;
    case 'pow':
      print('Результат: ${pow(c, d)}');
      break;
    case '==':
      print('Результат: ${c == d}');
      break;
    case '!=':
      print('Результат: ${c != d}');
      break;
    case '>':
      print('Результат: ${c > d}');
      break;
    case '<':
      print('Результат: ${c < d}');
      break;
    case '>=':
      print('Результат: ${c >= d}');
      break;
    case '<=':
      print('Результат: ${c <= d}');
      break;
    default:
      print('В следующий раз введите опреацию из списка. Ваша операция: $operation');
  }
}

bool inBool(String s) {
  s = s.toLowerCase().trim();
  return s == 'true' || s == '1' || s == 'да' || s == 'д';
}