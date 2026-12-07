# Ballerina Data Service GraphQL Library

## Overview

A data service exposes the tables of a database as a GraphQL API, with no hand-written service code. `bal persist` generates it from a persist model, and the `ballerina/dataservice.graphql` package is its GraphQL runtime. Generated GraphQL services call it to build their queries, map errors and check auth, so fixes reach them without regeneration.

### Key Features

- Filter and sort input types shared by every generated service, and the queries of lists and relations built from them
- GraphQL errors that carry the data service error category in `extensions.code`
- An authenticator that checks Basic, JWT and OAuth2 credentials before a document is parsed, and the scope checks of each root field and relation
- The runtime settings: port, listener, CORS, query depth and complexity limits, auth and page sizes

### When to use

Use a data service when the API is the tables as they are: create, read, update and delete, with filters, sorting, paging, relations and auth scopes. For custom business logic, a response shaped differently from the tables, or an operation that spans entities, write an `http` or `graphql` service that calls the generated persist client instead, as `ballerinax/persist.sql` shows. A service of the same protocol in the same package can attach to the generated `dataserviceListener` under another base path, so both are served on one port.

## Quick start

The package is used by generated code, not imported by hand. For an existing database, `bal persist pull --dataservice graphql` creates the model from its tables and enables the data service in one step; see `ballerina/tool.persist`. For a new model:

1. Add the persist entry with a GraphQL data service to the package:

    ```bash
    bal persist add --datastore h2 --dataservice graphql
    ```

2. Annotate each entity to expose in `persist/model.bal` with `@dataservice:Expose`.

3. Build and run the package. The service is served on port `9090` under `/graphql`, with GraphiQL at `/graphiql`:

    ```bash
    bal run
    curl localhost:9090/graphql -H 'Content-Type: application/json' -d '{"query": "{ employees { items { id name } hasMore } }"}'
    ```

A field that fails is `null`, with an entry in `errors` that names the error category:

```json
{"errors": [{"message": "A record with the key '99' does not exist for the entity 'Employee'.", "path": ["employee"], "extensions": {"code": "NOT_FOUND"}}], "data": {"employee": null}}
```

The runtime settings go in the `[dataserviceConfig]` table of `Config.toml`, such as `port`, and `allowOrigins` under `[dataserviceConfig.serviceConfig.cors]` for a browser application on another origin.

To require credentials, set `auth = true` in the `[tool.persist.options.dataservice]` table of `Ballerina.toml`, and give at least one provider in `Config.toml`. Each action then requires the scope `<collection>:<action>`, such as `employees:read`, unless `scopes` of `@dataservice:Expose` names others. For example, Basic auth with a file user store:

```toml
[[dataserviceConfig.serviceConfig.auth]]
[dataserviceConfig.serviceConfig.auth.fileUserStoreConfig]

[[ballerina.auth.users]]
username = "reader"
password = "<password>"
scopes = ["employees:read"]
```

## The generated GraphQL schema

For an entity `Employee` with the key `id`:

| Operation | Root field |
|---|---|
| List | `employees(filter: EmployeeFilter, sort: [EmployeeSort!], size: Int, offset: Int): EmployeeList` |
| Get one | `employee(id: Int!): EmployeeObject` |
| Create | `createEmployee(input: EmployeeInsertInput!): EmployeeObject` and `createEmployees(input: [EmployeeInsertInput!]!): EmployeeList` |
| Update | `updateEmployee(id: Int!, input: EmployeeUpdateInput!): EmployeeObject` |
| Delete | `deleteEmployee(id: Int!): EmployeeObject` |

A list is `{items, hasMore}`. A relation is a field of the object type, such as `department` or `assignments`, read one level deep. A relation is served only when both of its entities are exposed and allow read. An operation that `@dataservice:Expose` does not allow is not in the schema, and a schema without create, update and delete has no mutations.

```graphql
query {
    employees(filter: {name: {startsWith: "A"}, hiredOn: {gte: "2024-01-01"}}, sort: [{hiredOn: DESC}], size: 20, offset: 40) {
        items { id name department { name } }
        hasMore
    }
}

mutation {
    updateEmployee(id: 1, input: {name: "Alice"}) { id name }
}
```

The filter operators are `eq`, `ne`, `anyOf`, `lt`, `lte`, `gt`, `gte`, `contains`, `startsWith` and `isNull`. Without `size`, a page holds `pageSize` records, `100` by default, and `size` is at most `maxPageSize`, `1000` by default; both are runtime settings.

For the details, see the [specification](https://github.com/ballerina-platform/module-ballerina-dataservice.graphql/blob/main/docs/spec/spec.md).
