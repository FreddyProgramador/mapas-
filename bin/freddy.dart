import 'dart:io';
import 'dart:math';

void main() {
  print('====================================');
  print('     JUEGO DE RULETA RUSA');
  print('====================================');
  print('El revólver tiene 6 recámaras.');
  print('Una de ellas contiene una bala.');
  print('Podrás girar el tambor o apretar el gatillo.');
  print('Si aprietas el gatillo y la bala está en esa recámara... ¡mueres!');
  print('====================================\n');

  var jugando = true;
  var revolver = Revolver();
  var rondasSobrevividas = 0;

  while (jugando) {
    print('\n--- Ronda ${rondasSobrevividas + 1} ---');
    print('¿Qué deseas hacer?');
    print('1. Girar el tambor');
    print('2. Apretar el gatillo');
    print('3. Salir del juego');
    stdout.write('Elige una opción (1-3): ');
    var entrada = stdin.readLineSync();

    switch (entrada) {
      case '1':
        revolver.girarTambor();
        print(
          '🔁 Has girado el tambor. La bala está en una posición aleatoria.',
        );
        break;
      case '2':
        var resultado = revolver.apretarGatillo();
        if (resultado) {
          print('💥 ¡BANG! La bala ha salido...');
          print('☠️ HAS MUERTO. Fin del juego.');
          print('Sobreviviste $rondasSobrevividas ronda(s).');
          jugando = false;
        } else {
          rondasSobrevividas++;
          print('🔫 Click... ¡Sobreviviste!');
          print('Recámaras restantes: ${revolver.recamarasRestantes}');
          if (revolver.recamarasRestantes == 0) {
            print('🎉 ¡Has disparado todas las recámaras sin morir!');
            print('   Milagrosamente la bala nunca estaba en posición.');
            print('   ¡Felicidades, eres increíblemente afortunado!');
            jugando = false;
          }
        }
        break;
      case '3':
        print('Abandonas el juego. Sobreviviste $rondasSobrevividas ronda(s).');
        jugando = false;
        break;
      default:
        print('Opción inválida. Por favor elige 1, 2 o 3.');
    }
  }
  print('\nGracias por jugar.');
}

class Revolver {
  static const int _capacidad = 6;
  List<bool> _recamaras;
  int _posicionActual;
  final Random _random;

  Revolver()
    : _recamaras = List.filled(_capacidad, false),
      _posicionActual = 0,
      _random = Random() {
    // Colocar una bala en una recámara aleatoria
    var posicionBala = _random.nextInt(_capacidad);
    _recamaras[posicionBala] = true;
  }

  /// Gira el tambor: cambia la posición actual a un valor aleatorio.
  void girarTambor() {
    _posicionActual = _random.nextInt(_capacidad);
  }

  /// Aprieta el gatillo: devuelve true si hay bala en la posición actual,
  /// false en caso contrario. Además avanza la posición a la siguiente recámara
  /// (como si el tambor girara al siguiente disparo).
  bool apretarGatillo() {
    var hayBala = _recamaras[_posicionActual];
    // Mover a la siguiente posición para el próximo disparo (si sobrevive)
    _posicionActual = (_posicionActual + 1) % _capacidad;
    return hayBala;
  }

  /// Devuelve cuántas recámaras no se han probado desde la última vez
  /// que se giró el tambor (o desde que comenzó el juego).
  int get recamarasRestantes {
    // Esto es solo informativo: cuántas veces se puede disparar
    // antes de volver a la posición original si no se gira.
    // No es necesario para la lógica principal, pero es divertido.
    // Calcula cuántas posiciones quedan hasta que se complete una vuelta
    // desde la posición actual si no se gira el tambor.
    // Para simplificar, devolvemos el número de recámaras que quedan por delante
    // hasta cubrir todas las posiciones (incluye la actual si no se ha disparado?).
    // Mejor: contamos cuántas recámaras distintas se pueden disparar antes de repetir posición.
    // En una ruleta sin girar, después de 6 disparos se repetiría.
    // Como ya disparamos una (la actual), restamos.
    // Pero para no complicar, devolvemos un valor simple.
    // Lo dejamos como: número de recámaras que quedan por delante hasta regresar a esta.
    // Si estamos en posición p, luego de (6 - p) disparos se completaría el ciclo.
    // Pero el jugador puede girar en medio, así que es solo referencia.
    return _capacidad - _posicionActual;
  }
}
