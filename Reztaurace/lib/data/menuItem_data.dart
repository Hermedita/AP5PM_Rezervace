import '../models/menuItem.dart';

Future<List<MenuItem>> fetchMenu(int restaurantId) async {
  await Future.delayed(const Duration(milliseconds: 350));
  return menuitems.where((item) => item.restaurantid == restaurantId).toList();
}

const menuitems = [
  MenuItem(
    id: 0001,
    restaurantid: 0008,
    name: 'Svíčková',
    image: 'assets/images/menufood/001_food.jpg',
    price: 189,
    csDescription: 'Mrkev :)',
    enDescription: 'Carrot :)'
  ),
  MenuItem(
    id: 0002,
    restaurantid: 0008,
    name: 'Vepřo knedlo zelo',
    image: 'assets/images/menufood/002_food.jpg',
    price: 199,
    csDescription: 'Vepřové maso s karlovarským knedlíkem a kysaným zelím',
    enDescription: 'Pork with Karlovy-Vary style dumplings and sauerkraut'
  ),
  MenuItem(
      id: 0003,
      restaurantid: 0008,
      name: 'Řízek s bramborovým salátem',
      image: 'assets/images/menufood/003_food.png',
      price: 187,
      csDescription: 'Vepřový řízek s bramborovým salátem',
      enDescription: 'Pork schnitzel with potato salad'
  ),
  MenuItem(
      id: 0004,
      restaurantid: 0005,
      name: 'Chicken Tikka Masala',
      image: 'assets/images/menufood/004_food.png',
      price: 155,
      csDescription: 'Příloha: Naan nebo rýže',
      enDescription: 'Side: Naan or rice'
  ),
  MenuItem(
      id: 0005,
      restaurantid: 0005,
      name: 'Butter Chicken',
      image: 'assets/images/menufood/005_food.png',
      price: 147,
      csDescription: 'Příloha: Naan nebo rýže',
      enDescription: 'Side: Naan or rice'
  ),
  MenuItem(
      id: 0006,
      restaurantid: 0005,
      name: 'Krutí biryani s kari',
      image: 'assets/images/menufood/006_food.png',
      price: 163,
      csDescription: 'Příloha: Rýže',
      enDescription: 'Side: Rice'
  ),
  MenuItem(
      id: 0007,
      restaurantid: 0005,
      name: 'Bhaji',
      image: 'assets/images/menufood/007_food.png',
      price: 171,
      csDescription: 'Smažené cibulové smažené placky',
      enDescription: 'Fried onion fritters'
  ),
  MenuItem(
      id: 0008,
      restaurantid: 0005,
      name: 'Chicken Rogan Josh',
      image: 'assets/images/menufood/008_food.png',
      price: 188,
      csDescription: 'Příloha: Naan nebo rýže',
      enDescription: 'Side: Naan or rice'
  ),
  MenuItem(
      id: 0009,
      restaurantid: 0001,
      name: 'Pizza Marinara',
      image: 'assets/images/menufood/009_food.png',
      price: 196,
      csDescription: 'Rajčatový základ, česnek, oregano a olivový olej',
      enDescription: 'Tomato base, garlic, oregano and olive oil'
  ),
  MenuItem(
      id: 0010,
      restaurantid: 0001,
      name: 'Pizza Diavola',
      image: 'assets/images/menufood/010_food.png',
      price: 205,
      csDescription: 'Rajčatový základ, pikantní salám a mozzarella',
      enDescription: 'Tomato base, spicy salami and Mozzarella'
  ),
  MenuItem(
      id: 0011,
      restaurantid: 0006,
      name: 'Fugu',
      image: 'assets/images/menufood/011_food.png',
      price: 254,
      csDescription: 'Důkladně připravená jedovatá ryba Fugu',
      enDescription: 'Thoroughly prepared Fugu fish'
  ),
  MenuItem(
      id: 0012,
      restaurantid: 0006,
      name: 'Takoyaki',
      image: 'assets/images/menufood/012_food.png',
      price: 159,
      csDescription: 'Tradiční japonské kuličky takoyaki s chobotnicí',
      enDescription: 'Traditional Japanese takoyaki balls with octopus'
  ),
  MenuItem(
    id:	0013,
    restaurantid:	0001,
    name:	"Pizza Spinaci",
    image: 	 'assets/images/menufood/013_food.jpg',
    price: 	196,
    csDescription:	"Pizza bohatě obložená rajčaty, špenátem a sýrem na tenkém, křupavém těstě",
    enDescription:	"Pizza generously topped with tomatoes, spinach, and cheese on a thin, crispy crust"
  ),
  MenuItem(
    id:	0014,
    restaurantid:	0001,
    name:	"Pizza Quattro Formaggi",
    image: 	'assets/images/menufood/014_food.jpg',
    price: 	205,
    csDescription:	"Pizza bohatě obložená mozzarellou, eidamem, ementálem a sýrem s modrou plísní na tenkém, křupavém těstě",
    enDescription:	"Pizza generously topped with Mozzarella, Edam, Emmental, and blue-molded cheese on a thin, crispy crust"
  ),
  MenuItem(
    id:	0015,
    restaurantid:	0001,
    name:	"Pizza Margherita",
    image: 	'assets/images/menufood/015_food.jpg',
    price: 	185,
    csDescription:	"Pizza se sýrem eidam, rajčatovým protlakem a mozzarellou",
    enDescription:	"Pizza with Edam cheese, tomato paste and Mozzarella"
  ),
  MenuItem(
  id:	0016,
  restaurantid:	0002,
  name:	"Sépiové špagety s chilli a citronem",
  image: 	'assets/images/menufood/016_food.jpg',
  price: 	215,
  csDescription:	"Sytě černé sépiové těstoviny s ostrým chilli, svěžím citronem a olivovým olejem",
  enDescription:	"Jet-black cuttlefish-ink pasta with spicy chilli, fresh lemon and olive oil"
  ),
  MenuItem(
  id:	0017,
  restaurantid:	0002,
  name:	"Spaghetti alle vongole",
  image: 	'assets/images/menufood/017_food.jpg',
  price: 	205,
  csDescription:	"Špagety s mušlemi vongole (obsahuje česnek)",
  enDescription:	"Spaghetti with vongole clams (contains garlic)"
  ),
  MenuItem(
    id:	0018,
  restaurantid:	0002,
  name:	"Tiramisu di Treviso",
  image: 	'assets/images/menufood/018_food.jpg',
  price: 	65,
  csDescription:	"Sýr mascarpone, šlehaný se žloutky a cukrem a šlehačkou. Proskládáno piškoty a posypáno kávou",
  enDescription:	"Mascarpone cheese, mixed with yolk, sugar, and whipped cream. Layered with sponge biscuits and sprinkled with coffee"
  ),
  MenuItem(
  id:	0019,
  restaurantid:	0002,
  name:	"Pastina",
  image: 	'assets/images/menufood/019_food.jpg',
  price: 	80,
  csDescription:	"Zeleninová polévka s těstovinami a s kuřecím masem",
  enDescription:	"Vegetable soup with pasta and chicken"
  ),
  MenuItem(
  id:	0020,
  restaurantid:	0002,
  name:	"Dýňové rizoto s kuřecím masem",
  image: 	'assets/images/menufood/020_food.jpg',
  price: 	200,
  csDescription:	"Dýně Hokkaido s kari, římským kmínem a muškátovým oříškem",
  enDescription:	"Hokkaido pumpkin with curry, cumin and nutmeg"
  ),
  MenuItem(
  id:	0021,
  restaurantid:	0003,
  name:	"Cibulová polévka",
  image: 	'assets/images/menufood/021_food.jpg',
  price: 	75,
  csDescription:	"Tradiční cibulová polévka se vaří v hovězím vývaru. Obsahuje cibuli",
  enDescription:	"Traditional onion soup"
  ),
  MenuItem(
  id:	0022,
  restaurantid:	0003,
  name:	"Escargot de Bourgogne",
  image: 	'assets/images/menufood/022_food.jpg',
  price: 	258,
  csDescription:	"Pokrm se připravuje z burgundských hlemýžďů, které se podávají ve skořápkách s česnekovým máslem a petrželkou",
  enDescription:	"The dish is prepared using Burgundy snails, which are served in their shells with garlic butter and parsley"
  ),
  MenuItem(
  id:	0023,
  restaurantid:	0003,
  name:	"Coq au Vin",
  image: 	'assets/images/menufood/023_food.jpg',
  price: 	279,
  csDescription:	"Šťavnaté, pomalu dušené kuřecí (respektive kohoutí) maso v bohaté silné omáčce vonící po víně a bylinkách",
  enDescription:	"Juicy, slow-braised chicken (respectively rooster) meat in a rich, thick sauce that has wine-like and herb-like smell"
  ),
  MenuItem(
  id:	0024,
  restaurantid:	0003,
  name:	"Ratatouille",
  image: 	'assets/images/menufood/024_food.jpg',
  price: 	185,
  csDescription:	"Rajčata, česnek, cibule kuchyňská, cukety, lilek, papriky, okurky, bazalka, majoránka a tymián",
  enDescription:	"Tomatoes, garlic, onion, zucchini, eggplant, peppers, cucumbers, basil, marjoram and thyme"
  ),
  MenuItem(
  id:	0025,
  restaurantid:	0003,
  name:	"Quiche Lorraine",
  image: 	'assets/images/menufood/025_food.jpg',
  price: 	65,
  csDescription:	"Tradiční francouzský slaný koláč se slaninou a sýrem",
  enDescription:	"Traditional French salty pie with bacon and cheese"
  ),
  MenuItem(
  id:	0026,
  restaurantid:	0004,
  name:	"Baozi",
  image: 	'assets/images/menufood/026_food.jpg',
  price: 	145,
  csDescription:	"Čínské bochánky vařené v páře",
  enDescription:	"Steamed Chinese buns"
  ),
  MenuItem(
  id:	0027,
  restaurantid:	0004,
  name:	"Kuřecí kung-pao",
  image: 	'assets/images/menufood/027_food.png',
  price: 	175,
  csDescription:	"Pikantní čínské jídlo s kuřetem, arašídy a zeleninou",
  enDescription:	"Spicy Chinese chicken, peanut and vegetable dish"
  ),
  MenuItem(
  id:	0028,
  restaurantid:	0004,
  name:	"Kuřecí Chow Mein",
  image: 	'assets/images/menufood/028_food.jpg',
  price: 	180,
  csDescription:	"Čínské smažené nudle s kuřecím masem",
  enDescription:	"Chinese fried noodles with chicken"
  ),
  MenuItem(
  id:	0029,
  restaurantid:	0004,
  name:	"Mapo Tofu",
  image: 	'assets/images/menufood/029_food.jpg',
  price: 	169,
  csDescription:	"Tofu, fermentovaná chilli pasta a sečuánský pepř",
  enDescription:	"Tofu, fermented chilli paste and Sichuan pepper"
  ),
  MenuItem(
  id:	0030,
  restaurantid:	0004,
  name:	"Yeung Chow",
  image: 'assets/images/menufood/030_food.jpg',
  price: 	195,
  csDescription:	"Smažená rýže s vepřovým masem, krevetami, vejcem a zeleninou",
  enDescription:	"Fried rice with pork, shrimp, egg and vegetables "
  ),
  MenuItem(
    id:	0031,
    restaurantid:	0006,
    name:	"Japonské kari",
    image: 	'assets/images/menufood/031_food.png',
    price: 	195,
    csDescription:	"Jemná omáčka kari s rýží a řízkem katsu",
    enDescription:	"Mild curry sauce with rice and katsu cutlet"
  ),
  MenuItem(
  id:	0032,
  restaurantid:	0006,
  name:	"Gyoza",
  image: 	'assets/images/menufood/032_food.jpg',
  price: 	145,
  csDescription:	"Japonské knedlíčky, obvykle plněné mletým masem a zeleninou",
  enDescription:	"Japanese dumplings usually filled with minced meat and vegetables"
  ),
  MenuItem(
    id:	0033,
    restaurantid:	0006,
    name:	"Yakisoba",
    image: 'assets/images/menufood/033_food.jpg',
    price: 	199,
    csDescription:	"Smažené japonské nudle s masem, zeleninou a sladko-kyselou omáčkou",
    enDescription:	"Fried Japanese noodles with meat, vegetables and sweet-and-sour sauce"
  ),
  MenuItem(
  id:	0034,
  restaurantid:	0007,
  name:	"Dürüm kebab klasický",
  image: 	'assets/images/menufood/034_food.jpg',
  price: 	155,
  csDescription:	"Kebab maso, tortilla, zelí, dresink",
  enDescription:	"Kebab meat, tortilla, cabbage, dressing"
  ),
  MenuItem(
  id:	0035,
  restaurantid:	0007,
  name:	"Döner kebab klasický",
  image: 	'assets/images/menufood/035_food.jpg',
  price: 	150,
  csDescription:	"Kebab maso, turecký chléb, zelí, dresink",
  enDescription:	"Kebab meat, Turkish bread, cabbage, dressing"
  ),
  MenuItem(
  id:	0036,
  restaurantid:	0007,
  name:	"Hranolky",
  image: 	'assets/images/menufood/036_food.jpg',
  price: 	65,
  csDescription:	"Příloha: Kečup, tatarka, chilli nebo BBQ",
  enDescription:	"Side: Ketchup, Tartar sauce, chilli or BBQ"
  ),
  MenuItem(
  id:	0037,
  restaurantid:	0007,
  name:	"Sendvič s falafelem",
  image: 	'assets/images/menufood/037_food.jpg',
  price: 	145,
  csDescription:	"Fritovaná kulička nebo placka z bobů, z cizrny nebo z obojího",
  enDescription:	"A deep-fried ball or patty made from fava beans, chickpeas, or a combination of both"
  ),
  MenuItem(
  id:	0038,
  restaurantid:	0007,
  name:	"Cibulové kroužky",
  image: 	'assets/images/menufood/038_food.jpg',
  price: 	65,
  csDescription:	"Smažené cibulové kroužky v pivním těstíčku",
  enDescription:	"Fried onion rings in beer batter"
  ),
  MenuItem(
  id:	0039,
  restaurantid:	0008,
  name:	"Šišky s mákem",
  image: 	'assets/images/menufood/039_food.jpg',
  price: 	179,
  csDescription:	"Bramborové šišky maštěné máslem a sypané směsí cukru a máku",
  enDescription:	"Potato dumplings drizzled with butter and sprinkled with a mixture of sugar and poppy seeds"
  ),
  MenuItem(
  id:	0040,
  restaurantid:	0008,
  name:	"Moravský vrabec",
  image: 	'assets/images/menufood/040_food.jpg',
  price: 	198,
  csDescription:	"Šťavnaté vepřové maso pečené s cibulkou a česnekem, jemný smetanový špenát a nadýchané knedlíky",
  enDescription:	"Juicy pork roasted with onions and garlic, smooth creamy spinach and fluffy dumplings"
  ),
];