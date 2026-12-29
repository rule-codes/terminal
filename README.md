# terminal

Use this package when you need the vocabulary of a terminal without its I/O: decoding the bytes a terminal sends into key, mouse and paste events with Terminal.Input.Parser, the escape sequences that switch terminal input modes under Terminal.Mode, and the standard streams as Terminal.Stream.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/terminal", branch: "main")`
- `.product(name: "Terminal", package: "terminal")`
- `.product(name: "Terminal Error", package: "terminal")`, which needs `traits: ["Error"]` on the `.package` line

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Terminal` (library)
- `Terminal Error` (library)

## Traits

- `Input`
- `Error`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Terminal

- `Terminal` (enum)
- `Terminal.Input` (enum)
- `Terminal.Input.Event` (enum)
- `Terminal.Input.Key` (struct)
- `Terminal.Input.Key.Code` (enum)
- `Terminal.Input.Key.Kind` (enum)
- `Terminal.Input.Key.Modifiers` (struct)
- `Terminal.Input.Mouse` (struct)
- `Terminal.Input.Mouse.Button` (enum)
- `Terminal.Input.Mouse.Kind` (enum)
- `Terminal.Input.Parser` (enum)
- `Terminal.Input.Parser.Error` (enum)
- `Terminal.Lines` (class)
- `Terminal.Mode` (enum)
- `Terminal.Mode.Access` (struct)
- `Terminal.Mode.Keyboard` (enum)
- `Terminal.Mode.Mouse` (enum)
- `Terminal.Mode.Mouse.Any` (enum)
- `Terminal.Mode.Mouse.Button` (enum)
- `Terminal.Mode.Mouse.Normal` (enum)
- `Terminal.Mode.Mouse.SGR` (enum)
- `Terminal.Mode.Paste` (enum)
- `Terminal.Mode.Raw` (struct)
- `Terminal.Size` (struct)
- `Terminal.Stream` (enum)
- `Terminal.Stream.Interactive` (struct)
- `Terminal.Stream.Read` (struct)
- `Terminal.Stream.Write` (struct)

### Terminal_Error

- `Terminal.Error` (struct)
- `Terminal.Error.Operation` (enum)
- `Terminal.Error.Underlying` (enum)
