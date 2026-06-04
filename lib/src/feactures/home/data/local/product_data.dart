import 'package:coffeshop/src/core/assets/app_assets.dart';
import 'package:coffeshop/src/feactures/home/data/models/product_model.dart';
import 'package:coffeshop/src/feactures/home/data/models/product_variant_model.dart';

List<ProductModel> products = [
  //* Postres
  ProductModel(
    image: AppAssets.dessert1,
    title: 'Panque Plus',
    subTitle: 'Deliciosa y suave',
    description:
        'Sumérgete en la delicia indulgente de nuestro panque de chocolate. Este suave y esponjoso manjar es la fusión perfecta entre el cacao rico y la textura reconfortante. Cada bocado es como un encuentro con la satisfacción absoluta, con el aroma embriagador del chocolate que te envuelve en un abrazo acogedor. Desde su aspecto tentador hasta su sabor irresistible, este panque te invita a disfrutar de un momento de auténtico placer. Ya sea acompañado de una taza de café o como un regalo dulce para tus sentidos, este panque de chocolate es el compañero perfecto en tus momentos de indulgencia.',
    offer: 34.0,
    price: 41.0,
    qualification: 4.7,
    category: 'Postres',
    icon: AppAssets.cupcake,
    sizesOrQuantities: [
      ProductVariantModel(title: 'Normal', price: 34.0, iconSize: 31),
      ProductVariantModel(title: 'Grande', price: 64.0, iconSize: 39),
      ProductVariantModel(title: 'Extra', price: 74.0, iconSize: 48),
    ],
  ),
  ProductModel(
    image: AppAssets.dessert2,
    title: 'Rebanada de Pastel zanahoria',
    subTitle: 'Sabor unico',
    description:
        'Déjate tentar por la irresistible rebanada de nuestro pastel de zanahoria. Con su color cálido y su aroma especiado, esta delicia te invita a un festín de sabores reconfortantes. Cada capa de suave bizcocho de zanahoria, cuidadosamente horneado, se entrelaza con trozos jugosos de zanahoria y nueces, creando una textura que se deshace en tu boca. Coronado con un generoso remolino de crema de queso, este pastel es la combinación perfecta de dulzura y sabor terroso. Cada bocado es una indulgencia acogedora que te recordará a los placeres caseros y a la calidez de momentos especiales.',
    price: 57.0,
    qualification: 5.0,
    category: 'Postres',
    icon: AppAssets.sliceCake,
    sizesOrQuantities: [
      ProductVariantModel(title: 'Normal', price: 57.0, iconSize: 31),
      ProductVariantModel(title: 'Grande', price: 68.0, iconSize: 39),
      ProductVariantModel(title: 'Extra', price: 81.0, iconSize: 48),
    ],
  ),
  ProductModel(
    image: AppAssets.dessert3,
    title: 'Dona de chocolate y chispas',
    subTitle: 'Chocolate y chispas',
    description:
        'Sumérgete en un arcoíris de sabores con nuestra dona de chocolate con chispas de colores. Esta delicia esponjosa y decadente está bañada en un glaseado de chocolate rico y seductor, que se funde en tu boca con cada mordisco. Las chispas de colores vibrantes añaden un toque de diversión y alegría a cada bocado, haciendo de esta dona una experiencia visual y gustativa única. Ya sea para un antojo dulce o para compartir momentos de felicidad, esta dona te llevará en un viaje de delicioso placer que iluminará tu día.',
    price: 62.0,
    qualification: 5.0,
    category: 'Postres',
    icon: AppAssets.donut,
    sizesOrQuantities: [
      ProductVariantModel(title: 'Normal', price: 62.0, iconSize: 31),
      ProductVariantModel(title: 'Grande', price: 69.0, iconSize: 39),
      ProductVariantModel(title: 'Extra', price: 73.0, iconSize: 48),
    ],
  ),
  ProductModel(
    image: AppAssets.dessert4,
    title: 'Churros y chocolate',
    subTitle: 'Crujientes',
    description:
        'Sumérgete en la indulgencia auténtica con nuestro clásico dúo: churros y chocolate. Los churros, recién horneados para lograr una crujiente perfección dorada por fuera y una suavidad irresistible por dentro, son el compañero perfecto para nuestro exquisito chocolate caliente. Sumerge cada churro en la taza humeante de chocolate espeso y sabroso, y déjate llevar por la mezcla de texturas y sabores que te brindarán una experiencia reconfortante. Ya sea como un dulce capricho matutino o como un placer nocturno, esta combinación atemporal seguramente despertará tus sentidos y te envolverá en una sensación de satisfacción inigualable.',
    offer: 43.0,
    price: 59.0,
    qualification: 4.8,
    category: 'Postres',
    icon: AppAssets.churros,
    sizesOrQuantities: [
      ProductVariantModel(
        title: 'Normal',
        labelSizeOrQuantity: '2 Churros',
        price: 43.0,
        iconSize: 39,
      ),
      ProductVariantModel(
        title: 'Plus',
        labelSizeOrQuantity: '5 Churros',
        price: 67.0,
        iconSize: 39,
      ),
      ProductVariantModel(
        title: 'Extra',
        labelSizeOrQuantity: '8 Churros',
        price: 71.0,
        iconSize: 39,
      ),
    ],
  ),
  ProductModel(
    image: AppAssets.dessert5,
    title: 'Panque de pasas',
    subTitle: 'Grande delicia',
    description:
        'Sumérgete en la nostalgia reconfortante de nuestro panque de pasas. Cada rebanada es un viaje al pasado, con su textura suave y ligeramente húmeda que se deshace en tu paladar. Las pasas jugosas y dulces están hábilmente incorporadas en cada mordisco, añadiendo un toque de dulzura y sabor frutal. Este panque es como un abrazo de la abuela en forma de postre, perfecto para acompañar una taza de té o café. Si buscas un placer sencillo y lleno de cariño, nuestro panque de pasas te brinda una experiencia cálida y deliciosa en cada porción.',
    price: 46.0,
    qualification: 4.8,
    category: 'Postres',
    icon: AppAssets.cupcake,
    sizesOrQuantities: [
      ProductVariantModel(title: 'Normal', price: 46.0, iconSize: 31),
      ProductVariantModel(title: 'Grande', price: 55.0, iconSize: 39),
      ProductVariantModel(title: 'Extra', price: 63.0, iconSize: 48),
    ],
  ),
  ProductModel(
    image: AppAssets.dessert6,
    title: 'Galletas con trozos de chocolate ',
    subTitle: 'Equilibrio perfecto',
    description:
        'Sumérgete en la irresistible tentación de nuestras galletas con trozos de chocolate. Cada mordisco es una explosión de sabor, con la crujiente perfección de una galleta recién horneada combinada con la indulgencia suave de trozos generosos de chocolate. Estas galletas son el equilibrio perfecto entre lo crocante y lo derretido, creando una experiencia que te hará sonreír con cada bocado. Ya sea acompañándolas con leche o disfrutándolas solas, estas galletas son el compañero ideal para esos momentos en los que deseas deleitarte con algo delicioso y reconfortante.',
    offer: 34.0,
    price: 48.0,
    qualification: 3.7,
    category: 'Postres',
    icon: AppAssets.cookies,
    sizesOrQuantities: [
      ProductVariantModel(
        title: 'Normal',
        labelSizeOrQuantity: '3 galletas',
        price: 34.0,
        iconSize: 39,
      ),
      ProductVariantModel(
        title: 'Plus',
        labelSizeOrQuantity: '5 galletas',
        price: 51.0,
        iconSize: 39,
      ),
      ProductVariantModel(
        title: 'Extra',
        labelSizeOrQuantity: '9 galletas',
        price: 67.0,
        iconSize: 39,
      ),
    ],
  ),
  ProductModel(
    image: AppAssets.dessert7,
    title: 'Rebanada de pastel de chocolate,',
    subTitle: 'Amantes del chocolate,',
    description:
        'Sumérgete en la opulencia del placer con una rebanada de nuestro pastel de chocolate. Cada porción es un sueño hecho realidad para los amantes del chocolate, con capas suaves y húmedas de bizcocho de cacao que se deshacen en una sinfonía de sabor. El glaseado de chocolate negro lustroso corona esta obra maestra, añadiendo un toque elegante a la indulgencia. Cada bocado te envuelve en la riqueza del chocolate puro, creando una experiencia culinaria que cautiva los sentidos y te deja anhelando otro bocado de este deleite irresistible.',
    offer: 44.0,
    price: 76.0,
    qualification: 5.0,
    category: 'Postres',
    icon: AppAssets.sliceCake,
    sizesOrQuantities: [
      ProductVariantModel(title: 'Normal', price: 44.0, iconSize: 31),
      ProductVariantModel(title: 'Grande', price: 52.0, iconSize: 39),
      ProductVariantModel(title: 'Extra', price: 61.0, iconSize: 48),
    ],
  ),

  //* Bebidas
  ProductModel(
    image: AppAssets.drink1,
    title: 'Té de durazno',
    subTitle: 'Calidez de su sabor',
    description:
        'Sumérgete en la serenidad de nuestro té de durazno. Cada sorbo es como un paseo por un jardín de verano, con el aroma dulce y reconfortante de los duraznos maduros que se mezcla delicadamente con el suave té. El color dorado y brillante de la infusión refleja la calidez de su sabor, mientras que los sabores frutales y ligeros te transportan a un estado de relajación pura. Ya sea servido caliente para acurrucarte en un día lluvioso o frío como un refrescante abrazo en el calor, este té de durazno es una invitación a disfrutar de momentos de tranquilidad y placer.',
    offer: 39.0,
    price: 86.0,
    qualification: 5.0,
    category: 'Bebidas',
    icon: AppAssets.cup,
    extraTopping: true,
    sizesOrQuantities: [
      ProductVariantModel(
        title: 'Normal',
        labelSizeOrQuantity: '150 ml',
        price: 39.0,
        iconSize: 31,
      ),
      ProductVariantModel(
        title: 'Grande',
        labelSizeOrQuantity: '300 ml',
        price: 70.0,
        iconSize: 38,
      ),
      ProductVariantModel(
        title: 'Extra',
        labelSizeOrQuantity: '450 ml',
        price: 83.0,
        iconSize: 47,
      ),
    ],
  ),
  ProductModel(
    image: AppAssets.drink2,
    title: 'Frappe de chocolate y canela',
    subTitle: 'Calidez de su sabor',
    description:
        'Sumérgete en una experiencia única con nuestro frappé de chocolate y canela. Este delicioso brebaje combina la indulgencia del chocolate con el cálido abrazo de la canela, creando una armonía de sabores que te cautivarán desde el primer sorbo. El suave y cremoso batido, adornado con un toque de canela espolvoreada, es como un regalo para tus sentidos. Ya sea como un capricho refrescante en un día soleado o como un antojo reconfortante en una tarde fresca, este frappé es la combinación perfecta de dulzura y especias que te invita a saborear cada momento.',
    price: 68.0,
    qualification: 4.6,
    category: 'Bebidas',
    icon: AppAssets.frappe,
    extraTopping: true,
    sizesOrQuantities: [
      ProductVariantModel(
        title: 'Normal',
        labelSizeOrQuantity: '150 ml',
        price: 68.0,
        iconSize: 31,
      ),
      ProductVariantModel(
        title: 'Grande',
        labelSizeOrQuantity: '300 ml',
        price: 78.0,
        iconSize: 39,
      ),
      ProductVariantModel(
        title: 'Extra',
        labelSizeOrQuantity: '450 ml',
        price: 85.0,
        iconSize: 48,
      ),
    ],
  ),
  ProductModel(
    image: AppAssets.drink3,
    title: 'Cafe capuchino',
    subTitle: 'Suavidad de la espuma',
    description:
        'Esta obra maestra de espresso y leche vaporizada crea una armonía perfecta entre la intensidad del café y la suavidad de la espuma. La capa de crema delicadamente esculpida en la parte superior es como una caricia para tus sentidos, mientras que el aroma profundo y tostado te envuelve en un abrazo reconfortante. Cada sorbo es una experiencia de equilibrio y sabor, ideal para cualquier momento del día. Ya sea como un despertar matutino o como un regalo después de la cena, nuestro café capuchino te invita a sumergirte en un mundo de auténtico placer cafetero.',
    price: 43.0,
    qualification: 5.0,
    category: 'Bebidas',
    icon: AppAssets.cup,
    extraTopping: true,
    sizesOrQuantities: [
      ProductVariantModel(
        title: 'Normal',
        labelSizeOrQuantity: '150 ml',
        price: 43.0,
        iconSize: 31,
      ),
      ProductVariantModel(
        title: 'Grande',
        labelSizeOrQuantity: '300 ml',
        price: 56.0,
        iconSize: 39,
      ),
      ProductVariantModel(
        title: 'Extra',
        labelSizeOrQuantity: '450 ml',
        price: 75.0,
        iconSize: 48,
      ),
    ],
  ),
  ProductModel(
    image: AppAssets.drink4,
    title: 'Frappe de chocolate y coco',
    subTitle: 'Saborear la dulzura',
    description:
        'Esta mezcla exótica combina la intensidad del chocolate con la suavidad y frescura del coco, creando un equilibrio perfecto de sabores. Cada sorbo es como un escape a una playa paradisíaca, con notas de cacao y el aroma embriagador del coco que te transportan a un estado de relajación. El batido, decorado con un toque de coco rallado, es la elección ideal para refrescarte en días calurosos o para disfrutar de un momento de indulgencia en cualquier ocasión. Este frappé te invita a saborear la dulzura y la frescura en cada sorbo, ofreciéndote un escape delicioso de la rutina diaria.',
    offer: 49.0,
    price: 61.0,
    qualification: 4.5,
    category: 'Bebidas',
    icon: AppAssets.frappe,
    extraTopping: true,
    sizesOrQuantities: [
      ProductVariantModel(
        title: 'Normal',
        labelSizeOrQuantity: '150 ml',
        price: 49.0,
        iconSize: 31,
      ),
      ProductVariantModel(
        title: 'Grande',
        labelSizeOrQuantity: '300 ml',
        price: 67.0,
        iconSize: 39,
      ),
      ProductVariantModel(
        title: 'Extra',
        labelSizeOrQuantity: '450 ml',
        price: 89.0,
        iconSize: 48,
      ),
    ],
  ),
  ProductModel(
    image: AppAssets.drink5,
    title: 'Licuado de platano con chocolate',
    subTitle: 'Explosión de sabor',
    description:
        'Este batido cremoso fusiona la riqueza del chocolate con la dulzura natural del plátano, creando una experiencia deliciosa y reconfortante. Cada sorbo es un regalo para tus papilas gustativas, con el cacao que se mezcla armoniosamente con la textura suave y aterciopelada del plátano. Decorado con un toque de virutas de chocolate, este licuado es la elección ideal para satisfacer tus antojos dulces de manera saludable. Ya sea como un desayuno energético o como una merienda satisfactoria, este licuado te brinda una explosión de sabor que te hará volver por más.',
    offer: 39.0,
    price: 54.0,
    qualification: 4.4,
    category: 'Bebidas',
    icon: AppAssets.frappe,
    extraTopping: true,
    sizesOrQuantities: [
      ProductVariantModel(
        title: 'Normal',
        labelSizeOrQuantity: '150 ml',
        price: 39.0,
        iconSize: 31,
      ),
      ProductVariantModel(
        title: 'Grande',
        labelSizeOrQuantity: '300 ml',
        price: 77.0,
        iconSize: 39,
      ),
      ProductVariantModel(
        title: 'Extra',
        labelSizeOrQuantity: '450 ml',
        price: 98.0,
        iconSize: 48,
      ),
    ],
  ),
  ProductModel(
    image: AppAssets.drink6,
    title: 'Cerveza casera',
    subTitle: 'Fermentación',
    description:
        'Cada sorbo es un testimonio de dedicación y pasión por la elaboración de cerveza, con ingredientes cuidadosamente seleccionados y un proceso de fermentación controlado. Desde el primer instante en que la copa toca tus labios, podrás apreciar la complejidad de sabores y matices que solo una cerveza casera puede ofrecer. Desde notas de malta y lúpulo hasta aromas únicos que cambian con cada lote, esta cerveza es una experiencia sensorial en constante evolución. Disfruta de la sensación de conexión con el proceso de elaboración y el amor por la cerveza en cada sorbo de nuestra cerveza casera.',
    offer: 48.0,
    price: 57.0,
    qualification: 4.7,
    category: 'Bebidas',
    icon: AppAssets.beer,
    sizesOrQuantities: [
      ProductVariantModel(
        title: 'Normal',
        labelSizeOrQuantity: '150 ml',
        price: 48.0,
        iconSize: 31,
      ),
      ProductVariantModel(
        title: 'Grande',
        labelSizeOrQuantity: '300 ml',
        price: 57.0,
        iconSize: 39,
      ),
      ProductVariantModel(
        title: 'Extra',
        labelSizeOrQuantity: '450 ml',
        price: 69.0,
        iconSize: 48,
      ),
    ],
  ),
  ProductModel(
    image: AppAssets.drink7,
    title: 'Frappé de chocolate y almendras',
    subTitle: 'Textura suave ',
    description:
        'Sumérgete en la exquisitez tentadora de nuestro frappé de chocolate y almendras. Esta mezcla irresistible combina la intensidad del chocolate con la textura suave y el sabor sutilmente dulce de las almendras. Cada sorbo es como un abrazo de indulgencia, con el cacao que se funde en una danza armoniosa con el toque tostado de las almendras. El batido, adornado con trozos de almendras trituradas, es el compañero perfecto para satisfacer tus antojos de manera sofisticada. Ya sea para un capricho refrescante en un día soleado o como un regalo de placer después de una jornada agitada, este frappé te invita a saborear la combinación perfecta de chocolate y almendras en cada sorbo.',
    offer: 58.0,
    price: 62.0,
    qualification: 5.0,
    category: 'Bebidas',
    icon: AppAssets.frappe,
    extraTopping: true,
    sizesOrQuantities: [
      ProductVariantModel(
        title: 'Normal',
        labelSizeOrQuantity: '150 ml',
        price: 58.0,
        iconSize: 31,
      ),
      ProductVariantModel(
        title: 'Grande',
        labelSizeOrQuantity: '300 ml',
        price: 69.0,
        iconSize: 39,
      ),
      ProductVariantModel(
        title: 'Extra',
        labelSizeOrQuantity: '450 ml',
        price: 85.0,
        iconSize: 48,
      ),
    ],
  ),
];
