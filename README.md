# MovieApp (Flutter + Riverpod)

A Movie flutter app that fetches data from
`https://reactnative.dev/movies.json` and shows a **movie list** screen and a
**movie detail** screen. Clean Architecture layering, with **Riverpod** for
both state management and dependency injection.

## Tech stack

| Concern         | Choice                                    |
|-----------------|-------------------------------------------|
| State mgmt      | `flutter_riverpod` (`AsyncNotifier`, `AsyncValue`) |
| Dependency inj. | Riverpod providers                        |
| Architecture    | Clean Architecture (data/domain/presentation) |
| Networking      | `dio` + LogInterceptor                    |
| Navigation      | `go_router`                               |
| Equality        | `equatable`                               |

