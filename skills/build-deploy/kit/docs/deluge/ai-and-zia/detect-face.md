# Detect Face

The **zoho.ai.detectFace** task detects faces in an image, returning bounding box coordinates and optionally gender, emotion, and pose for each face. Results may vary across runs as the AI model learns.

## Syntax

```
<response> = zoho.ai.detectFace(<input_image>, <is_dominant_face>, <attribute_list>);
```

| Parameter            | Data Type | Description                                                                                                                                                |
|----------------------|-----------|------------------------------------------------------------------------------------------------------------------------------------------------------------|
| `<response>`         | KEY-VALUE | Contains predicted face coordinates, emotion, gender, and pose for all detected faces.                                                                     |
| `<input_image>`      | File      | File object containing the image. Must be fetched from the cloud using the invokeUrl task. Supported formats: `.png`, `.jpg`, `.jpeg`. Max file size: 5MB. |
| `<is_dominant_face>` | Boolean   | `true` returns data for the prominent face only; `false` returns data for all faces detected.                                                              |
| `<attribute_list>`   | List      | (Optional) List of attributes to return: `gender`, `emotion`, `pose`.                                                                                      |

**Note:** The file cannot be directly used from Zoho Creator image or file upload fields.

## Example 1: Detect faces in an image

```deluge
image_file = invokeurl
[
    url : "https://www.example.com/sample-image.jpg"
];

response = zoho.ai.detectFace(image_file, false);
```

## Example 2: Detect additional attributes like gender, emotion, and pose

```deluge
image_file = invokeurl
[
    url : "https://www.example.com/sample-image.jpg"
];

attribute_list = list();
attribute_list.add("gender");
attribute_list.add("emotion");
attribute_list.add("pose");

response = zoho.ai.detectFace(image_file, false, attribute_list);
```

## Example 3: Apply zoho.ai.detectFace task on an image uploaded in a Zoho Creator field

**Note:** This example applies only to Zoho Creator. Since the **zoho.ai.detectFace** task cannot be applied directly to Zoho Creator form fields, you must download the image using the Zoho Creator Download File API and then apply the task.

```deluge
image_file = invokeurl
[
    url: "https://creator.zoho.com/api/v2/<account_owner_name>/<app_link_name>/report/<report_link_name>/<record_ID>/<field_link_name>/download"
    type: GET
    connection: "creator_oauth_connection"
];

attribute_list = list();
attribute_list.add("gender");
attribute_list.add("emotion");
attribute_list.add("pose");

response = zoho.ai.detectFace(image_file, false, attribute_list);
```

## Example 4: Fetch required data from the response

```deluge
image_file = invokeurl
[
    url : "https://www.example.com/sample-image.jpg"
];

response = zoho.ai.detectFace(image_file, false);
number_of_faces = response.get("numFacesFound");
```

## Example 5: Predict whether a program was engaging based on audience facial expressions

```deluge
image_file = invokeurl
[
    url : "https://www.example.com/audience-photo.jpg"
    type : GET
];

face_data = zoho.ai.detectFace(image_file, false, {"emotion"}).get("data").toList();

count = 0;
total_face = face_data.size();

for each index face in face_data
{
    detect_emotion = face_data.get(face).get("emotion").get("prediction");

    if(detect_emotion == "happy")
    {
        count = count + 1;
    }
}

if(count > total_face / 2)
{
    response = "The seminar was engaging";
}
else
{
    response = "The seminar was not engaging";
}
```

## Example 6: Populate Zoho Creator field with predicted emotion

**Note:** This example applies only to Zoho Creator.

```deluge
image_file = invokeurl
[
    url: "https://creator.zoho.com/api/v2/<account_owner_name>/<app_link_name>/report/<report_link_name>/<record_ID>/<field_link_name>/download"
    type : GET
    connection: "zoho_oauth_connection"
];

detect_emotion = zoho.ai.detectFace(image_file, true, {"emotion"}).getJson("data").getJson("emotion").getJson("prediction");

input.predicted_emotion = detect_emotion;
```

## Response Format

### Success Response

```json
{
  "data": [
    {
      "faceCoordinate": ["0.565", "0.273", "0.760", "0.590"],
      "gender": {
        "prediction": "male",
        "confidence": {"female": "0.028", "male": "0.972"}
      },
      "emotion": {
        "prediction": "happy",
        "confidence": {
          "angry": "0.0",
          "fear": "0.0",
          "happy": "0.999",
          "neutral": "0.0",
          "sad": "0.0",
          "surprise": "0.0"
        }
      },
      "pose": {"yaw": "-4.6450", "pitch": "-7.8978", "roll": "-1.0229"}
    }
  ],
  "numFacesFound": 1,
  "executionMessage": "Faces found",
  "message": "success"
}
```

### Failure Response

| Cause                                          | Code | Response                                                                                                                       |
|------------------------------------------------|------|--------------------------------------------------------------------------------------------------------------------------------|
| File size exceeds 5MB                          | —    | `The zoho.ai.detectFace integration task failed because the size of the supplied input file exceeded the allowed limit of 5MB.` |
| Image format not supported (.png, .jpg, .jpeg) | 400  | `{"error": {"code": 400, "message": "null file format is not allowed"}, "status": "Failed"}`                                   |
