void main() {
  var coffeeDrink = Coffee("Americano", 1200, 2, ["Миндальное молоко"]);
  var teaDrink = Tea("Ташкентский чай", 900, 3);
  var order = Order(null);
  order.addDrink(coffeeDrink);
  order.addDrink(teaDrink);
  order.printReceipt();
  Payment payment = CardPayment("Halyk Bank");
  payment.pay(order.totalSum());
}

class Drink {
  String name;
  double price;
  int quantity;

  Drink(this.name, this.price, this.quantity);

  double total() {
    return price * quantity;
  }

  void showInfo() {
    print("Наименование - $name, Количество - $quantity, Цена - $price");
  }
}

class Coffee extends Drink {
  List<String> additives;
  Coffee(super.name, super.price, super.quantity, this.additives);
  @override
  void showInfo() {
    print(
      "Наименование кофе - $name, Добавки - $additives, Количество - $quantity, Цена - $price",
    );
  }
}

class Tea extends Drink {
  Tea(super.name, super.price, super.quantity);
  @override
  void showInfo() {
    print("Наименование чая - $name, Количество - $quantity, Цена - $price");
  }
}

class Order {
  final List<Drink> _drinks = [];
  String? promoCode;

  Order(this.promoCode);

  void addDrink(Drink drink) {
    _drinks.add(drink);
  }

  double totalSum() {
    double sum = 0;
    if (_drinks.isEmpty) return 0;
    for (var drink in _drinks) {
      sum += drink.total();
    }
    if (promoCode != null) {
      sum = sum * 0.95;
    }
    return sum;
  }

  void printReceipt() {
    for (var drink in _drinks) {
      drink.showInfo();
    }
    if (promoCode == null) {
      print("Без скидки");
    } else {
      print("Скидка 5%");
    }
    print(totalSum());
  }
}

abstract class Payment {
  void pay(double amount);
}

class CardPayment extends Payment {
  String bankName = 'Kaspi';
  CardPayment(this.bankName);
  @override
  void pay(double amount) {
    print("Оплата банковской картой $bankName на сумму = $amount");
  }
}

class CashPayment extends Payment {
  double cash;
  CashPayment({required this.cash});
  @override
  void pay(double amount) {
    if (cash < amount) {
      print("Недостаточно средств");
    } else {
      double change;
      change = cash - amount;
      print("Оплата наличными на сумму $amount \n Сдача $change");
    }
  }
}
