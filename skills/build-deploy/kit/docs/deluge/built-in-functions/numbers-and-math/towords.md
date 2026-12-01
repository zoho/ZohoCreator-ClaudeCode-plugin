# toWords()

The **toWords()** function converts a numeric input into its word representation in various supported languages. It handles whole numbers, decimals, and negative values, returning the number spelled out as text. For example, if **1000** is given as input, the output will be "one thousand".

**Return type:** TEXT

## Syntax

```
<variable> = <number>.toWords(<language>);
```

OR

```
<variable> = toWords(<number>, <language>);
```

| Parameter   | Data type       | Description                                                                                      |
|-------------|-----------------|--------------------------------------------------------------------------------------------------|
| <variable>  | TEXT            | The variable that will contain the converted number in words.                                    |
| <number>    | NUMBER/DECIMAL  | The input number to be converted. <br>**Note:** <br>- A number input can contain up to 18 digits.<br>- The whole and decimal parts of a decimal input can collectively be up to 15 digits. |
| <language>  | NUMBER/TEXT     | The language code for the output words. <br>**Supported Languages:** <br>- English UK: en-gb <br>- English US: en-us <br>- French: fr <br>- German: de <br>- Italian: it <br>- Japanese: ja <br>- Korean: ko <br>- Chinese: zh <br>- English Indian: en-in <br>- Spanish: es |

## Examples

```deluge
whole_number = 1989; 
info whole_number.toWords("en-us"); // returns one thousand nine hundred eighty-nine

decimal_number = 1989.13; 
info decimal_number.toWords("en-us"); // returns one thousand nine hundred eighty-nine point one three

negative_number = -12; 
info negative_number.toWords("en-gb"); // returns minus twelve

to_korean = 24; 
info to_korean.toWords("ko"); // returns 이십사

whole_number = 10000000; 
info whole_number.toWords("en-gb"); // returns ten million

whole_number = 10000000; 
info whole_number.toWords("en-in"); // returns one crore

whole_number = 1989;
info whole_number.toWords("es"); // returns mil novecientos ochenta y nueve
```
