// Clase Either genérica
abstract class Either<L, R> {
  // Constructor privado para prevenir instanciación directa
  const Either();

  // Método para manejar los dos posibles casos: fallo (Left) o éxito (Right)
  T fold<T>(T Function(L l) left, T Function(R r) right);
}
