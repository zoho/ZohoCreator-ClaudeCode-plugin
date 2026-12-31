# deleteKeys

The **deleteKeys** function is used to remove specified keys and their associated values from a collection, or to delete elements based on their index positions. This function helps in managing collections by selectively removing unwanted data.

## Syntax

To delete keys along with their values:

```
<collectionVariable>.deleteKeys(<keysList>);
```

OR

To delete elements based on index values:

```
<collectionVariable>.deleteKeys(<indexList>);
```

| Parameter           | Data type | Description                                         |
|---------------------|-----------|-----------------------------------------------------|
| `<collectionVariable>` | COLLECTION | The variable from which key-value pairs will be deleted. |
| `<keysList>`          | LIST      | The keys which will be deleted along with the values. |
| `<indexList>`         | LIST      | Index values of elements which will be deleted. Index starts from 0. |

## Examples

```deluge
productVersion = collection("Creator" : 5, "CRM" : 2, "Mail" : 8);
productVersion.deleteKeys({"CRM", "Mail"}); // deletes the specified keys along with their values
```

```deluge
products = collection("Creator", "CRM", "Mail");
products.deleteKeys({1, 2}); // deletes the elements "CRM" and "Mail"
```