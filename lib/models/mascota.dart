
import 'package:petshop/models/entidad.dart';

class Mascota extends Entidad{

  
  String _nombre;
  String _especie;
  int _edad;
  double _precio;
  bool _disponible;
  String?_observaciones;

  Mascota(
   super.id,
    this._nombre,
    this._especie,
    this._edad,
    this._precio,
    this._disponible,
    this._observaciones,
  );

  Mascota.vacia(super.id): _nombre="", _especie="", _edad=0, _precio=0.0, _disponible=false, _observaciones=null;



  int get id => super.id;
  String get nombre => _nombre;
  String get especie => _especie;
  int get edad => _edad;
  double get precio => _precio;
  bool get disponible => _disponible;
  String? get observaciones => _observaciones;

  set id(int valor) {
    if (valor > 0){     super.id = valor;}
  }
  set nombre(String valor) {
    if (valor.isNotEmpty)
      _nombre = valor;
  }
  set especie(String valor) {
    if (valor.isNotEmpty)
      _especie = valor;
  }

  set edad(int valor) {
    if (valor >= 0)
      _edad = valor;
  }

  set precio(double valor) {
    if (valor >= 0)
      _precio = valor;
  }

  set disponible(bool valor) {
    _disponible = valor;
  }
  set observaciones(String? valor) {
    _observaciones = valor;
  }
    void mostrarInformacion(){
      
      print(
        '$nombre ($especie) - $edad años - $precio € $observaciones ?? "Sin observaciones"'
      );
    }
    @override
    String toString(){
      return '$nombre ($especie) - $observaciones';
    }




}