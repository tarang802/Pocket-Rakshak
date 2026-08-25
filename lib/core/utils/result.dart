/// A tiny Result type so services can return "either a value or a failure"
/// without throwing across layers — every guardian's local-fallback path
/// (see docs/ARCHITECTURE.md) relies on callers handling failure explicitly
/// rather than crashing when, say, the Claude API is unreachable.
sealed class Result<T> {
  const Result();

  factory Result.ok(T value) = Ok<T>;
  factory Result.error(String message) = Err<T>;

  bool get isOk => this is Ok<T>;
}

class Ok<T> extends Result<T> {
  final T value;
  const Ok(this.value);
}

class Err<T> extends Result<T> {
  final String message;
  const Err(this.message);
}
