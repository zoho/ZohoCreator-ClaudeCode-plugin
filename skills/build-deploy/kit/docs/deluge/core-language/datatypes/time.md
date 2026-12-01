# Time data type

The time data type represents time values independent of any date value, currently supported only in Zoho Creator. Time values must be enclosed in single quotes with hours, minutes, and seconds specified.

**Important notes:**

- Time values must be enclosed within single quotes.
- Valid time ranges:
  - 12-hour format: `'12:00:00 AM'` to `'11:59:59 PM'`
  - 24-hour format: `'00:00:00'` to `'23:59:59'`
- All three components—hours, minutes, and seconds—must be defined. AM/PM is required for 12-hour format.
- Time values without seconds or without minutes and seconds can be assigned to TIME fields; missing components default to zero. For example:
  - `"10 AM"` is treated as `'10:00:00 AM'`
  - `"18:15"` is treated as `'18:15:00'`
- Declaring values like `"15:12"` will be interpreted as `'15:12:00'`. To represent 15 minutes and 12 seconds, use `'00:15:12'`. For 10 seconds, use `'00:00:10'`.
- Time values must not exceed the 24-hour range. For example, `'23:59:60'` will cause an error.
- Operations such as `addHour` or `subMinutes` that result in times outside the 24-hour range will also cause errors.

## Example

```deluge
available_from = '19:00:00';
closing_at = '06:00:00 PM';
```

## Supported Time formats

- **hh:mm:ss a** (12-hour format)
- **HH:mm:ss** (24-hour format)

## Additional Resources

- See [built-in-functions/date-and-time/index.md](../../built-in-functions/date-and-time/index.md) for built-in functions applicable to the time data type.
- See [forms/fields.md](../../../forms/fields.md) (rows for `time`, `datetime`) for the Zoho Creator field types backed by the time data type.