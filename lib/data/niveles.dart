/// Configuración didáctica de cada nivel de Fruti Sumas.
///
/// Los rangos conservan la progresión de la versión inicial:
/// nivel 1: resultados hasta 5; nivel 2: hasta 7; nivel 3: hasta 10.
class NivelInfo {
  const NivelInfo({
    required this.numero,
    required this.nombre,
    required this.descripcion,
    required this.maxResultado,
    required this.cantidadOpciones,
    required this.objetivo,
    required this.personaje,
  });

  final int numero;
  final String nombre;
  final String descripcion;
  final int maxResultado;
  final int cantidadOpciones;
  final String objetivo;
  final String personaje;
}

const nivelesFrutiSumas = <NivelInfo>[
  NivelInfo(
    numero: 1,
    nombre: 'Pequeños frutiamigos',
    descripcion: 'Sumas sencillas hasta 5',
    maxResultado: 5,
    cantidadOpciones: 2,
    objetivo: 'Reconocer cantidades y contar grupos pequeños de frutas.',
    personaje: '🍎',
  ),
  NivelInfo(
    numero: 2,
    nombre: 'Exploradores frutales',
    descripcion: 'Sumas hasta 7',
    maxResultado: 7,
    cantidadOpciones: 3,
    objetivo: 'Juntar dos grupos y continuar el conteo para sumar.',
    personaje: '🍌',
  ),
  NivelInfo(
    numero: 3,
    nombre: 'Maestros de la fruta',
    descripcion: 'Sumas hasta 10',
    maxResultado: 10,
    cantidadOpciones: 3,
    objetivo: 'Resolver sumas hasta 10 con mayor autonomía.',
    personaje: '🍓',
  ),
];

NivelInfo obtenerNivel(int numero) {
  return nivelesFrutiSumas.firstWhere(
    (nivel) => nivel.numero == numero,
    orElse: () => nivelesFrutiSumas.first,
  );
}
