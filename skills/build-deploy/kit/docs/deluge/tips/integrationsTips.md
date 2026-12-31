# Deluge Integrations -- Tips & Tricks

Curated recipes for calling external APIs and Zoho product endpoints from Deluge. Read with `deluge/index.md`.

### Use Connections instead of hardcoded auth
**When:** Calling external APIs (Microsoft, Twilio, Zoho products, etc.) from Deluge.
**Do:** Configure a Connection and reference it via `connection : "<name>"` on `invokeurl`/`invokeAPI`/`invokeAction`, or as the connection argument of integration tasks that list one in their parameter table (`zoho.<service>.*`, `SAPHANA.*`, `SAP.v1.*`, ...). Use a built-in connection if `fetchAllConnector` lists the service, `zoho_oauth` for a Zoho service not listed by name, else a custom connector + connection (see `connections/index.md`). Don't hardcode tokens. Tasks documented as "connection not applicable in Zoho Creator" (`zoho.crm.*`, `zoho.connect.*`, and the `zoho.sign.*` tasks whose doc says so) or with no connection parameter (`zoho.map.*`, `zoho.sdp.invokeUrl`) take none.
**Why:** Tokens rotate; Connections handle refresh automatically and keep secrets out of source code.

### URL-encode dynamic values
**When:** Passing user-supplied data (names, emails, query params) into an outbound URL.
**Do:** Encode before concatenating. Spaces, `&`, `%`, `+`, `#`, `?` will break parsing or be misinterpreted otherwise.

### Send email via Microsoft Outlook (Graph API)
Uses a Connection that holds the Graph token (`Onedrive` in this example) and calls `/users/{id}/sendMail`:

```deluge
Header_Head = Map();
Header_Head.put("Authorization", thisapp.Onedrive.getAuth());
Header_Head.put("Content-Type", "application/json");
Datamap = Map();
Messagemap = Map();
Messagemap.put("subject", "Meet for lunch?");
Bodymap = Map();
Bodymap.put("contentType", "Text");
Bodymap.put("content", "The new cafeteria is open.");
Messagemap.put("body", Bodymap);
// To
toRecipientslist = List();
emailmap = Map();
emailmap.put("address", "user@example.com");
recipientmap = Map();
recipientmap.put("emailAddress", emailmap);
toRecipientslist.add(recipientmap);
// CC
ccRecipientslist = List();
ccemailmap = Map();
ccemailmap.put("address", "cc@example.com");
ccrecipientmap = Map();
ccrecipientmap.put("emailAddress", ccemailmap);
ccRecipientslist.add(ccrecipientmap);
Messagemap.put("toRecipients", toRecipientslist);
Messagemap.put("ccRecipients", ccRecipientslist);
Datamap.put("message", Messagemap);
Datamap.put("saveToSentItems", "true");
Send_email = invokeurl
[
    url : "https://graph.microsoft.com/v1.0/users/<userid>/sendMail"
    type : POST
    parameters : Datamap.toString()
    headers : Header_Head
];
```

`saveToSentItems = "true"` → message appears in the sender's Sent Items; `"false"` → no Sent Items entry.

### Zoho Inventory -- Create a Manufacturer (undocumented)
This endpoint exists but is not in the public Inventory API docs:

```deluge
manumap = Map();
manumap.put("name", "API TEST");
New_Manufacturer = invokeurl
[
    url : "https://www.zohoapis.com/inventory/v1/manufacturers?organization_id=<org_id>"
    type : POST
    parameters : manumap.toString()
    connection : "zinventory"
];
```

### Zoho Inventory -- List all Manufacturers (undocumented)
```deluge
response = invokeurl
[
    url : "https://www.zohoapis.com/inventory/v1/manufacturers?organization_id=<org_id>"
    type : GET
    connection : "zinventory"
];
```

### Send a WhatsApp message with media via Twilio
Twilio is a built-in connector, so authenticate through a Twilio connection (`connector = <Twilio link_name from fetchAllConnector>`) — never build a Basic auth header from a hardcoded SID/token. The Account SID in the URL is an identifier, not a secret. `MediaUrl` must be a publicly-accessible link (e.g. a Creator published record-PDF link):

```deluge
mp = Map();
mp.put("To", "whatsapp:+<recipient_number>");
mp.put("From", "whatsapp:+<twilio_number>");
mp.put("MediaUrl", "<public_media_url>");
resp = invokeurl
[
    url: "https://api.twilio.com/2010-04-01/Accounts/<TWILIO_ACCOUNT_SID>/Messages.json"
    type: POST
    parameters: mp
    connection: "twilio_connection"
];
```

### Bundle multiple files into a single zip and upload back
**When:** A record has multiple File-Upload fields; combine them into one zip stored in another File-Upload field.
**Do:**

```deluge
file1 = invokeurl
[
    url : "https://creator.zoho.com/api/v2/<username>/<app_name>/report/<report_linkname>/" + input.ID + "/<file_upload_field_name>/download"
    type : GET
    connection : "creator"
];
file2 = invokeurl
[
    url : "https://creator.zoho.com/api/v2/<username>/<app_name>/report/<report_linkname>/" + input.ID + "/<file_upload_field_name>/download"
    type : GET
    connection : "creator"
];
AllFiles = List();
AllFiles.add(file1);
AllFiles.add(file2);
zip_file = AllFiles.compress("compressed_file");
zip_file.setParamName("file");
UploadFilesOnCreator = invokeurl
[
    url : "https://creator.zoho.com/api/v2/<username>/<app_name>/report/<report_name>/<record_id>/<File_upload_fieldname>/upload"
    type : POST
    files : zip_file
    connection : "creator_connection_name"
];
```

See `miscTips.md` for the compress function size limits (2 MB max input, 500 KB max output zip).
