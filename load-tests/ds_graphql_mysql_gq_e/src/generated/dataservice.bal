// AUTO-GENERATED FILE. DO NOT MODIFY.

// This file is an auto-generated file by Ballerina persistence layer for model.
// It should not be modified by hand.

import ballerina/dataservice;
import ballerina/dataservice.graphql as dsGraphql;
import ballerina/graphql;
import ballerina/graphql.dataloader;
import ballerina/http;
import ballerina/persist;

# The persist client of the data service.
final Client dataserviceClient = check new ();

# The listener of the data service.
listener graphql:Listener dataserviceListener =
        new (dataserviceConfig.port, dataserviceConfig.listenerConfig);

@graphql:ServiceConfig {
    graphiql: {enabled: true},
    cors: dataserviceConfig.serviceConfig.cors,
    maxQueryDepth: dataserviceConfig.serviceConfig.maxQueryDepth,
    queryComplexityConfig: {maxComplexity: dataserviceConfig.serviceConfig.maxQueryComplexity},
    contextInit: dataserviceInitContext,
    validation: false
}
isolated service graphql:Service /graphql on dataserviceListener {

    # Checks the query limits, so that a value out of range stops the program.
    #
    # + return - An error naming the limit that is out of range
    function init() returns error? {
        check dsGraphql:checkLimits(dataserviceConfig.serviceConfig);
    }

    # Gets a page of customers.
    #
    # + filter - The conditions that the customers match
    # + sort - The order of the customers; each entry names one field
    # + size - The number of customers in the page
    # + offset - The number of customers to skip
    # + return - A page of customers, or the error
    isolated resource function get customers(CustomerFilter? filter = (), CustomerSort[]? sort = (),
            int? size = (), int? offset = ()) returns CustomerList?|error {
        dataservice:Query query = check dsGraphql:toQuery(dataserviceCustomerEntity, dataservicePageConfig,
                filter, sort, size, offset);
        stream<Customer, persist:Error?> rows = dataserviceClient->/customers(Customer,
            whereClause = query.whereClause, orderByClause = query.orderByClause,
            limitClause = query.limitClause, offsetClause = query.offsetClause
        );
        Customer[]|persist:Error items = from Customer item in rows
            select item;
        if items is persist:Error {
            return dsGraphql:toListError(items, "Customer");
        }
        boolean hasMore = dataservice:trimToPage(items, query);
        return {items: from Customer item in items
                select new CustomerObject(item), hasMore};
    }

    # Gets a customer by its key.
    #
    # + id - The id of the customer
    # + return - The customer, or the error
    isolated resource function get customer(int id) returns CustomerObject?|error {
        Customer|persist:Error item = dataserviceClient->/customers/[id];
        if item is persist:Error {
            return dsGraphql:toGetError(item, "Customer", [id]);
        }
        return new (item);
    }

    # Creates a customer.
    #
    # + input - The customer to create
    # + return - The created customer, or the error
    isolated remote function createCustomer(CustomerInsertInput input) returns CustomerObject?|error =>
        (check dataserviceCreateCustomer([input]))[0];

    # Creates customers.
    #
    # + input - The customers to create
    # + return - The created customers, or the error
    isolated remote function createCustomers(CustomerInsertInput[] input) returns CustomerList?|error =>
        {items: check dataserviceCreateCustomer(input), hasMore: false};

    # Updates a customer by its key.
    #
    # + id - The id of the customer
    # + input - The fields to change
    # + return - The updated customer, `()` when it cannot be returned, or the error
    isolated remote function updateCustomer(int id, CustomerUpdateInput input)
            returns CustomerObject?|error {
        CustomerUpdate value = check transformInputToCustomerUpdate(input);
        Customer|persist:Error item;
        if value.length() == 0 {
            item = dataserviceClient->/customers/[id];
        } else {
            item = dataserviceClient->/customers/[id].put(value);
        }
        if item is persist:Error {
            return dsGraphql:toUpdateError(item, "Customer", [id]);
        }
        return new (item);
    }

    # Deletes a customer by its key.
    #
    # + id - The id of the customer
    # + return - The deleted customer, or the error
    isolated remote function deleteCustomer(int id) returns CustomerObject?|error {
        Customer|persist:Error item = dataserviceClient->/customers/[id].delete();
        if item is persist:Error {
            return dsGraphql:toDeleteError(item, "Customer", [id]);
        }
        return new (item);
    }

    # Gets a page of sales orders.
    #
    # + filter - The conditions that the sales orders match
    # + sort - The order of the sales orders; each entry names one field
    # + size - The number of sales orders in the page
    # + offset - The number of sales orders to skip
    # + return - A page of sales orders, or the error
    isolated resource function get salesOrders(SalesOrderFilter? filter = (), SalesOrderSort[]? sort = (),
            int? size = (), int? offset = ()) returns SalesOrderList?|error {
        dataservice:Query query = check dsGraphql:toQuery(dataserviceSalesOrderEntity, dataservicePageConfig,
                filter, sort, size, offset);
        stream<SalesOrder, persist:Error?> rows = dataserviceClient->/salesorders(SalesOrder,
            whereClause = query.whereClause, orderByClause = query.orderByClause,
            limitClause = query.limitClause, offsetClause = query.offsetClause
        );
        SalesOrder[]|persist:Error items = from SalesOrder item in rows
            select item;
        if items is persist:Error {
            return dsGraphql:toListError(items, "SalesOrder");
        }
        boolean hasMore = dataservice:trimToPage(items, query);
        return {items: from SalesOrder item in items
                select new SalesOrderObject(item), hasMore};
    }

    # Gets a sales order by its key.
    #
    # + id - The id of the sales order
    # + return - The sales order, or the error
    isolated resource function get salesOrder(int id) returns SalesOrderObject?|error {
        SalesOrder|persist:Error item = dataserviceClient->/salesorders/[id];
        if item is persist:Error {
            return dsGraphql:toGetError(item, "SalesOrder", [id]);
        }
        return new (item);
    }

    # Creates a sales order.
    #
    # + input - The sales order to create
    # + return - The created sales order, or the error
    isolated remote function createSalesOrder(SalesOrderInsertInput input) returns SalesOrderObject?|error =>
        (check dataserviceCreateSalesOrder([input]))[0];

    # Creates sales orders.
    #
    # + input - The sales orders to create
    # + return - The created sales orders, or the error
    isolated remote function createSalesOrders(SalesOrderInsertInput[] input) returns SalesOrderList?|error =>
        {items: check dataserviceCreateSalesOrder(input), hasMore: false};

    # Updates a sales order by its key.
    #
    # + id - The id of the sales order
    # + input - The fields to change
    # + return - The updated sales order, `()` when it cannot be returned, or the error
    isolated remote function updateSalesOrder(int id, SalesOrderUpdateInput input)
            returns SalesOrderObject?|error {
        SalesOrderUpdate value = check transformInputToSalesOrderUpdate(input);
        SalesOrder|persist:Error item;
        if value.length() == 0 {
            item = dataserviceClient->/salesorders/[id];
        } else {
            item = dataserviceClient->/salesorders/[id].put(value);
        }
        if item is persist:Error {
            return dsGraphql:toUpdateError(item, "SalesOrder", [id]);
        }
        return new (item);
    }

    # Deletes a sales order by its key.
    #
    # + id - The id of the sales order
    # + return - The deleted sales order, or the error
    isolated remote function deleteSalesOrder(int id) returns SalesOrderObject?|error {
        SalesOrder|persist:Error item = dataserviceClient->/salesorders/[id].delete();
        if item is persist:Error {
            return dsGraphql:toDeleteError(item, "SalesOrder", [id]);
        }
        return new (item);
    }

    # Gets a page of order items.
    #
    # + filter - The conditions that the order items match
    # + sort - The order of the order items; each entry names one field
    # + size - The number of order items in the page
    # + offset - The number of order items to skip
    # + return - A page of order items, or the error
    isolated resource function get orderItems(OrderItemFilter? filter = (), OrderItemSort[]? sort = (),
            int? size = (), int? offset = ()) returns OrderItemList?|error {
        dataservice:Query query = check dsGraphql:toQuery(dataserviceOrderItemEntity, dataservicePageConfig,
                filter, sort, size, offset);
        stream<OrderItem, persist:Error?> rows = dataserviceClient->/orderitems(OrderItem,
            whereClause = query.whereClause, orderByClause = query.orderByClause,
            limitClause = query.limitClause, offsetClause = query.offsetClause
        );
        OrderItem[]|persist:Error items = from OrderItem item in rows
            select item;
        if items is persist:Error {
            return dsGraphql:toListError(items, "OrderItem");
        }
        boolean hasMore = dataservice:trimToPage(items, query);
        return {items: from OrderItem item in items
                select new OrderItemObject(item), hasMore};
    }

    # Gets an order item by its key.
    #
    # + id - The id of the order item
    # + return - The order item, or the error
    isolated resource function get orderItem(int id) returns OrderItemObject?|error {
        OrderItem|persist:Error item = dataserviceClient->/orderitems/[id];
        if item is persist:Error {
            return dsGraphql:toGetError(item, "OrderItem", [id]);
        }
        return new (item);
    }

    # Creates an order item.
    #
    # + input - The order item to create
    # + return - The created order item, or the error
    isolated remote function createOrderItem(OrderItemInsertInput input) returns OrderItemObject?|error =>
        (check dataserviceCreateOrderItem([input]))[0];

    # Creates order items.
    #
    # + input - The order items to create
    # + return - The created order items, or the error
    isolated remote function createOrderItems(OrderItemInsertInput[] input) returns OrderItemList?|error =>
        {items: check dataserviceCreateOrderItem(input), hasMore: false};

    # Updates an order item by its key.
    #
    # + id - The id of the order item
    # + input - The fields to change
    # + return - The updated order item, `()` when it cannot be returned, or the error
    isolated remote function updateOrderItem(int id, OrderItemUpdateInput input)
            returns OrderItemObject?|error {
        OrderItemUpdate value = check transformInputToOrderItemUpdate(input);
        OrderItem|persist:Error item;
        if value.length() == 0 {
            item = dataserviceClient->/orderitems/[id];
        } else {
            item = dataserviceClient->/orderitems/[id].put(value);
        }
        if item is persist:Error {
            return dsGraphql:toUpdateError(item, "OrderItem", [id]);
        }
        return new (item);
    }

    # Deletes an order item by its key.
    #
    # + id - The id of the order item
    # + return - The deleted order item, or the error
    isolated remote function deleteOrderItem(int id) returns OrderItemObject?|error {
        OrderItem|persist:Error item = dataserviceClient->/orderitems/[id].delete();
        if item is persist:Error {
            return dsGraphql:toDeleteError(item, "OrderItem", [id]);
        }
        return new (item);
    }

    # Gets a page of products.
    #
    # + filter - The conditions that the products match
    # + sort - The order of the products; each entry names one field
    # + size - The number of products in the page
    # + offset - The number of products to skip
    # + return - A page of products, or the error
    isolated resource function get products(ProductFilter? filter = (), ProductSort[]? sort = (),
            int? size = (), int? offset = ()) returns ProductList?|error {
        dataservice:Query query = check dsGraphql:toQuery(dataserviceProductEntity, dataservicePageConfig,
                filter, sort, size, offset);
        stream<Product, persist:Error?> rows = dataserviceClient->/products(Product,
            whereClause = query.whereClause, orderByClause = query.orderByClause,
            limitClause = query.limitClause, offsetClause = query.offsetClause
        );
        Product[]|persist:Error items = from Product item in rows
            select item;
        if items is persist:Error {
            return dsGraphql:toListError(items, "Product");
        }
        boolean hasMore = dataservice:trimToPage(items, query);
        return {items: from Product item in items
                select new ProductObject(item), hasMore};
    }

    # Gets a product by its key.
    #
    # + id - The id of the product
    # + return - The product, or the error
    isolated resource function get product(int id) returns ProductObject?|error {
        Product|persist:Error item = dataserviceClient->/products/[id];
        if item is persist:Error {
            return dsGraphql:toGetError(item, "Product", [id]);
        }
        return new (item);
    }

    # Creates a product.
    #
    # + input - The product to create
    # + return - The created product, or the error
    isolated remote function createProduct(ProductInsertInput input) returns ProductObject?|error =>
        (check dataserviceCreateProduct([input]))[0];

    # Creates products.
    #
    # + input - The products to create
    # + return - The created products, or the error
    isolated remote function createProducts(ProductInsertInput[] input) returns ProductList?|error =>
        {items: check dataserviceCreateProduct(input), hasMore: false};

    # Updates a product by its key.
    #
    # + id - The id of the product
    # + input - The fields to change
    # + return - The updated product, `()` when it cannot be returned, or the error
    isolated remote function updateProduct(int id, ProductUpdateInput input)
            returns ProductObject?|error {
        ProductUpdate value = check transformInputToProductUpdate(input);
        Product|persist:Error item;
        if value.length() == 0 {
            item = dataserviceClient->/products/[id];
        } else {
            item = dataserviceClient->/products/[id].put(value);
        }
        if item is persist:Error {
            return dsGraphql:toUpdateError(item, "Product", [id]);
        }
        return new (item);
    }

    # Deletes a product by its key.
    #
    # + id - The id of the product
    # + return - The deleted product, or the error
    isolated remote function deleteProduct(int id) returns ProductObject?|error {
        Product|persist:Error item = dataserviceClient->/products/[id].delete();
        if item is persist:Error {
            return dsGraphql:toDeleteError(item, "Product", [id]);
        }
        return new (item);
    }
}

