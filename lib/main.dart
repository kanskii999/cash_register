import 'dart:io';

void main() {
  const double loyaltyDiscountRate = 0.1;
  const double standartDiscountRate = 0.05;
  const double standartDiscountTreshold = 5000;
  const additivePrice = 150;
  const mediumSizeExtra = 100;
  const largeSizeExtra = 200;

  String name = 'Кайрат';
  Map<String, int> coffeeMenu = {
    '0) Американо': 900,
    '1) Капучино': 1100,
    '2) Латте': 1150,
    '3) Эспрессо': 800,
  };
  Map<String, int> foodMenu = {
    '0) Круассан с шоколадом': 850,
    '1) Чизкейк': 1350,
    '2) Сэндвич с курицей': 1450,
    '3) Шоколадный маффин': 500,
    '4) Ванильный эклер': 700,
  };
  List<String> additives = [
    '0) без добавок',
    '1) карамель',
    '2) миндальное молоко',
    '3) сироп',
  ];
  bool loyalty = false;

  double totalSum = 0;
  String receipt = '';
  int orderNumber = 0;
  String discount = '';
  String paymentMethod1 = '';

  print('Здравствуйте!');
  while (true) {
    while (true) {
      int cupPrice = 0;
      String drinkName = '';
      String sizeName = '';
      String additivesName = '';
      int foodPrice = 0;
      String foodName = '';

      print('Что желаете?\n');
      coffeeMenu.forEach((drink, price) {
        print('$drink - $price тенге');
      });

      int drinkChoice = int.parse(stdin.readLineSync()!);

      if (drinkChoice < 0 || drinkChoice >= coffeeMenu.length) {
        continue;
      }
      String selectedKey = coffeeMenu.keys.toList()[drinkChoice];
      cupPrice += coffeeMenu[selectedKey]!;
      drinkName = selectedKey.substring(3);
      print(drinkName);
      print(cupPrice);

      print('Какой размер кофе вам нужен?\n');
      print(
        '0) S, 1) M (+$mediumSizeExtra тенге), 2) L (+$largeSizeExtra тенге)',
      );
      int sizeChoice = int.parse(stdin.readLineSync()!);

      if (sizeChoice == 0) {
        cupPrice += 0;
        sizeName = 'S';
      } else if (sizeChoice == 1) {
        cupPrice += mediumSizeExtra;
        sizeName = 'M';
      } else if (sizeChoice == 2) {
        cupPrice += largeSizeExtra;
        sizeName = 'L';
      }
      print(cupPrice);

      print('Не желаете добавить что-нибудь в кофе?\n');
      print(additives.first);
      additives.where((item) => !item.startsWith('0)')).forEach((item) {
        print('$item - $additivePrice тенге');
      });

      int additiveChoice = int.parse(stdin.readLineSync()!);

      if (additiveChoice >= 0 && additiveChoice < additives.length) {
        additivesName = additives[additiveChoice].substring(3);
        if (additiveChoice != 0) {
          cupPrice += additivePrice;
        }
      }

      print(cupPrice);

      print('Сколько стаканов вы хотите?');
      int quantityChoice = int.parse(stdin.readLineSync()!);

      int positionSum = multiply(cupPrice, quantityChoice);
      totalSum += positionSum;
      receipt +=
          '$drinkName ($sizeName, $additivesName) x $quantityChoice шт. = $positionSum тг.\n';
      print(totalSum);

      print('Не желаете чего-нибудь перекусить? (y/n)');
      String? wantFood = stdin.readLineSync();
      if (wantFood?.toLowerCase() == 'y') {
        while (true) {
          foodMenu.forEach((food, price) {
            print('$food - $price тенге');
          });
          int foodChoice = int.parse(stdin.readLineSync()!);
          if (foodChoice >= 0 && foodChoice < foodMenu.length) {
            String selectedFood = foodMenu.keys.toList()[foodChoice];
            foodPrice = foodMenu[selectedFood]!;
            foodName = selectedFood.substring(3);
          } else {
            continue;
          }

          print('Сколько штук вы желаете?');
          int foodQuantity = int.parse(stdin.readLineSync()!);
          int foodSum = multiply(foodPrice, foodQuantity);
          totalSum += foodSum;
          receipt += '$foodName x $foodQuantity шт. = $foodSum тг.\n';

          print('Что-нибудь еще из еды? (y/n)');
          String? answerFood = stdin.readLineSync();
          if (answerFood?.toLowerCase() != 'y') {
            break;
          }
        }
      }

      print('Еще что-нибудь желаете? (y/n)');
      String? answer1 = stdin.readLineSync();
      if (answer1?.toLowerCase() != 'y') {
        break;
      }
    }

    print('У вас есть дисконтная карта?');
    String? answer2 = stdin.readLineSync();

    if (answer2?.toLowerCase() == 'y') {
      totalSum -= loyaltyDiscountRate * totalSum;
      loyalty = true;
      discount = 'Ваша скидка ${(loyaltyDiscountRate * 100).round()}%';
      print(receipt);
      print('Итоговая сумма к оплате $totalSum тенге');
    } else if (totalSum >= standartDiscountTreshold) {
      totalSum -= standartDiscountRate * totalSum;
      discount = 'Ваша скидка ${(standartDiscountRate * 100).round()}%';
      print(receipt);
      print('Итоговая сумма к оплате $totalSum тенге');
    } else {
      print(receipt);
      discount = 'Без скидки';
      print('Итоговая сумма к оплате $totalSum тенге');
    }

    int cash = 0;
    int returnCash = 0;

    print('Оплачивать будете банковской картой ?');
    String? paymentMethod = stdin.readLineSync();
    switch (paymentMethod) {
      case 'Y' || 'y':
        paymentMethod1 = 'Оплата банковской картой';
        print('Ваша сумма к оплате равна $totalSum');
      case 'N' || 'n':
        print('Внесите ваши наличные купюры');
        while (true) {
          cash += int.parse(stdin.readLineSync()!);
          if (cash < totalSum) {
            print('Внесенной суммы недостаточно. Пожалуйста, добавьте купюры или выберите оплату картой.');
          } else if (cash >= totalSum) {
            returnCash = cash - totalSum.round();
            paymentMethod1 = 'Оплата наличными\nВнесенная сумма: $cash тенге\nВаша сдача: $returnCash тенге';
            break;
          }
        }
    }

    orderNumber += 1;
    print('Ваш номер заказа $orderNumber');
    mainReceipt(
      orderNumber,
      name,
      receipt,
      loyalty,
      discount,
      totalSum,
      paymentMethod1,
    );
    totalSum = 0;
    receipt = '';
    loyalty = false;
    discount = '';
    paymentMethod1 = '';
  }
}

void mainReceipt(
  int orderNumber,
  String name,
  String receipt,
  bool loyalty,
  String discount,
  double totalSum,
  String paymentMethod1,
) {
  String line = '';
  for (int i = 0; i < 25; i++) {
    line += '=';
  }

  print('''
=== ЧЕК: Coffee Break ===

Ваш номер заказа $orderNumber

Бариста: $name

$receipt
Дисконтная карта: $loyalty
$discount
Итоговая сумма к оплате $totalSum
$paymentMethod1
$line
  ''');
}

int multiply(int price, int quantity) {
  return price * quantity;
}