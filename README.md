# carrier

Use this package when you write code that should accept any value wrapping an underlying representation, generically over whether that wrapper or its underlying value is copyable or escapable: constrain on Carrier.Protocol (for example some Carrier.Protocol<Int>) and read underlying, or conform your own wrapper to it.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/carrier", branch: "main")`
- `.product(name: "Carrier", package: "carrier")`
- `.product(name: "Carrier Test Support", package: "carrier")`

## Products

- `Carrier` (library)
- `Carrier Test Support` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Carrier

- `Bool.Underlying` (typealias)
- `Carrier` (enum)
- `Carrier.Protocol` (typealias)
- `Character.Underlying` (typealias)
- `Double.Underlying` (typealias)
- `Duration.Underlying` (typealias)
- `Float.Underlying` (typealias)
- `Int.Underlying` (typealias)
- `Int128.Underlying` (typealias)
- `Int16.Underlying` (typealias)
- `Int32.Underlying` (typealias)
- `Int64.Underlying` (typealias)
- `Int8.Underlying` (typealias)
- `MutableRawSpan.Underlying` (typealias)
- `MutableSpan.Underlying` (typealias)
- `Never.Underlying` (typealias)
- `ObjectIdentifier.Underlying` (typealias)
- `RawSpan.Underlying` (typealias)
- `Span.Underlying` (typealias)
- `StaticString.Underlying` (typealias)
- `String.Underlying` (typealias)
- `Substring.Underlying` (typealias)
- `UInt.Underlying` (typealias)
- `UInt128.Underlying` (typealias)
- `UInt16.Underlying` (typealias)
- `UInt32.Underlying` (typealias)
- `UInt64.Underlying` (typealias)
- `UInt8.Underlying` (typealias)
- `Unicode.Scalar.Underlying` (typealias)

### Carrier_Test_Support

- `Carrier.Laws` (enum)
- `Fixture` (enum)
- `Fixture.Description` (struct)
- `Fixture.Plain` (struct)
- `Fixture.Plain.Underlying` (typealias)
- `Fixture.Scoped` (struct)
- `Fixture.Scoped.Resource` (struct)
- `Fixture.Scoped.Underlying` (typealias)
- `Fixture.Unique` (struct)
- `Fixture.Unique.Resource` (struct)
- `Fixture.Unique.Underlying` (typealias)

## Laws

- `Carrier.Laws.identity(_:observe:)`
- `Carrier.Laws.rebuild(_:observe:)`
- `Carrier.Laws.validation(_:into:observe:)`
- `Carrier.Laws.wrap(_:into:observe:)`
- `Carrier.Laws.zero(_:)`
