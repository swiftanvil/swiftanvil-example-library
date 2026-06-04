# CounterKit

> Example SPM library demonstrating SwiftAnvil conventions.

## What it demonstrates

| Convention | How it's used |
|------------|---------------|
| Swift 6 + StrictConcurrency | Enabled in `Package.swift` and source |
| Actor isolation | `Counter` is an `actor` for thread safety |
| DocC documentation | `.docc` catalog with API docs |
| Swift Testing | Modern `#expect` assertions |
| BenchmarkKit | Performance tests for counter operations |
| Platform policy | iOS 18+, macOS 15+, tvOS 18+, watchOS 11+, visionOS 2+ |

## Usage

```swift
import CounterKit

let counter = Counter()
await counter.increment()
print(await counter.value) // 1
```

## Build & Test

```bash
swift build
swift test
```

## Generate Documentation

```bash
swift package --allow-writing-to-directory ./docs generate-documentation --output-path ./docs
```

Or using the SwiftAnvil CLI:

```bash
ifoundation docs generate --path . --output ./docs
```

## License

MIT — see LICENSE for details.
