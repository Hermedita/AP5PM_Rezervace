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
    description: 'Mrkev :)'
  ),
  MenuItem(
    id: 0002,
    restaurantid: 0008,
    name: 'Vepřo knedlo zelo',
    image: 'assets/images/menufood/002_food.jpg',
    price: 199,
    description: 'Vepřové maso s karlovarským knedlíkem a kysaným zelím'
  ),
  MenuItem(
      id: 0003,
      restaurantid: 0008,
      name: 'Řízek s bramborovým salátem',
      image: 'assets/images/menufood/003_food.png',
      price: 187,
      description: 'Vepřový řízek s bramborovým salátem'
  ),
  MenuItem(
      id: 0004,
      restaurantid: 0005,
      name: 'Chicken Tikka Masala',
      image: 'assets/images/menufood/004_food.png',
      price: 155,
      description: 'Příloha: Naan nebo rýže'
  ),
  MenuItem(
      id: 0005,
      restaurantid: 0005,
      name: 'Butter Chicken',
      image: 'assets/images/menufood/005_food.png',
      price: 147,
      description: 'Příloha: Naan nebo rýže'
  ),
  MenuItem(
      id: 0006,
      restaurantid: 0005,
      name: 'Krutí biryani s kari',
      image: 'assets/images/menufood/006_food.png',
      price: 163,
      description: 'Příloha: Rýže'
  ),
  MenuItem(
      id: 0007,
      restaurantid: 0005,
      name: 'Bhaji',
      image: 'assets/images/menufood/007_food.png',
      price: 171,
      description: 'Smažené cibulové smažené placky'
  ),
  MenuItem(
      id: 0008,
      restaurantid: 0005,
      name: 'Chicken Rogan Josh',
      image: 'assets/images/menufood/008_food.png',
      price: 188,
      description: 'Příloha: Naan nebo rýže'
  ),
  MenuItem(
      id: 0009,
      restaurantid: 0001,
      name: 'Pizza Marinara',
      image: 'assets/images/menufood/009_food.png',
      price: 196,
      description: 'Rajčatový základ, česnek, oregano a olivový olej'
  ),
  MenuItem(
      id: 0010,
      restaurantid: 0001,
      name: 'Pizza Diavola',
      image: 'assets/images/menufood/010_food.png',
      price: 205,
      description: 'Rajčatový základ, pikantní salám a mozzarella'
  ),
  MenuItem(
      id: 0011,
      restaurantid: 0006,
      name: 'Fugu',
      image: 'assets/images/menufood/011_food.png',
      price: 254,
      description: 'Důkladně připravená jedovatá ryba Fugu'
  ),
  MenuItem(
      id: 0012,
      restaurantid: 0006,
      name: 'Takoyaki',
      image: 'assets/images/menufood/012_food.png',
      price: 159,
      description: 'Tradiční japonské kuličky takoyaki s chobotnicí'
  ),
  MenuItem(
    id:	0013,
    restaurantid:	0001,
    name:	"Pizza Spinaci",
    image: 	 'assets/images/menufood/013_food.jpg',
    price: 	196,
    description:	"Pizza bohatě obložená rajčaty, špenáte a sýrem na tenkém, křupavém těstě"
  ),
  MenuItem(
    id:	0014,
    restaurantid:	0001,
    name:	"Pizza Quattro Formaggi",
    image: 	'assets/images/menufood/014_food.jpg',
    price: 	205,
    description:	"Pizza bohatě obložená mozzarellou, eidamem, ementálem a sýrem s modrou plísní na tenkém, křupavém těstě."
    ),
  MenuItem(
    id:	0015,
    restaurantid:	0001,
    name:	"Pizza Margherita",
    image: 	'assets/images/menufood/015_food.jpg',
    price: 	185,
    description:	"Pizza se sýrem eidam, rajčatovým protlakem a mozzarellou"
    ),
  MenuItem(
  id:	0016,
  restaurantid:	0002,
  name:	"Sépiové špagety s chilli a citronem",
  image: 	'assets/images/menufood/016_food.jpg',
  price: 	215,
  description:	"Sytě černé sépiové těstoviny s ostrým chilli, svěžím citronem a olivovým olejem"
  ),
  MenuItem(
  id:	0017,
  restaurantid:	0002,
  name:	"Spaghetti alle vongole",
  image: 	'assets/images/menufood/017_food.jpg',
  price: 	205,
  description:	"Špagety s mušlemi vongole (obsahuje česnek)"
  ),
  MenuItem(
    id:	0018,
  restaurantid:	0002,
  name:	"Tiramisu di Treviso",
  image: 	'assets/images/menufood/018_food.jpg',
  price: 	65,
  description:	"Sýr mascarpone, šlehaný se žloutky a cukrem a šlehačkou. Proskládáno piškoty a posypáno kávou"
  ),
  MenuItem(
  id:	0019,
  restaurantid:	0002,
  name:	"Pastina",
  image: 	'assets/images/menufood/019_food.jpg',
  price: 	80,
  description:	"Zeleninová polévka s těstovinami a s kuřecím masem"
  ),
  MenuItem(
  id:	0020,
  restaurantid:	0002,
  name:	"Dýňové rizoto s kuřecím masem",
  image: 	'assets/images/menufood/020_food.jpg',
  price: 	200,
  description:	"Dýně Hokkaido s kari, římským kmínem a muškátovým oříškem"
  ),
  MenuItem(
  id:	0021,
  restaurantid:	0003,
  name:	"Cibulová polévka",
  image: 	'assets/images/menufood/021_food.jpg',
  price: 	75,
  description:	"Tradiční cibulová polévka se vaří v hovězím vývaru. Obsahuje cibuli"
    ),
  MenuItem(
  id:	0022,
  restaurantid:	0003,
  name:	"Escargot de Bourgogne",
  image: 	'assets/images/menufood/022_food.jpg',
  price: 	258,
  description:	"Pokrm se připravuje z burgundských hlemýžďů, které se podávají ve skořápkách s česnekovým máslem a petrželkou."
  ),
  MenuItem(
  id:	0023,
  restaurantid:	0003,
  name:	"Coq au Vin",
  image: 	'assets/images/menufood/023_food.jpg',
  price: 	279,
  description:	"Šťavnaté, pomalu dušené kuřecí (respektive kohoutí) maso v bohaté silné omáčce vonící po víně a bylinkách"
  ),
  MenuItem(
  id:	0024,
  restaurantid:	0003,
  name:	"Ratatouille",
  image: 	'assets/images/menufood/024_food.jpg',
  price: 	185,
  description:	"Rajčata, česnek, cibule kuchyňská, cukety, lilek, papriky, okurky bazalka, majoránka a tymián"
  ),
  MenuItem(
  id:	0025,
  restaurantid:	0003,
  name:	"Quiche Lorraine",
  image: 	'assets/images/menufood/025_food.jpg',
  price: 	65,
  description:	"Tradiční francouzský slaný koláč se slaninou a sýrem"
  ),
  MenuItem(
  id:	0026,
  restaurantid:	0004,
  name:	"Baozi",
  image: 	'assets/images/menufood/026_food.jpg',
  price: 	145,
  description:	"Čínské bochánky vařené v páře"
  ),
  MenuItem(
  id:	0027,
  restaurantid:	0004,
  name:	"Kuřecí kung-pao",
  image: 	'assets/images/menufood/027_food.png',
  price: 	175,
  description:	"Pikantní čínské jídlo s kuřetem, arašídy a zeleninou."
  ),
  MenuItem(
  id:	0028,
  restaurantid:	0004,
  name:	"Kuřecí Chow Mein",
  image: 	'assets/images/menufood/028_food.jpg',
  price: 	180,
  description:	"Čínské smažené nudle s kuřecím masem"
  ),
  MenuItem(
  id:	0029,
  restaurantid:	0004,
  name:	"Mapo Tofu",
  image: 	'assets/images/menufood/029_food.jpg',
  price: 	169,
  description:	"Tofu, fermentovaná chilli pasta a sečuánský pepř."
  ),
  MenuItem(
  id:	0030,
  restaurantid:	0004,
  name:	"Yeung Chow",
  image: 'assets/images/menufood/030_food.jpg',
  price: 	195,
  description:	"Smažená rýže. Vepřové maso, krevety, vejce a zelenina."
  ),
  MenuItem(
    id:	0031,
    restaurantid:	0006,
    name:	"Japonské kari",
    image: 	'assets/images/menufood/031_food.png',
    price: 	195,
    description:	"Jemná omáčka kari s rýží a řízkem katsu"
  ),
  MenuItem(
  id:	0032,
  restaurantid:	0006,
  name:	"Gyoza",
  image: 	'assets/images/menufood/032_food.jpg',
  price: 	145,
  description:	"Japonské knedlíčky, obvykle plněné mletým masem a zeleninou"
  ),
  MenuItem(
    id:	0033,
    restaurantid:	0006,
    name:	"Yakisoba",
    image: 'assets/images/menufood/033_food.jpg',
    price: 	199,
    description:	"Smažené japonské nudle s masem, zeleninou a sladko-kyselou omáčkou."
  ),
  MenuItem(
  id:	0034,
  restaurantid:	0007,
  name:	"Dürüm kebab klasický",
  image: 	'assets/images/menufood/034_food.jpg',
  price: 	155,
  description:	"maso, tortilla, zelí, dresink"
  ),
  MenuItem(
  id:	0035,
  restaurantid:	0007,
  name:	"Döner kebab klasický",
  image: 	'assets/images/menufood/035_food.jpg',
  price: 	150,
  description:	"maso, turecký chléb, zelí, dresink"
  ),
  MenuItem(
  id:	0036,
  restaurantid:	0007,
  name:	"Hranolky",
  image: 	'assets/images/menufood/036_food.jpg',
  price: 	65,
  description:	"hranolky"
  ),
  MenuItem(
  id:	0037,
  restaurantid:	0007,
  name:	"Sendvič s falafelem",
  image: 	'assets/images/menufood/037_food.jpg',
  price: 	145,
  description:	"Fritovaná kulička nebo placka z bobů, z cizrny nebo z obojího"
  ),
  MenuItem(
  id:	0038,
  restaurantid:	0007,
  name:	"Cibulové kroužky",
  image: 	'assets/images/menufood/038_food.jpg',
  price: 	65,
  description:	"Smažené cibulové kroužky v pivním těstíčku"
  ),
  MenuItem(
  id:	0039,
  restaurantid:	0008,
  name:	"Šišky s mákem",
  image: 	'assets/images/menufood/039_food.jpg',
  price: 	179,
  description:	"Bramborové šišky maštěné máslem a sypané směsí cukru a máku"
  ),
  MenuItem(
  id:	0040,
  restaurantid:	0008,
  name:	"Moravský vrabec",
  image: 	'assets/images/menufood/040_food.jpg',
  price: 	198,
  description:	"Šťavnaté vepřové maso pečené s cibulkou a česnekem, jemný smetanový špenát a nadýchané knedlíky"
  ),
];