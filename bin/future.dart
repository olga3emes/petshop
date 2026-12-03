
Future<String>holamundo() async{
  return "Hola Mundo!";
}




void main() async{

  print( await holamundo());
}