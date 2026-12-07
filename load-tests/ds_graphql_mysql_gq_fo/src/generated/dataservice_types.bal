// AUTO-GENERATED FILE. DO NOT MODIFY.

// This file is an auto-generated file by Ballerina persistence layer for model.
// It should not be modified by hand.

import ballerina/dataservice;
import ballerina/dataservice.graphql as dsGraphql;
import ballerina/graphql;
import ballerina/persist;
import ballerina/time;

# A customer.
public isolated service class CustomerObject {
    private final readonly & Customer row;

    isolated function init(Customer row) {
        self.row = row.cloneReadOnly();
    }

    # The `id` field of `Customer`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get id() returns int => self.row.id;

    # The `name` field of `Customer`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get name() returns string => self.row.name;

    # The `email` field of `Customer`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get email() returns string => self.row.email;

    # The `country` field of `Customer`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get country() returns string => self.row.country;

    # The `tier` field of `Customer`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get tier() returns int => self.row.tier;

    # Gets the orders of a customer.
    #
    # + filter - The conditions that the orders match
    # + sort - The order of the orders; each entry names one field
    # + size - The number of orders in the page
    # + offset - The number of orders to skip
    # + return - A page of the orders, or the error
    @graphql:ResourceConfig {complexity: 20}
    isolated resource function get orders(SalesOrderFilter? filter = (), SalesOrderSort[]? sort = (),
            int? size = (), int? offset = ()) returns SalesOrderRelatedList?|error {
        dataservice:Query query = check dsGraphql:toRelatedQuery(dataserviceCustomerEntity, "orders", self.row,
                dataservicePageConfig, filter, sort, size, offset);
        stream<SalesOrder, persist:Error?> rows = dataserviceClient->/salesorders(SalesOrder,
            whereClause = query.whereClause, orderByClause = query.orderByClause,
            limitClause = query.limitClause, offsetClause = query.offsetClause
        );
        SalesOrder[]|persist:Error items = from SalesOrder item in rows
            select item;
        if items is persist:Error {
            return dsGraphql:toListError(items, "Customer", "get related");
        }
        boolean hasMore = dataservice:trimToPage(items, query);
        return {items: from SalesOrder item in items
                select new SalesOrderRelatedObject(item), hasMore};
    }
}

# A page of customers.
#
# + items - The customers
# + hasMore - Whether records exist after this page
public type CustomerList record {
    CustomerObject[] items;
    boolean hasMore;
};

# A customer, as a related record: its own fields and no relation fields.
public isolated service class CustomerRelatedObject {
    private final readonly & Customer row;

    isolated function init(Customer row) {
        self.row = row.cloneReadOnly();
    }

    # The `id` field of `Customer`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get id() returns int => self.row.id;

    # The `name` field of `Customer`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get name() returns string => self.row.name;

    # The `email` field of `Customer`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get email() returns string => self.row.email;

    # The `country` field of `Customer`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get country() returns string => self.row.country;

    # The `tier` field of `Customer`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get tier() returns int => self.row.tier;
}

# The conditions that customers match; every condition set must hold.
public type CustomerFilter record {|
    # The conditions on `id`
    dsGraphql:IntFilter? id;
    # The conditions on `name`
    dsGraphql:StringFilter? name;
    # The conditions on `email`
    dsGraphql:StringFilter? email;
    # The conditions on `country`
    dsGraphql:StringFilter? country;
    # The conditions on `tier`
    dsGraphql:IntFilter? tier;
|};

# One entry of the order of customers; set exactly one field.
public type CustomerSort record {|
    # Sorts by `id`
    dsGraphql:SortDirection? id;
    # Sorts by `name`
    dsGraphql:SortDirection? name;
    # Sorts by `email`
    dsGraphql:SortDirection? email;
    # Sorts by `country`
    dsGraphql:SortDirection? country;
    # Sorts by `tier`
    dsGraphql:SortDirection? tier;
|};

# The fields to create a customer with.
public type CustomerInsertInput record {|
    # The `id` field of `Customer`
    int id;
    # The `name` field of `Customer`
    string name;
    # The `email` field of `Customer`
    string email;
    # The `country` field of `Customer`
    string country;
    # The `tier` field of `Customer`
    int tier;
|};

# The fields to change in a customer; a field left out or set to `null` is not changed.
public type CustomerUpdateInput record {|
    # The `name` field of `Customer`
    string? name;
    # The `email` field of `Customer`
    string? email;
    # The `country` field of `Customer`
    string? country;
    # The `tier` field of `Customer`
    int? tier;
|};

