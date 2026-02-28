<!-- 
This README describes the package. If you publish this package to pub.dev,
this README's contents appear on the landing page for your package.

For information about how to write a good package README, see the guide for
[writing package pages](https://dart.dev/tools/pub/writing-package-pages). 

For general information about developing packages, see the Dart guide for
[creating packages](https://dart.dev/guides/libraries/create-packages)
and the Flutter guide for
[developing packages and plugins](https://flutter.dev/to/develop-packages). 
-->

Result type for Dart. Inspired from the Rust programming language.

Result is a type that represents either success (`Ok`) or failure (`Err`).

## Features

Provides the `Result` type.

## Getting started

Add the dependency in your project's `pubspec.yaml` file.

```yaml
dependencies:
  result:
    git:
      url: https://github.com/sylanecpn/result.git
      ref: main


```

Then import it where you want to use it.

```dart 
import 'package:result/result.dart;
```

## Usage


### Create a `Result`

To create a `Result` you can either use factory constructors.

```dart

final anOkInt = Result<int,Exception>.ok(42);
final anErrInt = Result<int,Exception>
.err(Exception("Ooops"));

```
You can also use regular constructors.

```dart
final Result<int,Exception> anOkInt = Ok(42);
final Result<int,Exception> anErrInt = 
Err(Exception("Ooops"));
```


### Handling a `Result`

Let say that you have a function returning a `Result` :

```dart

Result<Object , Exception> somethingThatMayFail() {...}

```

You can use pattern matching to handle it.

```dart

final maybeObject = somethingThatMayFail();

switch(maybeObject) {

    case Ok(value : final obj):
        obj.doSomething();

    case final Err e:
        final error = e.error;
        doSomethongElse(error); 
}

```

You can also use the provided methods : 

```dart


final Result<int ,Exception> maybeAnInt = somethingThatMayFail().map((_) => 42 );

final Object anObject = somethingThatMayFail().unwrapOr(Object());

final Object? maybeObject = somethingThatMayFail().ok();

```

And more...


