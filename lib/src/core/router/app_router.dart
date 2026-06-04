import 'package:go_router/go_router.dart';
import 'package:coffeshop/src/feactures/home/data/models/product_model.dart';
import 'package:coffeshop/src/feactures/customize/presentation/screens/customize_screen.dart';
import 'package:coffeshop/src/feactures/home/presentation/screens/home_screen.dart';

final appRouter = GoRouter(
  initialLocation: "/",
  routes: [
    GoRoute(path: "/", name: "home", builder: (context, state) => HomeScreen()),
    GoRoute(
      path: "/customize",
      name: "customize",
      builder: (context, state) {
        var data = state.extra as ProductModel;
        return CustomizeScreen(product: data);
      },
    ),
  ],
);
