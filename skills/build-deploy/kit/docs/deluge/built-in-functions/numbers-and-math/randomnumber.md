# randomNumber

The **randomNumber** function generates a random number within a specified range (inclusive of the start limit but exclusive of the end limit). It can return either a whole number or a decimal, depending on the input parameters.

**Return type:** NUMBER / DECIMAL

## Syntax


```
<variable> = randomNumber(<start_limit>, <end_limit>);
```

| Parameter      | Data type       | Description                                                                                      |
|----------------|-----------------|------------------------------------------------------------------------------------------------|
| `<variable>`   | NUMBER/DECIMAL  | Variable that will contain a random number between the specified limits.                        |
| `<start_limit>`| NUMBER/DECIMAL  | The starting value of the range for generating the random number.                              |
| `<end_limit>`  | NUMBER/DECIMAL  | The ending value of the range for generating the random number.                                |

**Note:** Returns a decimal if either limit is a decimal; returns a whole number if both are whole numbers.

## Examples

```
response1 = randomNumber(1, 3);    // returns 1 or 2
info response1;

response2 = randomNumber(1.789, 34.54);    // returns a random decimal between 1.789 and 34.53
info response2;

response3 = randomNumber(5, 123.4);     // returns a random decimal between 5 and 123.3
info response3;
```