isolated function dataserviceCreateCustomer(CustomerInsertInput[] input) returns CustomerObject[]|error {
    dataservice:DataserviceError? tooMany = dataservice:checkCreateSize(input.length(), dataservicePageConfig);
    if tooMany is dataservice:DataserviceError {
        return dsGraphql:toError(tooMany);
    }
    if input.length() == 0 {
        return [];
    }
    CustomerInsert[] values = from CustomerInsertInput entry in input
        select transformInputToCustomerInsert(entry);
    do {
        transaction {
            int[] keys = check dataserviceClient->/customers.post(values);
            dataservice:KeyValue[][] keyValues = from int key in keys
                select [key];
            dataservice:Query query = dataservice:toKeysQuery(dataserviceCustomerEntity, keyValues);
            stream<Customer, persist:Error?> stored = dataserviceClient->/customers(Customer,
                whereClause = query.whereClause, orderByClause = query.orderByClause
            );
            Customer[] rows = check from Customer item in stored
                select item;
            check dataservice:orderByKeys(rows, dataserviceCustomerEntity, keyValues);
            check commit;
            return from Customer item in rows
                select new CustomerObject(item);
        }
    } on fail error err {
        return err is dsGraphql:Error ? err : dsGraphql:toCreateError(err, "Customer");
    }
}

