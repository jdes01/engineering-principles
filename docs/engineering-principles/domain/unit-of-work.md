# Unit of work

## UOW-1. It exists only when one operation writes several aggregates

With a single aggregate, the handler calls `repository.save`.

## UOW-2. The port declares what it writes through

It is an abstract class in `application/unit-of-work/`, one per operation. Its constructor takes the domain ports as `protected readonly`, and it has one method named after the operation.

```ts
export abstract class PlaceOrderUnitOfWork {
  constructor(
    protected readonly orders: OrderRepository,
    protected readonly invoices: InvoiceRepository,
  ) {}

  abstract place(order: Order, invoice: Invoice): Promise<void>;
}
```

## UOW-3. The implementation opens a transaction and calls repositories

It writes in series and has no queries of its own. If it needs one, add a method to the repository.

## UOW-4. The open transaction travels in the context

Repositories and finders take their connection from a `DatabaseContext` (AsyncLocalStorage), so they join the open transaction without a parameter. A nested transaction joins the outer one.

## UOW-5. A failed write throws and undoes everything

**Check**: an integration test makes the last write fail and expects none of the earlier ones.
