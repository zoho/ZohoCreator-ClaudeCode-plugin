# Assignment Operators

Assignment operators assign values to variables. Simple assignment assigns directly; compound assignment operators perform an operation and assign the result.

| Operator | Description | Example |
|----------|-------------|---------|
| `=` | Assigns a value to a variable. | `x = 2` |
| `+=` | Adds and assigns. | `x += 1` → same as `x = x + 1` |
| `-=` | Subtracts and assigns. | `x -= 1` → same as `x = x - 1` |
| `*=` | Multiplies and assigns. | `x *= 1` → same as `x = x * 1` |
| `/=` | Divides and assigns. | `x /= 1` → same as `x = x / 1` |
| `%=` | Takes modulus and assigns. | `x %= 1` → same as `x = x % 1` |

## Applicable Data Types

| Operator | Supported types |
|----------|-----------------|
| `=` | All data types |
| `+=` | String, BigInt, Decimal |
| `-=`, `*=`, `/=`, `%=` | BigInt, Decimal |
