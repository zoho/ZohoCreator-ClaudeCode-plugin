# Number & Decimal data types

This page covers two closely related numeric datatypes — **Number** (integers) and **Decimal** (fractional values). They share the same set of built-in number functions and interoperate freely in arithmetic.

## Number

Represents integer values ranging from `-9,223,372,036,854,775,808` to `9,223,372,036,854,775,808`.

The Number datatype does not itself include decimal values. However, when a Number participates in an arithmetic operation with a Decimal, the result is promoted to a Decimal.

### Example

```deluge
Version = 5;
```

## Decimal

Represents numeric values with a fractional part. Commonly used for currency, percentage, and any quantity needing precision.

### Example

```deluge
planPrice = 0.99;
```

## Notes

- Neither Number nor Decimal values are enclosed in quotes.
- See [built-in-functions/numbers-and-math/index.md](../../built-in-functions/numbers-and-math/index.md) for the built-in functions applicable to both Number and Decimal.
- See [forms/fields.md](../../../forms/fields.md) for the Zoho Creator field types backed by each:
  - **Number** → `number`, `autonumber`
  - **Decimal** → `decimal`, `percentage`, currency (`USD`, `INR`, …)
