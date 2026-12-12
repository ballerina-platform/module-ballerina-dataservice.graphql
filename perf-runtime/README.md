# Runtime for the GraphQL engine load tests

The packages under `bala/` are builds of `ballerina/graphql` (module-ballerina-graphql):

- `_gq_p0`, `_gq_p1`, `_gq_p2`, `_gq_p3` and `_gq_pi` run the queries of `_gq_b0`, `_gq_o1`, `_gq_o2`, `_gq_o3` and `_gq_bi` on the same engines, without the computed `placedOn` field.
- 1.19.30: `master` (e4c32b71) with both alternatives to #2629, 6eea3257 and c8de1577 merged (`_gq_o3`).
- 1.19.29: `master` (e4c32b71) with field getters in the parent's strand, c8de1577 (#2641, `_gq_o2`).
- 1.19.28: `master` (e4c32b71) with direct calls without the field object, 6eea3257 (#2640, `_gq_o1`).
- 1.19.27: `master` (eebae294) with #2629 at c4574163, for a service with `inline` (`_gq_bi`) and without (`_gq_bn`).
- 1.19.26: `master` (eebae294) with #2634 at 662a386d and #2632 at 07dd1d2f (`_gq_bt`).
- 1.19.25: `master` (eebae294) with #2634 at 662a386d (`_gq_bp`).
- 1.19.24: `master` (eebae294) (`_gq_b0`).
- 1.19.23: `master` (e1299618), for a service without `inline` (`_gq_m0`).
- 1.19.22: `master` (e1299618) with #2629 at 533d0d82, for a service with `inline` (`_gq_mi`) and without
  (`_gq_mn`).
- 1.19.21: 1.19.20 without #2629, for a service without `inline` (`_gq_nn`).
- 1.19.20: `master` with #2624 merged (f4ea81db), and #2637, #2636, #2626 after review, #2629, #2634 and #2632 on top,
  with the `lang.regexp` import that none of them uses removed (`_gq_nt`).
- 1.19.19: 1.19.17 with the exact-text document cache key of the closed #2632, also used for the validated operations
  (`_gq_ft`).
- 1.19.18: 1.19.17 with the operation rebuild and argument hash skips of the closed #2635, without its strand change
  (`_gq_fo`).
- 1.19.17: 1.19.16 with #2634 (a validated operation of a cached document reused with other variable values, keyed by the
  normal cache key) (`_gq_fy`).
- 1.19.16: `master` with #2637, #2636, #2624, #2626 (with the field map of #2625) and #2629, and the `lang.regexp` import
  that none of them uses removed (`_gq_fx`).
- 1.19.3: `master` (da8745de), unchanged.
- 1.19.11: 1.19.9 with `@graphql:ResourceConfig {inline: true}`: an annotated resolver runs in the strand of its
  parent, and one without arguments, interceptors, cache or prefetch method is called without a field object
  (`_gq_inl`, `_gq_inl_rec`).
- 1.19.10: 1.19.11 with the call without a field object turned off, so an annotated resolver only runs in the strand of
  its parent (`_gq_inl_a`).
- 1.19.9: 1.19.5 with fewer type tests and field searches for each field (`_gq_f`).
- 1.19.8: `master` with the field of an object type looked up by name alone (`_gq_b_only`).
- 1.19.7: 1.19.5 with the isolated methods of isolated objects called as concurrency-safe, so they run without the
  lock of non-isolated code (`_gq_d`). `_gq_e` is `_gq_d` with the root service and its resolvers marked `isolated`.
- 1.19.6: 1.19.5 with the characters of a name read without a type test for each (`_gq_c`).
- 1.19.5: 1.19.4 with the field of an object type looked up by name (`_gq_b`).
- 1.19.4: `master` with the resource methods of a service type cached, and the default prefetch method name built
  without a regular expression.

The `Perf runtime` workflow adds them to the runtime artifact of `main` and uploads the result, which the load-test
workflow takes as its distribution. The `ds_graphql_*_gq_*` tests keep one version each through their
`Dependencies.toml`: `_gq_base` 1.19.3 and `_gq_a` 1.19.4.

Packages for the GraphQL against HTTP comparison (`ds_graphql_mysql_gq_vs`, `ds_http_mysql_vs`):

- `ballerinax/persist.sql` 1.8.3: persist.sql#141 (to-many relations read in batches) at fefb83f; its native jar is in each
  test's `libs/`.
- `ballerina/dataservice.http` 0.1.1: the released HTTP data service, which the runtime of this repo does not hold.
