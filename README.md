# iOS Product Catalogue

A SwiftUI iOS application that demonstrates a product catalogue backed by the [DummyJSON Products API](https://dummyjson.com/docs/products). The project is structured to practise separation of concerns, asynchronous networking, dependency injection, pagination, error handling, and unit testing with XCTest.

> **Project status:** This README documents the architecture and implementation discussed for this repository. Confirm the Xcode version, deployment target, exact source-file locations, and test results in the current checkout before treating them as release-verified.

## Table of contents

- [Product overview](#product-overview)
- [Features](#features)
- [Technology stack](#technology-stack)
- [Xcode setup and run instructions](#xcode-setup-and-run-instructions)
- [DummyJSON API endpoints](#dummyjson-api-endpoints)
- [Architecture: MVVM and data flow](#architecture-mvvm-and-data-flow)
- [Folder structure](#folder-structure)
- [Dependency injection and key design decisions](#dependency-injection-and-key-design-decisions)
- [Pagination](#pagination)
- [Error handling](#error-handling)
- [XCTest strategy](#xctest-strategy)
- [Mock API client implementation](#mock-api-client-implementation)
- [Test status: completed and pending](#test-status-completed-and-pending)
- [Git branching strategy and commit history](#git-branching-strategy-and-commit-history)
- [Known limitations and remaining verifications](#known-limitations-and-remaining-verifications)

## Product overview

The Product Catalogue application retrieves product data from DummyJSON and presents it through an iOS application. The codebase separates presentation, repository, and networking responsibilities so that application logic can be tested without depending on live network calls.

The repository work also serves as a practical example of:

- Swift concurrency using `async`/`await`.
- Protocol-based abstractions.
- Dependency injection.
- Generic decoding with `Decodable`.
- Pagination using `limit` and `skip`.
- Deterministic unit tests using a mock API client.

## Features

The current implementation and shared code cover these capabilities:

- Retrieve a paginated product response.
- Retrieve an individual product by ID.
- Decode JSON responses into Swift model types.
- Build API requests through an endpoint abstraction.
- Separate repository responsibilities from low-level networking.
- Inject an API client into the remote repository.
- Substitute a mock API client in repository unit tests.
- Capture requested URLs in tests to verify endpoint construction.
- Simulate configured network errors without making a real network request.

The exact set of screens and user interactions should be confirmed against the current app implementation.

## Technology stack

| Technology | Purpose |
|---|---|
| Swift | Application implementation |
| SwiftUI | iOS user interface |
| Foundation / URLSession | HTTP networking and JSON decoding |
| Swift Concurrency | Asynchronous API calls |
| XCTest | Unit and UI testing |
| DummyJSON | Sample product API |

No third-party package is required for the API calls described here. Verify the Xcode project’s package dependencies before adding any dependency claims.

## Xcode setup and run instructions

### Requirements

- macOS with a compatible version of Xcode.
- Xcode command-line tools installed.
- An iOS Simulator runtime, or a compatible physical iOS device.
- Network access to `dummyjson.com` when using the real API client.

The minimum Xcode version and iOS deployment target are defined by the project settings. Check **ProductCatalogue.xcodeproj → Build Settings → iOS Deployment Target** rather than assuming a version from this document.

### Clone the repository

```bash
git clone https://github.com/Rushabh-S-Harkal/ios-product-catalogue.git
cd ios-product-catalogue
```

### Open the project

```bash
open ProductCatalogue.xcodeproj
```

In Xcode:

1. Select the `ProductCatalogue` scheme.
2. Choose an iOS Simulator or connected device.
3. Wait for Swift Package resolution, if Xcode reports any package dependencies.
4. Build with **Product → Build** (`⌘B`).
5. Run with **Product → Run** (`⌘R`).

### Run tests

In Xcode, select the test action for the project and run with **Product → Test** (`⌘U`). Confirm that the `ProductCatalogueTests` and `ProductCatalogueUITests` targets are included in the scheme.

Tests can also be run from Terminal after checking the available schemes and simulator destinations:

```bash
xcodebuild -list -project ProductCatalogue.xcodeproj
```

Then use the actual scheme and an installed simulator destination:

```bash
xcodebuild test \
  -project ProductCatalogue.xcodeproj \
  -scheme ProductCatalogue \
  -destination 'platform=iOS Simulator,name=<Simulator Name>'
```

Replace `<Simulator Name>` with a simulator installed on the machine.

## DummyJSON API endpoints

The application uses the DummyJSON Products API.

| Use case | HTTP method | Endpoint |
|---|---|---|
| Fetch products | GET | `https://dummyjson.com/products?limit={limit}&skip={skip}` |
| Fetch one product | GET | `https://dummyjson.com/products/{id}` |

Example requests:

```text
GET https://dummyjson.com/products?limit=20&skip=0
GET https://dummyjson.com/products/5
```

The product-list response is a JSON object containing:

- `products`: array of product objects.
- `total`: total number of available products.
- `skip`: number of records skipped.
- `limit`: maximum number of records requested.

The detail endpoint returns one product object.

See the official [DummyJSON Products documentation](https://dummyjson.com/docs/products) for the API contract and sample responses.

## Architecture: MVVM and data flow

The application follows an MVVM-oriented separation with a repository boundary and an API-client abstraction.

### Responsibilities

| Layer | Responsibility |
|---|---|
| View (SwiftUI) | Displays state and forwards user actions to the ViewModel |
| ViewModel | Coordinates presentation logic, starts asynchronous work, and exposes view state |
| Repository | Defines/implements product-data access and separates data retrieval from presentation |
| API client | Creates and executes HTTP requests and returns decoded data |
| API endpoint | Describes an endpoint and builds its `URLRequest` |
| Model | Represents decoded product and paginated response data |

### Product-list data flow

1. The user opens the product screen or requests another page.
2. The SwiftUI View calls the relevant ViewModel method.
3. The ViewModel invokes the repository.
4. The remote repository asks the injected API client to execute the endpoint.
5. The endpoint builds the `URLRequest`.
6. The API client performs the request and decodes the response.
7. The repository returns the result to the ViewModel.
8. The ViewModel updates its published/observable state.
9. SwiftUI refreshes the UI from the updated state.

### Product-detail data flow

1. The user selects a product.
2. The View forwards the selected product ID to the ViewModel or detail flow.
3. The ViewModel requests that product from the repository.
4. The repository calls the product-detail endpoint through the API client.
5. The decoded product is returned and the UI state is updated.

```text
SwiftUI View
    |
    v
ViewModel
    |
    v
Product Repository (protocol)
    |
    v
Remote Product Repository
    |
    v
APIClient (protocol)
    |
    v
URLSession-backed API client
    |
    v
DummyJSON API
```

Unit tests replace the URLSession-backed client with `MockApiClient`, so the repository can be tested without contacting DummyJSON.

## Folder structure

The repository contains these top-level project areas:

```text
ios-product-catalogue/
├── ProductCatalogue.xcodeproj/
├── ProductCatalogue/
│   └── Application source code
├── ProductCatalogueTests/
│   └── Unit tests and test doubles
├── ProductCatalogueUITests/
│   └── UI automation tests
├── .gitignore
└── README.md
```


```text
ProductCatalogue/
├── App / Application
├── Features / Products
│   ├── Views
│   ├── ViewModels
│   └── Models
├── Data
│   ├── Repositories
│   └── Services
└── Networking
    ├── APIClient
    ├── APIEndpoint
    └── NetworkError

ProductCatalogueTests/
├── Mocks
│   └── MockApiClient
└── Repositories
    └── RemoteProductRepositoryTests

ProductCatalogueUITests/
└── UI test cases
```

## Dependency injection and key design decisions

### Protocol-based API client

The repository depends on an API-client abstraction rather than constructing a concrete networking client internally. This keeps the repository independent of the transport implementation.

### Constructor injection

The remote repository receives its API client through its initializer:

```swift
let repository = RemoteProductRepository(apiClient: apiClient)
```

Production composition supplies the real API client. Tests supply `MockApiClient`.

### Why inject dependencies?

- Avoids tightly coupling the repository to `URLSession` or a concrete API client.
- Makes success and failure responses controllable in tests.
- Allows repository tests to run without network access.
- Makes it easier to replace the transport implementation.

### Mock actor

`MockApiClient` is implemented as an actor because it records requested URLs in mutable state. Actor isolation protects access to that state when asynchronous tests call it.

The mock can be configured with response `Data` and an optional `NetworkError`. It records the endpoint URL, throws the configured error when present, or decodes the configured JSON into the requested generic `Decodable & Sendable` type.

### Other design decisions

- `async`/`await` is used for asynchronous request flow.
- `Decodable` models keep JSON parsing separate from UI code.
- Endpoint construction is separated from request execution.
- The repository is the boundary between the presentation layer and data access.
- Tests assert both returned data and the URL requested.

## Pagination

The product-list endpoint accepts `limit` and `skip` query parameters.

- `limit` controls the maximum number of products requested in one page.
- `skip` controls how many products are skipped before the next page.
- `total` indicates the total number of products available from the API.

For example:

| Page | `limit` | `skip` |
|---|---:|---:|
| First | 20 | 0 |
| Second | 20 | 20 |
| Third | 20 | 40 |

A typical next-page calculation is:

```swift
let nextSkip = currentSkip + limit
```

The ViewModel should avoid starting duplicate page requests and should stop requesting additional pages when the loaded item count reaches the API’s `total`. Confirm the exact loading, append/replace, and end-of-list behaviour in the current implementation.

## Error handling

The networking and repository layers should propagate meaningful errors rather than silently returning incomplete data.

Relevant failure categories include:

- Invalid URL or request construction failure.
- Non-success HTTP response.
- URLSession/network connectivity failure.
- JSON decoding failure.
- Explicit task cancellation.

The repository can translate lower-level errors into the application’s `NetworkError` cases while preserving cancellation semantics. The ViewModel should convert errors into a UI-friendly state or message.

Recommended verification points:

1. A successful HTTP response decodes into the expected model.
2. A non-2xx response is handled as a server/response error.
3. An unreachable host or offline connection is handled as a network error.
4. Malformed JSON or a mismatched JSON type is handled as a decoding error.
5. A cancelled task is not presented as an ordinary user-facing network failure.
6. A failed next-page request does not discard already-loaded products unless that is an explicit product decision.

Confirm the actual error enum and mapping in the source before relying on specific case names.

## XCTest strategy

Repository unit tests should verify repository behaviour independently from the real network.

The current test approach uses:

- `XCTestCase` test methods marked `async throws`.
- A `MockApiClient` injected into `RemoteProductRepository`.
- Inline JSON fixtures converted to `Data`.
- Assertions for decoded values.
- Captured request URLs to verify endpoint construction.

A repository test should not require a live DummyJSON response. This makes the test repeatable and isolates repository behaviour from network availability.

### Assertions used

- `XCTAssertEqual` for product count, IDs, titles, pagination metadata, and requested URLs.
- Additional assertions should cover empty results and error propagation.

## Mock API client implementation

The mock follows the same `APIclient` protocol as the production client.

Its configurable inputs are:

| Input/state | Purpose |
|---|---|
| `responseData: Data` | JSON fixture returned by the mock |
| `errorToThrow: NetworkError?` | Optional error used to simulate a failed request |
| `requestedURLs: [URL]` | Records the URLs built by requested endpoints |

Its request flow is:

1. Ask the endpoint to build a request.
2. Append the request URL to the captured URL list.
3. Throw the configured error if one was supplied.
4. Otherwise decode the fixture into the generic requested type.
5. Expose captured URLs through an actor-isolated method, read with `await` from outside the actor.

Keep mock fixtures type-compatible with the Swift models. For example, if `Product.price` is numeric, the JSON fixture must use a number (`699`), not a quoted string (`"699"`).

## Test status: completed and pending

The table below reflects the test code shared during development. Re-run the tests in the current checkout and update this table from the actual XCTest results before merging.

### Completed in the shared test implementation

| Test | Verification |
|---|---|
| Product-list success (`testFetechProductSuccessfully` in the shared snippet) | Decoded product count, ID, title, total, and list URL |
| Product-detail success (`testFetchProductDetailScreen`) | Decoded product ID and product-detail URL |

> The product-list test name in the shared code contains a spelling error (`Fetech`). Consider renaming it to `testFetchProductsSuccessfully` for clarity.

### Pending / recommended tests

| Test | Expected verification |
|---|---|
| Product-list network failure | Repository propagates/maps the configured network error |
| Product-detail network failure | Detail request failure is handled correctly |
| Invalid or malformed JSON | Decoding failure is surfaced |
| JSON type mismatch | Incorrect field types fail predictably |
| Empty product list | Empty result is returned without a crash |
| Pagination parameters | `limit` and `skip` are correct for subsequent pages |
| Pagination boundary | No further request after all products are loaded |
| Non-2xx HTTP response | Production API client handles unsuccessful status codes |
| ViewModel success | ViewModel exposes the loaded products and expected state |
| ViewModel failure | ViewModel exposes an appropriate error state |
| Loading state | Loading begins and ends correctly |
| Repeated page request | Duplicate concurrent page loads are prevented |
| UI tests | Main user journeys are verified in the simulator |

Only mark a test as completed after it has been implemented and run successfully.

## Git branching strategy and commit history

Use a small feature-branch workflow to keep changes isolated.

### Suggested branch naming

- `main` — stable integration branch.
- `feature/<short-description>` — application features.
- `testing/<short-description>` — test additions and test-related changes.
- `bugfix/<short-description>` — defect fixes.

Example branch:

```bash
git switch -c testing/product-catalogue
```

### Suggested workflow

```bash
# Check the current branch and working tree
git status
git branch --show-current

# Stage changes
git add .

# Review what is staged
git diff --cached

# Commit with a descriptive message
git commit -m "Add product catalogue repository unit tests"

# Push the branch and set its upstream
git push -u origin testing/product-catalogue
```

Open a pull request from the testing/feature branch into `Develop` after reviewing the diff and test results. Do not commit directly to `main` unless that is the repository's agreed workflow.

### Commit history instructions

Inspect commit history with:

```bash
# Recent commits, one line each
git log --oneline --decorate -10

# Branch graph
git log --oneline --graph --decorate --all

# Files changed in each commit
git log --stat

# Changes introduced by a commit
git show --stat <commit-sha>
```

Keep commits focused and use messages that describe the change, for example:

```text
Add product API endpoint abstraction
Implement remote product repository
Add mock API client for repository tests
Add product repository success tests
Document project setup and architecture
```

These are suggested message examples, not a claim that these commits already exist. The repository's actual history is available through `git log`.

## Known limitations and remaining verifications

- DummyJSON is a sample API; its data and availability are outside this application's control.
- The app requires network access when using the production API client.
- The exact Xcode version and iOS deployment target must be read from the project settings.
- The exact source-file tree should be checked against the Xcode project; the logical grouping above is explanatory.
- The complete UI feature set and accessibility behaviour have not been verified from this README review.
- Repository success tests have been shared; failure-path, pagination-boundary, ViewModel, and UI test coverage remains to be confirmed.
- Confirm that cancellation is propagated rather than converted into a generic network error.
- Confirm that a failed pagination request preserves previously loaded products.
- Confirm the actual Git branches, remote tracking configuration, and commit history with Git commands before documenting them as completed.
- No CI workflow or automated coverage threshold is claimed here; add one only after it exists and has been verified.

## References

- [DummyJSON Products API](https://dummyjson.com/docs/products)
- [Apple XCTest documentation](https://developer.apple.com/documentation/xctest)
- [Swift concurrency documentation](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/concurrency/)