isolated function dataserviceCreateSalesOrder(SalesOrderInsertInput[] input) returns SalesOrderObject[]|error {
    dataservice:DataserviceError? tooMany = dataservice:checkCreateSize(input.length(), dataservicePageConfig);
    if tooMany is dataservice:DataserviceError {
        return dsGraphql:toError(tooMany);
    }
    if input.length() == 0 {
        return [];
    }
    SalesOrderInsert[] values = [];
    foreach SalesOrderInsertInput entry in input {
        values.push(check transformInputToSalesOrderInsert(entry));
    }
    do {
        transaction {
            int[] keys = check dataserviceClient->/salesorders.post(values);
            dataservice:KeyValue[][] keyValues = from int key in keys
                select [key];
            dataservice:Query query = dataservice:toKeysQuery(dataserviceSalesOrderEntity, keyValues);
            stream<SalesOrder, persist:Error?> stored = dataserviceClient->/salesorders(SalesOrder,
                whereClause = query.whereClause, orderByClause = query.orderByClause
            );
            SalesOrder[] rows = check from SalesOrder item in stored
                select item;
            check dataservice:orderByKeys(rows, dataserviceSalesOrderEntity, keyValues);
            check commit;
            return from SalesOrder item in rows
                select new SalesOrderObject(item);
        }
    } on fail error err {
        return err is dsGraphql:Error ? err : dsGraphql:toCreateError(err, "SalesOrder");
    }
}

