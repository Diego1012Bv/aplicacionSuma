/// Una suma de dos números pequeños, por ejemplo 2 + 1.
class Suma {
  const Suma(this.a, this.b);

  final int a;
  final int b;

  int get resultado => a + b;

  bool esCorrecta(int respuesta) => respuesta == resultado;
}
