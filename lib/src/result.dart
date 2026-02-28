/// `Result` is a type the represents either success (`Ok`)
/// or failure (`Err`).
sealed class Result<T, E extends Exception> {
  const Result();

  factory Result.ok(T value) => Ok(value);
  factory Result.err(E error) => Err(error);
  
  /// Returns true if the result is `Ok`
  bool isOk();

  /// Returns true if the result is `Ok` and the value inside of it matches a predicate.
  bool isOkAnd(bool Function(T) f);

  /// Returns true if the result is `Err`
  bool isErr();

  /// Returns true if the result is `Err` and the value inside of it matches a predicate.
  bool isErrAnd(bool Function(E) f);

  /// Converts `Result<T,E>` to T?, discarding the exception if any.
  T? ok();

  /// Converts `Result<T,E>` to E?, discarding the value if any.
  E? err();

  /// Maps a `Result<T, E>` to `Result<U, E>` by applying a function to a contained `Ok` value, leaving an `Err` value untouched.
  Result<U, E> map<U>(U Function(T) f);

  /// Maps a `Result<T, E>` to `Result<U, E>` by applying a function to a contained `Ok` value, or returning the default value.
  U mapOr<U>(U Function(T) f, U def);

  /// Maps a `Result<T, E>` to `Result<U, E>` by applying a function to a contained `Ok` value, or returning the value computed by the default function.
  U mapOrElse<U>(U Function(T) f, U Function(E) def);

  /// Maps a `Result<T, E>` to `Result<T, F>` by applying a function to a contained `Err` value, leaving an `OK` value untouched.
  Result<T, F> mapErr<F extends Exception>(F Function(E) f);

  /// Calls a function with the contained value if `Ok`.
  Result<T, E> inspect(Function(T) f);

  /// Calls a function with the contained value if `Err`.
  Result<T, E> inspectErr(Function(E) f);

  /// Throws a Exception containig "message" if the result is not a value, else returns the value.
  T expect(String message);

  /// Throws a Exception if the result is not a value, else returns the value.
  T unwrap();

  /// Throws a Exception containig "message" if the result is not an error, else returns the error.
  E expectErr(String message);

  /// Throws a Exception if the result is not an error, else returns the error.
  E unwrapErr();

  /// Returns res if the result is `Ok`, otherwise returns the `Err` value.
  Result<U, E> and<U>(Result<U, E> res);

  /// Calls op if the result is `Ok`, otherwise returns the `Err` value.
  Result<U, E> andThen<U>(Result<U, E> Function(T) op);

  /// Returns res if the result is `Err`, otherwise returns the `Ok` value.
  Result<T, F> or<F extends Exception>(Result<T, F> res);

  /// Calls op if the result is `Err`, otherwise returns the `Ok` value.
  Result<T, F> orElse<F extends Exception>(Result<T, F> Function(E) op);

  /// Returns the contained `Ok` value or a provided default.
  T unwrapOr(T def);

  /// Returns the contained `Ok` value or computes it from a closure.
  T unwrapOrElse(T Function(E) op);
}

/// The successful variant of the `Result`.
class Ok<T, E extends Exception> extends Result<T, E> {
  final T value;
  const Ok(this.value);

  @override
  Result<U, E> and<U>(Result<U, E> res) => res;

  @override
  Result<U, E> andThen<U>(Result<U, E> Function(T) op) => op(value);

  @override
  E? err() => null;

  @override
  T expect(String message) => value;

  @override
  E expectErr(String message) {
    throw Exception(message);
  }

  @override
  Result<T, E> inspect(Function(T) f) {
    f(value);
    return this;
  }

  @override
  Result<T, E> inspectErr(Function(E) f) => this;

  @override
  bool isErr() => false;

  @override
  bool isErrAnd(bool Function(E) f) => false;

  @override
  bool isOk() => true;

  @override
  bool isOkAnd(bool Function(T) f) => f(value);

  @override
  Result<U, E> map<U>(U Function(T) f) => Ok(f(value));

  @override
  Result<T, F> mapErr<F extends Exception>(F Function(E) f) => Ok(value);

  @override
  U mapOr<U>(U Function(T) f, U def) => f(value);

  @override
  U mapOrElse<U>(U Function(T) f, U Function(E) def) => f(value);

  @override
  T? ok() => value;

  @override
  Result<T, F> or<F extends Exception>(Result<T, F> res) => Ok(value);

  @override
  Result<T, F> orElse<F extends Exception>(Result<T, F> Function(E) op) =>
      Ok(value);

  @override
  T unwrap() => value;

  @override
  E unwrapErr() {
    throw Exception("Tried to call \"unwrapErr()\" on an \"Ok\".");
  }

  @override
  T unwrapOr(T def) => value;

  @override
  T unwrapOrElse(T Function(E) op) => value;
}

/// The failure variant of the `Result`.
class Err<T, E extends Exception> extends Result<T, E> {
  final E error;
  const Err(this.error);

  @override
  Result<U, E> and<U>(Result<U, E> res) => Err(error);

  @override
  Result<U, E> andThen<U>(Result<U, E> Function(T) op) => Err(error);

  @override
  E? err() => error;

  @override
  T expect(String message) {
    throw Exception(message);
  }

  @override
  E expectErr(String message) => error;

  @override
  Result<T, E> inspect(Function(T) f) => this;
  @override
  Result<T, E> inspectErr(Function(E) f) {
    f(error);
    return this;
  }

  @override
  bool isErr() => true;

  @override
  bool isErrAnd(bool Function(E) f) => f(error);

  @override
  bool isOk() => false;

  @override
  bool isOkAnd(bool Function(T) f) => false;

  @override
  Result<U, E> map<U>(U Function(T) f) => Err(error);

  @override
  Result<T, F> mapErr<F extends Exception>(F Function(E) f) => Err(f(error));

  @override
  U mapOr<U>(U Function(T) f, U def) => def;

  @override
  U mapOrElse<U>(U Function(T) f, U Function(E) def) => def(error);

  @override
  T? ok() => null;

  @override
  Result<T, F> or<F extends Exception>(Result<T, F> res) => res;

  @override
  Result<T, F> orElse<F extends Exception>(Result<T, F> Function(E) op) =>
      op(error);

  @override
  T unwrap() {
    throw Exception("Tried to call \"unwrap()\" on an \"Err\".");
  }

  @override
  E unwrapErr() => error;

  @override
  T unwrapOr(T def) => def;

  @override
  T unwrapOrElse(T Function(E) op) => op(error);
}