isolated function dataserviceCreateOrderItem(OrderItemInsertInput[] input) returns OrderItemObject[]|error {
    dataservice:DataserviceError? tooMany = dataservice:checkCreateSize(input.length(), dataservicePageConfig);
    if tooMany is dataservice:DataserviceError {
        return dsGraphql:toError(tooMany);
    }
    if input.length() == 0 {
        return [];
    }
    OrderItemInsert[] values = from OrderItemInsertInput entry in input
        select transformInputToOrderItemInsert(entry);
    do {
        transaction {
            int[] keys = check dataserviceClient->/orderitems.post(values);
            dataservice:KeyValue[][] keyValues = from int key in keys
                select [key];
            dataservice:Query query = dataservice:toKeysQuery(dataserviceOrderItemEntity, keyValues);
            stream<OrderItem, persist:Error?> stored = dataserviceClient->/orderitems(OrderItem,
                whereClause = query.whereClause, orderByClause = query.orderByClause
            );
            OrderItem[] rows = check from OrderItem item in stored
                select item;
            check dataservice:orderByKeys(rows, dataserviceOrderItemEntity, keyValues);
            check commit;
            return from OrderItem item in rows
                select new OrderItemObject(item);
        }
    } on fail error err {
        return err is dsGraphql:Error ? err : dsGraphql:toCreateError(err, "OrderItem");
    }
}

