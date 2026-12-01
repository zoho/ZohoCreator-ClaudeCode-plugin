# Currency Field -- ISO Codes Reference

> **Parent**: [fields.md](../fields.md)

Currency fields use an ISO currency code as the `type` value. NEVER use `type = currency`.

## Syntax

```
type = <ISO_code>
displayname = "<name>"
format = commadotwestern|commadotindian|spacecomma|dotcomma|quotedot   -- optional
initial value = <number>
decimalplace = <int>                     -- MUST be <= maxchar
maxchar = <int>                          -- optional. Default: 10. Max allowed value: 16
```

> ⚠️ **Constraints**:
> - `maxchar` maximum supported value is **16**. Do NOT emit `maxchar` greater than 16.
> - `decimalplace` MUST NOT exceed `maxchar`. (`decimalplace <= maxchar`).
> - `format` does NOT accept `default` (or any other value). Either OMIT the `format` attribute entirely (it's optional) OR set it to one of `commadotwestern`, `commadotindian`, `spacecomma`, `dotcomma`, `quotedot`.

## Common Currency Codes

| Code | Currency | Code | Currency |
|---|---|---|---|
| `USD` | US Dollar | `EUR` | Euro |
| `GBP` | British Pound | `JPY` | Japanese Yen |
| `INR` | Indian Rupee | `AUD` | Australian Dollar |
| `CAD` | Canadian Dollar | `CHF` | Swiss Franc |
| `CNY` | Chinese Yuan | `SGD` | Singapore Dollar |
| `AED` | UAE Dirham | `SAR` | Saudi Riyal |
| `BRL` | Brazilian Real | `MXN` | Mexican Peso |
| `ZAR` | South African Rand | `KRW` | South Korean Won |
| `NZD` | New Zealand Dollar | `HKD` | Hong Kong Dollar |
| `SEK` | Swedish Krona | `NOK` | Norwegian Krone |
| `DKK` | Danish Krone | `PLN` | Polish Zloty |
| `THB` | Thai Baht | `MYR` | Malaysian Ringgit |
| `IDR` | Indonesian Rupiah | `PHP` | Philippine Peso |
| `TRY` | Turkish Lira | `RUB` | Russian Ruble |
| `KES` | Kenyan Shilling | `NGN` | Nigerian Naira |
| `EGP` | Egyptian Pound | `PKR` | Pakistan Rupee |
| `BDT` | Bangladesh Taka | `LKR` | Sri Lankan Rupee |
| `QAR` | Qatari Riyal | `KWD` | Kuwaiti Dinar |
| `BHD` | Bahraini Dinar | `OMR` | Omani Rial |
| `ILS` | Israeli Shekel | `CLP` | Chilean Peso |
| `COP` | Colombian Peso | `PEN` | Peruvian Sol |
| `ARS` | Argentine Peso | `VND` | Vietnamese Dong |
| `TWD` | Taiwan Dollar | `CZK` | Czech Koruna |
| `HUF` | Hungarian Forint | `RON` | Romanian Leu |

Any valid ISO 4217 currency code is accepted. When no currency is configured, defaults to `dollar`.

## Example

```
Total_Amount
(
    type = USD
    displayname = "Total Amount"
    format = commadotwestern
    decimalplace = 2
    maxchar = 12
)
```
