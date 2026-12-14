void main() {
  var ramen = MenuItem('hot ramen', 13.75);
  var oden = Oden(['egg', 'rice cake'], 'hot oden', 20.22);
  var soba = MenuItem('samui soba', 30.10);
  var mochi = MenuItem('matcha mochi', 25.00);
  print('$ramen,$oden,$soba,$mochi');

  var food = Collection<MenuItem>('Menu Items', [ramen, oden, soba, mochi]);
  var random = food.randomItem();
  print(random);
}

class MenuItem {
  String titel;
  double price;

  MenuItem(this.titel, this.price);

  String format() {
    return "$titel ----> $price";
  }

  @override
  String toString() {
    return format();
  }
}

class Oden extends MenuItem {
  List<String> toppings;
  Oden(this.toppings, super.titel, super.price);

  @override
  String format() {
    var formattedToppings = 'contains: ';
    for (final t in toppings) {
      formattedToppings = '$formattedToppings$t';
    }
    return '$titel --> $price , \n$formattedToppings';
  }

  @override
  String toString() {
    return 'Instance of Oden: $titel, $price, $toppings';
  }
}

class Collection<T> {
  String name;
  List<T> data;
  Collection(this.name, this.data);
  T randomItem() {
    data.shuffle();

    return data[0];
  }
}