isolated function dataserviceCreateProduct(ProductInsertInput[] input) returns ProductObject[]|error {
    dataservice:DataserviceError? tooMany = dataservice:checkCreateSize(input.length(), dataservicePageConfig);
    if tooMany is dataservice:DataserviceError {
        return dsGraphql:toError(tooMany);
    }
    if input.length() == 0 {
        return [];
    }
    ProductInsert[] values = from ProductInsertInput entry in input
        select transformInputToProductInsert(entry);
    do {
        transaction {
            int[] keys = check dataserviceClient->/products.post(values);
            dataservice:KeyValue[][] keyValues = from int key in keys
                select [key];
            dataservice:Query query = dataservice:toKeysQuery(dataserviceProductEntity, keyValues);
            stream<Product, persist:Error?> stored = dataserviceClient->/products(Product,
                whereClause = query.whereClause, orderByClause = query.orderByClause
            );
            Product[] rows = check from Product item in stored
                select item;
            check dataservice:orderByKeys(rows, dataserviceProductEntity, keyValues);
            check commit;
            return from Product item in rows
                select new ProductObject(item);
        }
    } on fail error err {
        return err is dsGraphql:Error ? err : dsGraphql:toCreateError(err, "Product");
    }
}

# Creates the context of a request, with a dataloader per to-one relation.
#
# + requestContext - The HTTP request context
# + request - The HTTP request
# + return - The context, or the error
isolated function dataserviceInitContext(http:RequestContext requestContext, http:Request request)
        returns graphql:Context|error {
    graphql:Context ctx = new;
    ctx.registerDataLoader("SalesOrder.customer",
            new dataloader:DefaultDataLoader(dataserviceLoadSalesOrderCustomer));
    ctx.registerDataLoader("OrderItem.salesOrder",
            new dataloader:DefaultDataLoader(dataserviceLoadOrderItemSalesOrder));
    ctx.registerDataLoader("OrderItem.product",
            new dataloader:DefaultDataLoader(dataserviceLoadOrderItemProduct));
    return ctx;
}

isolated function dataserviceLoadSalesOrderCustomer(readonly & anydata[] keys) returns anydata[]|error {
    map<anydata>[] links = from anydata key in keys
        select check key.ensureType();
    dataservice:Query query = dataservice:toIncludeQuery(dataserviceSalesOrderEntity, "customer", links,
            dataservicePageConfig);
    stream<Customer, persist:Error?> rows = dataserviceClient->/customers(Customer,
        whereClause = query.whereClause, orderByClause = query.orderByClause
    );
    Customer[]|persist:Error found = from Customer row in rows
        select row;
    if found is persist:Error {
        return dsGraphql:toListError(found, "SalesOrder", "get related");
    }
    return dsGraphql:toKeyOrder(found, dataserviceSalesOrderEntity, "customer", links);
}

isolated function dataserviceLoadOrderItemSalesOrder(readonly & anydata[] keys) returns anydata[]|error {
    map<anydata>[] links = from anydata key in keys
        select check key.ensureType();
    dataservice:Query query = dataservice:toIncludeQuery(dataserviceOrderItemEntity, "salesOrder", links,
            dataservicePageConfig);
    stream<SalesOrder, persist:Error?> rows = dataserviceClient->/salesorders(SalesOrder,
        whereClause = query.whereClause, orderByClause = query.orderByClause
    );
    SalesOrder[]|persist:Error found = from SalesOrder row in rows
        select row;
    if found is persist:Error {
        return dsGraphql:toListError(found, "OrderItem", "get related");
    }
    return dsGraphql:toKeyOrder(found, dataserviceOrderItemEntity, "salesOrder", links);
}

isolated function dataserviceLoadOrderItemProduct(readonly & anydata[] keys) returns anydata[]|error {
    map<anydata>[] links = from anydata key in keys
        select check key.ensureType();
    dataservice:Query query = dataservice:toIncludeQuery(dataserviceOrderItemEntity, "product", links,
            dataservicePageConfig);
    stream<Product, persist:Error?> rows = dataserviceClient->/products(Product,
        whereClause = query.whereClause, orderByClause = query.orderByClause
    );
    Product[]|persist:Error found = from Product row in rows
        select row;
    if found is persist:Error {
        return dsGraphql:toListError(found, "OrderItem", "get related");
    }
    return dsGraphql:toKeyOrder(found, dataserviceOrderItemEntity, "product", links);
}
