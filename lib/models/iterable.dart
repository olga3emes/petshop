import 'package:petshop/models/mascota.dart';

Iterable<String> nombres() sync* {
  yield "Olga";
  yield "Rafa";
  yield "Mónica";
}

Iterable<Mascota> generarCatalogo(List<Mascota> mascota) sync* {
  for (final m in mascota) {
    if (m.especie == "gato") {
      yield m;
    }
  }
}

Iterable<int>numeritos()sync*{
  yield 1;
  yield 2;
}

Iterable<int>todos() sync*{
  yield 0;
  yield* numeritos();
  yield 3;
}

Iterable<String> informePrecios( List<Mascota> mascotas,) sync* {
  for (final mascota in mascotas) {
    yield '${mascota.nombre} - ${mascota.precio} €';
  }
}




Stream<String>eventos() async*{
  yield 'Inicio';

  await Future.delayed(Duration(seconds: 2));

  yield 'Fin';

}

Stream<String> ventas() async* {
  yield 'Venta de Toby';

  await Future.delayed(
    Duration(seconds: 2),
  );

  yield 'Venta de Luna';

  await Future.delayed(
    Duration(seconds: 2),
  );

  yield 'Venta de Nemo';
}




void main() async{
//   for (final nom in nombres()) {
//     print(nom);
//   }

// List<Mascota> catalogo = [
//     Mascota(1, 'Toby', 'Perro', 2, 500, true,null),
//     Mascota(2, 'Luna', 'Gato', 1, 300, true,null),
//     Mascota(3, 'Nemo', 'Pez', 3, 25, true,null),
//   ];
//   print(informePrecios(catalogo));

  // await for(final evento in eventos()){
  //   print(evento);
  // }

 await for(final venta in ventas()){
    print(venta);
  }

}
