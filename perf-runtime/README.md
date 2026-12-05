# Runtime for the GraphQL engine load tests

The packages under `bala/` are builds of `ballerina/graphql` (module-ballerina-graphql):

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
