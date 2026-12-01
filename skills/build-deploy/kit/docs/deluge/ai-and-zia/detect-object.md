# Detect Object

The **zoho.ai.detectObject** task detects objects in an image, returning each object's category and coordinates.

## Syntax

```
<response> = zoho.ai.detectObject(<file>);
```

| Parameter    | Data Type | Description                                                                            |
|--------------|-----------|----------------------------------------------------------------------------------------|
| `<response>` | KEY-VALUE | Specifies the objects detected from the input file and their coordinates.              |
| `<file>`     | FILE      | Specifies the file object containing the image from which objects need to be detected. |

**Note:**

- The file can be fetched from the cloud using the invokeUrl task.
- In **Zoho Creator**, the file fetched using invokeUrl can be supplied as a value to this parameter; however, a file from the file upload field cannot be directly supported as a value.
- Supported image formats: **.png, .jpg, .jpeg**.
- Maximum allowed file size: **10 MB**.

## Example

```
image = invokeurl
[
    url : "https://www.example.com/sample-image.jpg"
];

response = zoho.ai.detectObject(image);
```

## Response Format

### Success Response

```json
{
  "data": {
    "detection": [
      {
        "category": "person",
        "coordinates": {"ymin": "0.09889359", "xmin": "0.36033365", "ymax": "0.4674538", "xmax": "0.90111893"},
        "accuracy": "0.9999038"
      },
      {
        "category": "cup",
        "coordinates": {"ymin": "0.50251013", "xmin": "0.5412055", "ymax": "0.5488396", "xmax": "0.5911263"},
        "accuracy": "0.82785475"
      },
      {
        "category": "chair",
        "coordinates": {"ymin": "0.5360593", "xmin": "0.30517107", "ymax": "0.6863361", "xmax": "0.40787065"},
        "accuracy": "0.9263675"
      },
      {
        "category": "laptop",
        "coordinates": {"ymin": "0.26221845", "xmin": "0.4746042", "ymax": "0.45911294", "xmax": "0.5859201"},
        "accuracy": "0.99141645"
      }
    ]
  },
  "message": "success"
}
```

### Failure Response

| Cause                    | Code | Response                                                                                                                          |
|--------------------------|------|-----------------------------------------------------------------------------------------------------------------------------------|
| File size exceeds 10 MB  | —    | `The zoho.ai.detectObject integration task failed because the size of the supplied input file exceeded the allowed limit of 10MB.` |
| Unsupported input file   | 400  | `{"error": {"code": 400, "message": "image file content is not allowed"}, "status": "Failed"}`                                    |

## Supported object categories

Person, Bicycle, Car, Motorcycle, Airplane, Bus, Train, Truck, Boat, Traffic light, Fire hydrant, Stop sign, Parking meter, Bench, Bird, Cat, Dog, Horse, Sheep, Cow, Elephant, Bear, Zebra, Giraffe, Backpack, Umbrella, Handbag, Tie, Suitcase, Frisbee, Skis, Snowboard, Sports ball, Kite, Baseball bat, Baseball glove, Skateboard, Surfboard, Tennis racket, Bottle, Wine glass, Cup, Fork, Knife, Spoon, Bowl, Banana, Apple, Sandwich, Orange, Broccoli, Carrot, Hot dog, Pizza, Donut, Cake, Chair, Couch, Potted plant, Bed, Dining table, Toilet, TV, Laptop, Mouse, Remote, Keyboard, Cell phone, Microwave, Oven, Toaster, Sink, Refrigerator, Book, Clock, Vase, Scissors, Teddy bear, Hair drier, Toothbrush, Bee, Butterfly, Camera, Glasses, Guitar, Lavender, Penguin, Strawberry, Suit, Sunflower.
