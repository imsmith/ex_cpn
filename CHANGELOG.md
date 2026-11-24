# Changelog

## v0.2.0 (unreleased)

Breaking.

- `ExCpn.Instance` no longer retries or retires transitions. `max_retries`
  is gone. A failed or crashed action puts the instance in a terminal
  `:failed` state with the marking intact; `await_quiescent/2` returns there
  too. Journal event is now `{:failed, name, binding, reason}`.
- `retry` guards are delegated to the host `:guard` function like `shell` and
  `http`; the host owns attempt counts, as the grammar always intended.
- `ExCpn.Marking.enabled/3` drops the `:skip` option.

## v0.1.0 (2026-11-12)

Initial release.

- Parse and encode `cpn-spec 1.0` nets (`.cpn.tcl`): typed places, `init`
  tokens, transitions with `in`/`out` arcs, `local`/`shell`/`http`/`retry`
  guards, `priority`, `label`. No runtime dependencies.
- `ExCpn.Validator`: unknown places, duplicate names, bad guard targets,
  `retry` naming a missing transition, `local` guard syntax, unreferenced
  places.
- `ExCpn.Expr`: the Tcl `expr` subset used by `local` guards.
- `ExCpn.Marking`: pure token-game semantics with priority ordering and
  fair rotation so self-loops cannot starve siblings.
- `ExCpn.Instance`: `gen_statem` runner with host-bound actions under a
  `Task.Supervisor`, retry budgets feeding `retry` guards, and a journal
  callback.
