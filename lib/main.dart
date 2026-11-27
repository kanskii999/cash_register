import 'dart:io';

void main() {
  const double loyaltyDiscountRate = 0.1;
  const double standartDiscountRate = 0.05;
  const double standartDiscountTreshold = 5000;
  const additivePrice = 150;
  const mediumSizeExtra = 100;
  const largeSizeExtra = 200;

  String name = 'Кайрат';
  Map<String, int> menu = {
    '0) Американо': 900,
    '1) Капучино': 1100,
    '2) Латте': 1150,
    '3) Эспрессо': 800,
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

      print('Что желаете?\n');
      print(menu);
      int drinkChoice = int.parse(stdin.readLineSync()!);

      if (drinkChoice < 0 || drinkChoice >= menu.length) {
        continue;
      }
      String selectedKey = menu.keys.toList()[drinkChoice];
      cupPrice += menu[selectedKey]!;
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
      print(additives);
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
            print(
              'Внесенной суммы недостаточно. Пожалуйста, добавьте купюры или выберите оплату картой.',
            );
          } else if (cash >= totalSum) {
            returnCash = cash - totalSum.round();
            paymentMethod1 =
                'Оплата наличными\nВнесенная сумма: $cash тенге\nВаша сдача: $returnCash тенге';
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
  print('''
=== ЧЕК: Coffee Break ===

Ваш номер заказа $orderNumber

Бариста: $name

$receipt
Дисконтная карта: $loyalty
$discount
Итоговая сумма к оплате $totalSum
$paymentMethod1
=========================
  ''');
}

int multiply(int price, int quantity) {
  return price * quantity;
}