# The fields of `Customer` that callers can see.
final readonly & dataservice:Field[] dataserviceCustomerFields = [
    {name: "id", column: "id", 'type: dataservice:INT, key: true},
    {name: "name", column: "name", 'type: dataservice:STRING},
    {name: "email", column: "email", 'type: dataservice:STRING},
    {name: "country", column: "country", 'type: dataservice:STRING},
    {name: "tier", column: "tier", 'type: dataservice:INT}
];

# The description of `Customer` that `ballerina/dataservice` builds queries from.
final dataservice:Entity dataserviceCustomerEntity = {
    name: "Customer",
    collection: "customers",
    'resource: "customers",
    datastore: dataservice:MYSQL,
    fields: dataserviceCustomerFields,
    relations: [
        {
            'field: "orders",
            many: true,
            fields: ["id"],
            targetFields: ["customerId"],
            target: {
                name: "SalesOrder",
                collection: "salesOrders",
                'resource: "salesorders",
                datastore: dataservice:MYSQL,
                fields: dataserviceSalesOrderFields
            }
        }
    ]
};

isolated function transformInputToCustomerInsert(CustomerInsertInput value) returns CustomerInsert {
    return {id: value.id, name: value.name, email: value.email, country: value.country, tier: value.tier};
}

isolated function transformInputToCustomerUpdate(CustomerUpdateInput value) returns CustomerUpdate|dsGraphql:Error {
    CustomerUpdate update = {};
    string? name = value.name;
    if name !is () {
        update.name = name;
    }
    string? email = value.email;
    if email !is () {
        update.email = email;
    }
    string? country = value.country;
    if country !is () {
        update.country = country;
    }
    int? tier = value.tier;
    if tier !is () {
        update.tier = tier;
    }
    return update;
}

# A sales order.
public isolated service class SalesOrderObject {
    private final readonly & SalesOrder row;

    isolated function init(SalesOrder row) {
        self.row = row.cloneReadOnly();
    }

    # The `id` field of `SalesOrder`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get id() returns int => self.row.id;

    # The `status` field of `SalesOrder`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get status() returns string => self.row.status;

    # The `total` field of `SalesOrder`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get total() returns decimal => self.row.total;

    # The `placedOn` field of `SalesOrder`, as an ISO 8601 date
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get placedOn() returns string => dataservice:dateToString(self.row.placedOn);

    # The key of the related 'Customer'.
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get customerId() returns int => self.row.customerId;

    isolated function prefetchCustomer(graphql:Context ctx) {
        ctx.getDataLoader("SalesOrder.customer").add({"customerId": self.row.customerId});
    }

    # Gets the customer of a sales order.
    #
    # + ctx - The request context, which holds the dataloader of the relation
    # + return - The customer, `()` when there is none, or the error
    @graphql:ResourceConfig {prefetchMethodName: "prefetchCustomer"}
    isolated resource function get customer(graphql:Context ctx) returns CustomerRelatedObject?|error {
        Customer? row = check ctx.getDataLoader("SalesOrder.customer").get({"customerId": self.row.customerId});
        return row is Customer ? new (row) : ();
    }

    # Gets the items of a sales order.
    #
    # + filter - The conditions that the items match
    # + sort - The order of the items; each entry names one field
    # + size - The number of items in the page
    # + offset - The number of items to skip
    # + return - A page of the items, or the error
    @graphql:ResourceConfig {complexity: 20}
    isolated resource function get items(OrderItemFilter? filter = (), OrderItemSort[]? sort = (),
            int? size = (), int? offset = ()) returns OrderItemRelatedList?|error {
        dataservice:Query query = check dsGraphql:toRelatedQuery(dataserviceSalesOrderEntity, "items", self.row,
                dataservicePageConfig, filter, sort, size, offset);
        stream<OrderItem, persist:Error?> rows = dataserviceClient->/orderitems(OrderItem,
            whereClause = query.whereClause, orderByClause = query.orderByClause,
            limitClause = query.limitClause, offsetClause = query.offsetClause
        );
        OrderItem[]|persist:Error items = from OrderItem item in rows
            select item;
        if items is persist:Error {
            return dsGraphql:toListError(items, "SalesOrder", "get related");
        }
        boolean hasMore = dataservice:trimToPage(items, query);
        return {items: from OrderItem item in items
                select new OrderItemRelatedObject(item), hasMore};
    }
}

# A page of sales orders.
#
# + items - The sales orders
# + hasMore - Whether records exist after this page
public type SalesOrderList record {
    SalesOrderObject[] items;
    boolean hasMore;
};

# A sales order, as a related record: its own fields and no relation fields.
public isolated service class SalesOrderRelatedObject {
    private final readonly & SalesOrder row;

    isolated function init(SalesOrder row) {
        self.row = row.cloneReadOnly();
    }

    # The `id` field of `SalesOrder`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get id() returns int => self.row.id;

    # The `status` field of `SalesOrder`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get status() returns string => self.row.status;

    # The `total` field of `SalesOrder`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get total() returns decimal => self.row.total;

    # The `placedOn` field of `SalesOrder`, as an ISO 8601 date
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get placedOn() returns string => dataservice:dateToString(self.row.placedOn);

    # The key of the related 'Customer'.
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get customerId() returns int => self.row.customerId;
}

# A page of related sales orders.
#
# + items - The sales orders
# + hasMore - Whether records exist after this page; read them with `offset`
public type SalesOrderRelatedList record {
    SalesOrderRelatedObject[] items;
    boolean hasMore;
};

# The conditions that sales orders match; every condition set must hold.
public type SalesOrderFilter record {|
    # The conditions on `id`
    dsGraphql:IntFilter? id;
    # The conditions on `status`
    dsGraphql:StringFilter? status;
    # The conditions on `total`
    dsGraphql:DecimalFilter? total;
    # The conditions on `placedOn`
    dsGraphql:DateFilter? placedOn;
    # The conditions on `customerId`
    dsGraphql:IntFilter? customerId;
|};

# One entry of the order of sales orders; set exactly one field.
public type SalesOrderSort record {|
    # Sorts by `id`
    dsGraphql:SortDirection? id;
    # Sorts by `status`
    dsGraphql:SortDirection? status;
    # Sorts by `total`
    dsGraphql:SortDirection? total;
    # Sorts by `placedOn`
    dsGraphql:SortDirection? placedOn;
    # Sorts by `customerId`
    dsGraphql:SortDirection? customerId;
|};

# The fields to create a sales order with.
public type SalesOrderInsertInput record {|
    # The `id` field of `SalesOrder`
    int id;
    # The `status` field of `SalesOrder`
    string status;
    # The `total` field of `SalesOrder`
    decimal total;
    # The `placedOn` field of `SalesOrder`, as an ISO 8601 date
    string placedOn;
    # The key of the related 'Customer'.
    int customerId;
|};

# The fields to change in a sales order; a field left out or set to `null` is not changed.
public type SalesOrderUpdateInput record {|
    # The `status` field of `SalesOrder`
    string? status;
    # The `total` field of `SalesOrder`
    decimal? total;
    # The `placedOn` field of `SalesOrder`, as an ISO 8601 date
    string? placedOn;
    # The key of the related 'Customer'.
    int? customerId;
|};

# The fields of `SalesOrder` that callers can see.
final readonly & dataservice:Field[] dataserviceSalesOrderFields = [
    {name: "id", column: "id", 'type: dataservice:INT, key: true},
    {name: "status", column: "status", 'type: dataservice:STRING},
    {name: "total", column: "total", 'type: dataservice:DECIMAL},
    {name: "placedOn", column: "placedOn", 'type: dataservice:DATE},
    {name: "customerId", column: "customerId", 'type: dataservice:INT}
];

# The description of `SalesOrder` that `ballerina/dataservice` builds queries from.
final dataservice:Entity dataserviceSalesOrderEntity = {
    name: "SalesOrder",
    collection: "salesOrders",
    'resource: "salesorders",
    datastore: dataservice:MYSQL,
    fields: dataserviceSalesOrderFields,
    relations: [
        {
            'field: "customer",
            many: false,
            fields: ["customerId"],
            targetFields: ["id"],
            target: {
                name: "Customer",
                collection: "customers",
                'resource: "customers",
                datastore: dataservice:MYSQL,
                fields: dataserviceCustomerFields
            }
        },
        {
            'field: "items",
            many: true,
            fields: ["id"],
            targetFields: ["salesorderId"],
            target: {
                name: "OrderItem",
                collection: "orderItems",
                'resource: "orderitems",
                datastore: dataservice:MYSQL,
                fields: dataserviceOrderItemFields
            }
        }
    ]
};

isolated function transformInputToSalesOrderInsert(SalesOrderInsertInput value) returns SalesOrderInsert|dsGraphql:Error {
    time:Date|dataservice:ConversionError placedOn = dataservice:dateFromString(value.placedOn);
    if placedOn is dataservice:ConversionError {
        return dsGraphql:toInvalidInput(placedOn, "SalesOrder", "placedOn");
    }
    return {id: value.id, status: value.status, total: value.total, placedOn, customerId: value.customerId};
}

isolated function transformInputToSalesOrderUpdate(SalesOrderUpdateInput value) returns SalesOrderUpdate|dsGraphql:Error {
    SalesOrderUpdate update = {};
    string? status = value.status;
    if status !is () {
        update.status = status;
    }
    decimal? total = value.total;
    if total !is () {
        update.total = total;
    }
    string? placedOnText = value.placedOn;
    if placedOnText !is () {
        time:Date|dataservice:ConversionError placedOn = dataservice:dateFromString(placedOnText);
        if placedOn is dataservice:ConversionError {
            return dsGraphql:toInvalidInput(placedOn, "SalesOrder", "placedOn");
        }
        update.placedOn = placedOn;
    }
    int? customerId = value.customerId;
    if customerId !is () {
        update.customerId = customerId;
    }
    return update;
}

# An order item.
public isolated service class OrderItemObject {
    private final readonly & OrderItem row;

    isolated function init(OrderItem row) {
        self.row = row.cloneReadOnly();
    }

    # The `id` field of `OrderItem`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get id() returns int => self.row.id;

    # The `sku` field of `OrderItem`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get sku() returns string => self.row.sku;

    # The `quantity` field of `OrderItem`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get quantity() returns int => self.row.quantity;

    # The `price` field of `OrderItem`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get price() returns decimal => self.row.price;

    # The key of the related 'SalesOrder'.
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get salesorderId() returns int => self.row.salesorderId;

    # The key of the related 'Product'.
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get productId() returns int => self.row.productId;

    isolated function prefetchSalesOrder(graphql:Context ctx) {
        ctx.getDataLoader("OrderItem.salesOrder").add({"salesorderId": self.row.salesorderId});
    }

    # Gets the sales order of an order item.
    #
    # + ctx - The request context, which holds the dataloader of the relation
    # + return - The sales order, `()` when there is none, or the error
    @graphql:ResourceConfig {prefetchMethodName: "prefetchSalesOrder"}
    isolated resource function get salesOrder(graphql:Context ctx) returns SalesOrderRelatedObject?|error {
        SalesOrder? row = check ctx.getDataLoader("OrderItem.salesOrder").get({"salesorderId": self.row.salesorderId});
        return row is SalesOrder ? new (row) : ();
    }

    isolated function prefetchProduct(graphql:Context ctx) {
        ctx.getDataLoader("OrderItem.product").add({"productId": self.row.productId});
    }

    # Gets the product of an order item.
    #
    # + ctx - The request context, which holds the dataloader of the relation
    # + return - The product, `()` when there is none, or the error
    @graphql:ResourceConfig {prefetchMethodName: "prefetchProduct"}
    isolated resource function get product(graphql:Context ctx) returns ProductRelatedObject?|error {
        Product? row = check ctx.getDataLoader("OrderItem.product").get({"productId": self.row.productId});
        return row is Product ? new (row) : ();
    }
}

# A page of order items.
#
# + items - The order items
# + hasMore - Whether records exist after this page
public type OrderItemList record {
    OrderItemObject[] items;
    boolean hasMore;
};

# An order item, as a related record: its own fields and no relation fields.
public isolated service class OrderItemRelatedObject {
    private final readonly & OrderItem row;

    isolated function init(OrderItem row) {
        self.row = row.cloneReadOnly();
    }

    # The `id` field of `OrderItem`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get id() returns int => self.row.id;

    # The `sku` field of `OrderItem`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get sku() returns string => self.row.sku;

    # The `quantity` field of `OrderItem`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get quantity() returns int => self.row.quantity;

    # The `price` field of `OrderItem`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get price() returns decimal => self.row.price;

    # The key of the related 'SalesOrder'.
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get salesorderId() returns int => self.row.salesorderId;

    # The key of the related 'Product'.
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get productId() returns int => self.row.productId;
}

# A page of related order items.
#
# + items - The order items
# + hasMore - Whether records exist after this page; read them with `offset`
public type OrderItemRelatedList record {
    OrderItemRelatedObject[] items;
    boolean hasMore;
};

# The conditions that order items match; every condition set must hold.
public type OrderItemFilter record {|
    # The conditions on `id`
    dsGraphql:IntFilter? id;
    # The conditions on `sku`
    dsGraphql:StringFilter? sku;
    # The conditions on `quantity`
    dsGraphql:IntFilter? quantity;
    # The conditions on `price`
    dsGraphql:DecimalFilter? price;
    # The conditions on `salesorderId`
    dsGraphql:IntFilter? salesorderId;
    # The conditions on `productId`
    dsGraphql:IntFilter? productId;
|};

# One entry of the order of order items; set exactly one field.
public type OrderItemSort record {|
    # Sorts by `id`
    dsGraphql:SortDirection? id;
    # Sorts by `sku`
    dsGraphql:SortDirection? sku;
    # Sorts by `quantity`
    dsGraphql:SortDirection? quantity;
    # Sorts by `price`
    dsGraphql:SortDirection? price;
    # Sorts by `salesorderId`
    dsGraphql:SortDirection? salesorderId;
    # Sorts by `productId`
    dsGraphql:SortDirection? productId;
|};

# The fields to create an order item with.
public type OrderItemInsertInput record {|
    # The `id` field of `OrderItem`
    int id;
    # The `sku` field of `OrderItem`
    string sku;
    # The `quantity` field of `OrderItem`
    int quantity;
    # The `price` field of `OrderItem`
    decimal price;
    # The key of the related 'SalesOrder'.
    int salesorderId;
    # The key of the related 'Product'.
    int productId;
|};

# The fields to change in an order item; a field left out or set to `null` is not changed.
public type OrderItemUpdateInput record {|
    # The `sku` field of `OrderItem`
    string? sku;
    # The `quantity` field of `OrderItem`
    int? quantity;
    # The `price` field of `OrderItem`
    decimal? price;
    # The key of the related 'SalesOrder'.
    int? salesorderId;
    # The key of the related 'Product'.
    int? productId;
|};

# The fields of `OrderItem` that callers can see.
final readonly & dataservice:Field[] dataserviceOrderItemFields = [
    {name: "id", column: "id", 'type: dataservice:INT, key: true},
    {name: "sku", column: "sku", 'type: dataservice:STRING},
    {name: "quantity", column: "quantity", 'type: dataservice:INT},
    {name: "price", column: "price", 'type: dataservice:DECIMAL},
    {name: "salesorderId", column: "salesorderId", 'type: dataservice:INT},
    {name: "productId", column: "productId", 'type: dataservice:INT}
];

# The description of `OrderItem` that `ballerina/dataservice` builds queries from.
final dataservice:Entity dataserviceOrderItemEntity = {
    name: "OrderItem",
    collection: "orderItems",
    'resource: "orderitems",
    datastore: dataservice:MYSQL,
    fields: dataserviceOrderItemFields,
    relations: [
        {
            'field: "salesOrder",
            many: false,
            fields: ["salesorderId"],
            targetFields: ["id"],
            target: {
                name: "SalesOrder",
                collection: "salesOrders",
                'resource: "salesorders",
                datastore: dataservice:MYSQL,
                fields: dataserviceSalesOrderFields
            }
        },
        {
            'field: "product",
            many: false,
            fields: ["productId"],
            targetFields: ["id"],
            target: {
                name: "Product",
                collection: "products",
                'resource: "products",
                datastore: dataservice:MYSQL,
                fields: dataserviceProductFields
            }
        }
    ]
};

isolated function transformInputToOrderItemInsert(OrderItemInsertInput value) returns OrderItemInsert {
    return {id: value.id, sku: value.sku, quantity: value.quantity, price: value.price, salesorderId: value.salesorderId, productId: value.productId};
}

isolated function transformInputToOrderItemUpdate(OrderItemUpdateInput value) returns OrderItemUpdate|dsGraphql:Error {
    OrderItemUpdate update = {};
    string? sku = value.sku;
    if sku !is () {
        update.sku = sku;
    }
    int? quantity = value.quantity;
    if quantity !is () {
        update.quantity = quantity;
    }
    decimal? price = value.price;
    if price !is () {
        update.price = price;
    }
    int? salesorderId = value.salesorderId;
    if salesorderId !is () {
        update.salesorderId = salesorderId;
    }
    int? productId = value.productId;
    if productId !is () {
        update.productId = productId;
    }
    return update;
}

# A product.
public isolated service class ProductObject {
    private final readonly & Product row;

    isolated function init(Product row) {
        self.row = row.cloneReadOnly();
    }

    # The `id` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get id() returns int => self.row.id;

    # The `name` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get name() returns string => self.row.name;

    # The `description` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get description() returns string => self.row.description;

    # The `attr01` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get attr01() returns string => self.row.attr01;

    # The `attr02` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get attr02() returns string => self.row.attr02;

    # The `attr03` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get attr03() returns string => self.row.attr03;

    # The `attr04` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get attr04() returns string => self.row.attr04;

    # The `attr05` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get attr05() returns string => self.row.attr05;

    # The `attr06` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get attr06() returns string => self.row.attr06;

    # The `attr07` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get attr07() returns string => self.row.attr07;

    # The `attr08` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get attr08() returns string => self.row.attr08;

    # The `attr09` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get attr09() returns string => self.row.attr09;

    # The `attr10` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get attr10() returns string => self.row.attr10;

    # The `attr11` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get attr11() returns string => self.row.attr11;

    # The `attr12` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get attr12() returns string => self.row.attr12;

    # The `attr13` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get attr13() returns string => self.row.attr13;

    # The `attr14` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get attr14() returns string => self.row.attr14;

    # The `num01` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get num01() returns int => self.row.num01;

    # The `num02` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get num02() returns int => self.row.num02;

    # The `num03` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get num03() returns int => self.row.num03;

    # The `num04` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get num04() returns int => self.row.num04;

    # The `num05` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get num05() returns int => self.row.num05;

    # The `num06` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get num06() returns int => self.row.num06;

    # The `num07` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get num07() returns int => self.row.num07;

    # The `dec01` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get dec01() returns decimal => self.row.dec01;

    # The `dec02` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get dec02() returns decimal => self.row.dec02;

    # The `dec03` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get dec03() returns decimal => self.row.dec03;

    # The `dec04` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get dec04() returns decimal => self.row.dec04;

    # The `dec05` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get dec05() returns decimal => self.row.dec05;

    # The `dec06` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get dec06() returns decimal => self.row.dec06;

    # Gets the order items of a product.
    #
    # + filter - The conditions that the order items match
    # + sort - The order of the order items; each entry names one field
    # + size - The number of order items in the page
    # + offset - The number of order items to skip
    # + return - A page of the order items, or the error
    @graphql:ResourceConfig {complexity: 20}
    isolated resource function get orderItems(OrderItemFilter? filter = (), OrderItemSort[]? sort = (),
            int? size = (), int? offset = ()) returns OrderItemRelatedList?|error {
        dataservice:Query query = check dsGraphql:toRelatedQuery(dataserviceProductEntity, "orderItems", self.row,
                dataservicePageConfig, filter, sort, size, offset);
        stream<OrderItem, persist:Error?> rows = dataserviceClient->/orderitems(OrderItem,
            whereClause = query.whereClause, orderByClause = query.orderByClause,
            limitClause = query.limitClause, offsetClause = query.offsetClause
        );
        OrderItem[]|persist:Error items = from OrderItem item in rows
            select item;
        if items is persist:Error {
            return dsGraphql:toListError(items, "Product", "get related");
        }
        boolean hasMore = dataservice:trimToPage(items, query);
        return {items: from OrderItem item in items
                select new OrderItemRelatedObject(item), hasMore};
    }
}

# A page of products.
#
# + items - The products
# + hasMore - Whether records exist after this page
public type ProductList record {
    ProductObject[] items;
    boolean hasMore;
};

# A product, as a related record: its own fields and no relation fields.
public isolated service class ProductRelatedObject {
    private final readonly & Product row;

    isolated function init(Product row) {
        self.row = row.cloneReadOnly();
    }

    # The `id` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get id() returns int => self.row.id;

    # The `name` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get name() returns string => self.row.name;

    # The `description` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get description() returns string => self.row.description;

    # The `attr01` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get attr01() returns string => self.row.attr01;

    # The `attr02` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get attr02() returns string => self.row.attr02;

    # The `attr03` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get attr03() returns string => self.row.attr03;

    # The `attr04` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get attr04() returns string => self.row.attr04;

    # The `attr05` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get attr05() returns string => self.row.attr05;

    # The `attr06` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get attr06() returns string => self.row.attr06;

    # The `attr07` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get attr07() returns string => self.row.attr07;

    # The `attr08` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get attr08() returns string => self.row.attr08;

    # The `attr09` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get attr09() returns string => self.row.attr09;

    # The `attr10` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get attr10() returns string => self.row.attr10;

    # The `attr11` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get attr11() returns string => self.row.attr11;

    # The `attr12` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get attr12() returns string => self.row.attr12;

    # The `attr13` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get attr13() returns string => self.row.attr13;

    # The `attr14` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get attr14() returns string => self.row.attr14;

    # The `num01` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get num01() returns int => self.row.num01;

    # The `num02` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get num02() returns int => self.row.num02;

    # The `num03` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get num03() returns int => self.row.num03;

    # The `num04` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get num04() returns int => self.row.num04;

    # The `num05` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get num05() returns int => self.row.num05;

    # The `num06` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get num06() returns int => self.row.num06;

    # The `num07` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get num07() returns int => self.row.num07;

    # The `dec01` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get dec01() returns decimal => self.row.dec01;

    # The `dec02` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get dec02() returns decimal => self.row.dec02;

    # The `dec03` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get dec03() returns decimal => self.row.dec03;

    # The `dec04` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get dec04() returns decimal => self.row.dec04;

    # The `dec05` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get dec05() returns decimal => self.row.dec05;

    # The `dec06` field of `Product`
    # + return - The value
    @graphql:ResourceConfig {inline: true}
    isolated resource function get dec06() returns decimal => self.row.dec06;
}

# The conditions that products match; every condition set must hold.
public type ProductFilter record {|
    # The conditions on `id`
    dsGraphql:IntFilter? id;
    # The conditions on `name`
    dsGraphql:StringFilter? name;
    # The conditions on `description`
    dsGraphql:StringFilter? description;
    # The conditions on `attr01`
    dsGraphql:StringFilter? attr01;
    # The conditions on `attr02`
    dsGraphql:StringFilter? attr02;
    # The conditions on `attr03`
    dsGraphql:StringFilter? attr03;
    # The conditions on `attr04`
    dsGraphql:StringFilter? attr04;
    # The conditions on `attr05`
    dsGraphql:StringFilter? attr05;
    # The conditions on `attr06`
    dsGraphql:StringFilter? attr06;
    # The conditions on `attr07`
    dsGraphql:StringFilter? attr07;
    # The conditions on `attr08`
    dsGraphql:StringFilter? attr08;
    # The conditions on `attr09`
    dsGraphql:StringFilter? attr09;
    # The conditions on `attr10`
    dsGraphql:StringFilter? attr10;
    # The conditions on `attr11`
    dsGraphql:StringFilter? attr11;
    # The conditions on `attr12`
    dsGraphql:StringFilter? attr12;
    # The conditions on `attr13`
    dsGraphql:StringFilter? attr13;
    # The conditions on `attr14`
    dsGraphql:StringFilter? attr14;
    # The conditions on `num01`
    dsGraphql:IntFilter? num01;
    # The conditions on `num02`
    dsGraphql:IntFilter? num02;
    # The conditions on `num03`
    dsGraphql:IntFilter? num03;
    # The conditions on `num04`
    dsGraphql:IntFilter? num04;
    # The conditions on `num05`
    dsGraphql:IntFilter? num05;
    # The conditions on `num06`
    dsGraphql:IntFilter? num06;
    # The conditions on `num07`
    dsGraphql:IntFilter? num07;
    # The conditions on `dec01`
    dsGraphql:DecimalFilter? dec01;
    # The conditions on `dec02`
    dsGraphql:DecimalFilter? dec02;
    # The conditions on `dec03`
    dsGraphql:DecimalFilter? dec03;
    # The conditions on `dec04`
    dsGraphql:DecimalFilter? dec04;
    # The conditions on `dec05`
    dsGraphql:DecimalFilter? dec05;
    # The conditions on `dec06`
    dsGraphql:DecimalFilter? dec06;
|};

# One entry of the order of products; set exactly one field.
public type ProductSort record {|
    # Sorts by `id`
    dsGraphql:SortDirection? id;
    # Sorts by `name`
    dsGraphql:SortDirection? name;
    # Sorts by `description`
    dsGraphql:SortDirection? description;
    # Sorts by `attr01`
    dsGraphql:SortDirection? attr01;
    # Sorts by `attr02`
    dsGraphql:SortDirection? attr02;
    # Sorts by `attr03`
    dsGraphql:SortDirection? attr03;
    # Sorts by `attr04`
    dsGraphql:SortDirection? attr04;
    # Sorts by `attr05`
    dsGraphql:SortDirection? attr05;
    # Sorts by `attr06`
    dsGraphql:SortDirection? attr06;
    # Sorts by `attr07`
    dsGraphql:SortDirection? attr07;
    # Sorts by `attr08`
    dsGraphql:SortDirection? attr08;
    # Sorts by `attr09`
    dsGraphql:SortDirection? attr09;
    # Sorts by `attr10`
    dsGraphql:SortDirection? attr10;
    # Sorts by `attr11`
    dsGraphql:SortDirection? attr11;
    # Sorts by `attr12`
    dsGraphql:SortDirection? attr12;
    # Sorts by `attr13`
    dsGraphql:SortDirection? attr13;
    # Sorts by `attr14`
    dsGraphql:SortDirection? attr14;
    # Sorts by `num01`
    dsGraphql:SortDirection? num01;
    # Sorts by `num02`
    dsGraphql:SortDirection? num02;
    # Sorts by `num03`
    dsGraphql:SortDirection? num03;
    # Sorts by `num04`
    dsGraphql:SortDirection? num04;
    # Sorts by `num05`
    dsGraphql:SortDirection? num05;
    # Sorts by `num06`
    dsGraphql:SortDirection? num06;
    # Sorts by `num07`
    dsGraphql:SortDirection? num07;
    # Sorts by `dec01`
    dsGraphql:SortDirection? dec01;
    # Sorts by `dec02`
    dsGraphql:SortDirection? dec02;
    # Sorts by `dec03`
    dsGraphql:SortDirection? dec03;
    # Sorts by `dec04`
    dsGraphql:SortDirection? dec04;
    # Sorts by `dec05`
    dsGraphql:SortDirection? dec05;
    # Sorts by `dec06`
    dsGraphql:SortDirection? dec06;
|};

# The fields to create a product with.
public type ProductInsertInput record {|
    # The `id` field of `Product`
    int id;
    # The `name` field of `Product`
    string name;
    # The `description` field of `Product`
    string description;
    # The `attr01` field of `Product`
    string attr01;
    # The `attr02` field of `Product`
    string attr02;
    # The `attr03` field of `Product`
    string attr03;
    # The `attr04` field of `Product`
    string attr04;
    # The `attr05` field of `Product`
    string attr05;
    # The `attr06` field of `Product`
    string attr06;
    # The `attr07` field of `Product`
    string attr07;
    # The `attr08` field of `Product`
    string attr08;
    # The `attr09` field of `Product`
    string attr09;
    # The `attr10` field of `Product`
    string attr10;
    # The `attr11` field of `Product`
    string attr11;
    # The `attr12` field of `Product`
    string attr12;
    # The `attr13` field of `Product`
    string attr13;
    # The `attr14` field of `Product`
    string attr14;
    # The `num01` field of `Product`
    int num01;
    # The `num02` field of `Product`
    int num02;
    # The `num03` field of `Product`
    int num03;
    # The `num04` field of `Product`
    int num04;
    # The `num05` field of `Product`
    int num05;
    # The `num06` field of `Product`
    int num06;
    # The `num07` field of `Product`
    int num07;
    # The `dec01` field of `Product`
    decimal dec01;
    # The `dec02` field of `Product`
    decimal dec02;
    # The `dec03` field of `Product`
    decimal dec03;
    # The `dec04` field of `Product`
    decimal dec04;
    # The `dec05` field of `Product`
    decimal dec05;
    # The `dec06` field of `Product`
    decimal dec06;
|};

# The fields to change in a product; a field left out or set to `null` is not changed.
public type ProductUpdateInput record {|
    # The `name` field of `Product`
    string? name;
    # The `description` field of `Product`
    string? description;
    # The `attr01` field of `Product`
    string? attr01;
    # The `attr02` field of `Product`
    string? attr02;
    # The `attr03` field of `Product`
    string? attr03;
    # The `attr04` field of `Product`
    string? attr04;
    # The `attr05` field of `Product`
    string? attr05;
    # The `attr06` field of `Product`
    string? attr06;
    # The `attr07` field of `Product`
    string? attr07;
    # The `attr08` field of `Product`
    string? attr08;
    # The `attr09` field of `Product`
    string? attr09;
    # The `attr10` field of `Product`
    string? attr10;
    # The `attr11` field of `Product`
    string? attr11;
    # The `attr12` field of `Product`
    string? attr12;
    # The `attr13` field of `Product`
    string? attr13;
    # The `attr14` field of `Product`
    string? attr14;
    # The `num01` field of `Product`
    int? num01;
    # The `num02` field of `Product`
    int? num02;
    # The `num03` field of `Product`
    int? num03;
    # The `num04` field of `Product`
    int? num04;
    # The `num05` field of `Product`
    int? num05;
    # The `num06` field of `Product`
    int? num06;
    # The `num07` field of `Product`
    int? num07;
    # The `dec01` field of `Product`
    decimal? dec01;
    # The `dec02` field of `Product`
    decimal? dec02;
    # The `dec03` field of `Product`
    decimal? dec03;
    # The `dec04` field of `Product`
    decimal? dec04;
    # The `dec05` field of `Product`
    decimal? dec05;
    # The `dec06` field of `Product`
    decimal? dec06;
|};

# The fields of `Product` that callers can see.
final readonly & dataservice:Field[] dataserviceProductFields = [
    {name: "id", column: "id", 'type: dataservice:INT, key: true},
    {name: "name", column: "name", 'type: dataservice:STRING},
    {name: "description", column: "description", 'type: dataservice:STRING},
    {name: "attr01", column: "attr01", 'type: dataservice:STRING},
    {name: "attr02", column: "attr02", 'type: dataservice:STRING},
    {name: "attr03", column: "attr03", 'type: dataservice:STRING},
    {name: "attr04", column: "attr04", 'type: dataservice:STRING},
    {name: "attr05", column: "attr05", 'type: dataservice:STRING},
    {name: "attr06", column: "attr06", 'type: dataservice:STRING},
    {name: "attr07", column: "attr07", 'type: dataservice:STRING},
    {name: "attr08", column: "attr08", 'type: dataservice:STRING},
    {name: "attr09", column: "attr09", 'type: dataservice:STRING},
    {name: "attr10", column: "attr10", 'type: dataservice:STRING},
    {name: "attr11", column: "attr11", 'type: dataservice:STRING},
    {name: "attr12", column: "attr12", 'type: dataservice:STRING},
    {name: "attr13", column: "attr13", 'type: dataservice:STRING},
    {name: "attr14", column: "attr14", 'type: dataservice:STRING},
    {name: "num01", column: "num01", 'type: dataservice:INT},
    {name: "num02", column: "num02", 'type: dataservice:INT},
    {name: "num03", column: "num03", 'type: dataservice:INT},
    {name: "num04", column: "num04", 'type: dataservice:INT},
    {name: "num05", column: "num05", 'type: dataservice:INT},
    {name: "num06", column: "num06", 'type: dataservice:INT},
    {name: "num07", column: "num07", 'type: dataservice:INT},
    {name: "dec01", column: "dec01", 'type: dataservice:DECIMAL},
    {name: "dec02", column: "dec02", 'type: dataservice:DECIMAL},
    {name: "dec03", column: "dec03", 'type: dataservice:DECIMAL},
    {name: "dec04", column: "dec04", 'type: dataservice:DECIMAL},
    {name: "dec05", column: "dec05", 'type: dataservice:DECIMAL},
    {name: "dec06", column: "dec06", 'type: dataservice:DECIMAL}
];

# The description of `Product` that `ballerina/dataservice` builds queries from.
final dataservice:Entity dataserviceProductEntity = {
    name: "Product",
    collection: "products",
    'resource: "products",
    datastore: dataservice:MYSQL,
    fields: dataserviceProductFields,
    relations: [
        {
            'field: "orderItems",
            many: true,
            fields: ["id"],
            targetFields: ["productId"],
            target: {
                name: "OrderItem",
                collection: "orderItems",
                'resource: "orderitems",
                datastore: dataservice:MYSQL,
                fields: dataserviceOrderItemFields
            }
        }
    ]
};

isolated function transformInputToProductInsert(ProductInsertInput value) returns ProductInsert {
    return {id: value.id, name: value.name, description: value.description, attr01: value.attr01, attr02: value.attr02, attr03: value.attr03, attr04: value.attr04, attr05: value.attr05, attr06: value.attr06, attr07: value.attr07, attr08: value.attr08, attr09: value.attr09, attr10: value.attr10, attr11: value.attr11, attr12: value.attr12, attr13: value.attr13, attr14: value.attr14, num01: value.num01, num02: value.num02, num03: value.num03, num04: value.num04, num05: value.num05, num06: value.num06, num07: value.num07, dec01: value.dec01, dec02: value.dec02, dec03: value.dec03, dec04: value.dec04, dec05: value.dec05, dec06: value.dec06};
}

isolated function transformInputToProductUpdate(ProductUpdateInput value) returns ProductUpdate|dsGraphql:Error {
    ProductUpdate update = {};
    string? name = value.name;
    if name !is () {
        update.name = name;
    }
    string? description = value.description;
    if description !is () {
        update.description = description;
    }
    string? attr01 = value.attr01;
    if attr01 !is () {
        update.attr01 = attr01;
    }
    string? attr02 = value.attr02;
    if attr02 !is () {
        update.attr02 = attr02;
    }
    string? attr03 = value.attr03;
    if attr03 !is () {
        update.attr03 = attr03;
    }
    string? attr04 = value.attr04;
    if attr04 !is () {
        update.attr04 = attr04;
    }
    string? attr05 = value.attr05;
    if attr05 !is () {
        update.attr05 = attr05;
    }
    string? attr06 = value.attr06;
    if attr06 !is () {
        update.attr06 = attr06;
    }
    string? attr07 = value.attr07;
    if attr07 !is () {
        update.attr07 = attr07;
    }
    string? attr08 = value.attr08;
    if attr08 !is () {
        update.attr08 = attr08;
    }
    string? attr09 = value.attr09;
    if attr09 !is () {
        update.attr09 = attr09;
    }
    string? attr10 = value.attr10;
    if attr10 !is () {
        update.attr10 = attr10;
    }
    string? attr11 = value.attr11;
    if attr11 !is () {
        update.attr11 = attr11;
    }
    string? attr12 = value.attr12;
    if attr12 !is () {
        update.attr12 = attr12;
    }
    string? attr13 = value.attr13;
    if attr13 !is () {
        update.attr13 = attr13;
    }
    string? attr14 = value.attr14;
    if attr14 !is () {
        update.attr14 = attr14;
    }
    int? num01 = value.num01;
    if num01 !is () {
        update.num01 = num01;
    }
    int? num02 = value.num02;
    if num02 !is () {
        update.num02 = num02;
    }
    int? num03 = value.num03;
    if num03 !is () {
        update.num03 = num03;
    }
    int? num04 = value.num04;
    if num04 !is () {
        update.num04 = num04;
    }
    int? num05 = value.num05;
    if num05 !is () {
        update.num05 = num05;
    }
    int? num06 = value.num06;
    if num06 !is () {
        update.num06 = num06;
    }
    int? num07 = value.num07;
    if num07 !is () {
        update.num07 = num07;
    }
    decimal? dec01 = value.dec01;
    if dec01 !is () {
        update.dec01 = dec01;
    }
    decimal? dec02 = value.dec02;
    if dec02 !is () {
        update.dec02 = dec02;
    }
    decimal? dec03 = value.dec03;
    if dec03 !is () {
        update.dec03 = dec03;
    }
    decimal? dec04 = value.dec04;
    if dec04 !is () {
        update.dec04 = dec04;
    }
    decimal? dec05 = value.dec05;
    if dec05 !is () {
        update.dec05 = dec05;
    }
    decimal? dec06 = value.dec06;
    if dec06 !is () {
        update.dec06 = dec06;
    }
    return update;
}
