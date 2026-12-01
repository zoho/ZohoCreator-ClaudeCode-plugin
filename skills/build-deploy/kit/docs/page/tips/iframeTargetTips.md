# Open Links Inside an Iframe (No Page Reload)

A pattern for HTML-snippet pages where a **link, button-styled link, or search form triggers navigation** but the destination should render **inside an iframe on the same page** — instead of reloading the parent page or navigating away.

## Related references

- [`deluge/openurl/functionality-based-urls.md`](../../deluge/openurl/functionality-based-urls.md) — the canonical reference for embed URLs (`form-embed`, `report-embed`, `page-embed`), default-value / filter / sort / group / print / export query parameters, and the operator constants table used with `_op` filters.
- [`deluge/openurl/style-based-urls.md`](../../deluge/openurl/style-based-urls.md) — all `zc_*` query parameters that control chrome (`zc_Header`, `zc_Footer`), record-action visibility (`zc_AddRec`, `zc_EditRec`, `zc_RecSelect`, …), colors (`zc_HdrClr`, `zc_BdrClr`, `zc_BgClr`), and field/header/footer sizing.
- [`deluge/openurl/navigational-urls.md`](../../deluge/openurl/navigational-urls.md) — `#Form:`, `#View:`, and `#Script:` patterns. **Not for iframe `src`**, but useful inside the iframed component to escape the frame (`#Script:page.parent.refresh`, `#Script:page.parent.back`, `#Script:dialog.closeAll`).

## When to use

- A dashboard page has a left/top control area (search field, action links, button-styled links) and a right/bottom preview area.
- Clicking a control should swap the preview content **without re-rendering the page** (no flicker, scroll position kept, control-area state preserved).
- The preview content is another Creator component (form / report / page) — referenced by its **embed URL**.

## Core idea

Every Creator form, report, and page exposes an **embed URL** documented in [`functionality-based-urls.md` → Permalink and embed](../../deluge/openurl/functionality-based-urls.md):

| Component | Embed segment |
|---|---|
| Form   | `form-embed/<form_link_name>`     |
| Report | `report-embed/<report_link_name>` |
| Page   | `page-embed/<page_link_name>`     |

Built onto the standard app base `https://<base_url>/<account_owner_name>/<app_link_name>/`, this is the **only URL form that resolves inside an iframe**. The in-app `#View:` / `#Form:` / `#Page:` fragments from [`navigational-urls.md`](../../deluge/openurl/navigational-urls.md) work only inside the Creator app shell — they will not render as iframe `src`.

In HTML, an `<a>` or `<form>` with `target="<iframeName>"` opens its destination **inside the iframe whose `name` matches** — not the whole window. The parent page never reloads; only the iframe swaps.

So:

1. Drop an iframe with a `name` and an initial embed-URL `src`.
2. Render anchor links (plain or button-styled) and a search form as plain HTML.
3. Point each `href` / `action` at **another embed URL** and set `target="<iframeName>"`.

> **Not supported:** `<button onclick="openUrl(...)">` — Deluge's `openUrl()` is not callable from inline JS, so this won't work in an HTML snippet. Use an `<a>` styled as a button instead.

## Example: Product preview pane

A page with three button-styled report links, a page-embed link, and a search box on the left. Clicking a link or submitting the search loads the corresponding component **inside the iframe on the right** — the page itself, the links, and the search box stay put.

```html
<%{
    // Embed URLs — built from Zoho variables so the same snippet works across owners/apps.
    //   zoho.adminuser → application owner
    //   zoho.appname   → application link name
    // Segments come from functionality-based-urls.md (Permalink and embed table):
    //   report-embed/<link>  → reports
    //   page-embed/<link>    → pages
    //   form-embed/<link>    → forms (not used here)
    base       = "https://creatorapp.zoho.com/" + zoho.adminuser + "/" + zoho.appname + "/";
    reportBase = base + "report-embed/";
    pageBase   = base + "page-embed/";

    // zc_Header / zc_Footer chrome params — see style-based-urls.md.
    chrome = "?zc_Header=false&zc_Footer=false";

    allProductsUrl = reportBase + "All_Products/"        + chrome;
    inStockUrl     = reportBase + "In_Stock_Products/"   + chrome;
    onSaleUrl      = reportBase + "On_Sale_Products/"    + chrome;
    summaryPageUrl = pageBase   + "Product_Summary/"     + chrome;

    // Initial iframe src — what loads before the user clicks anything.
    initialSrc = allProductsUrl;
%>
<style>
    .preview-shell {
        display: grid;
        grid-template-columns: 260px 1fr;
        gap: 16px;
        height: 80vh;
    }
    .preview-controls {
        display: flex;
        flex-direction: column;
        gap: 12px;
        padding: 12px;
        border-right: 1px solid #e5e5e5;
    }
    /* Button-styled anchor (replaces <button onclick=openUrl(...)>, which is not supported) */
    .preview-controls a.nav-btn {
        padding: 10px 14px;
        border: 1px solid #d0d5dd;
        border-radius: 8px;
        background: #fff;
        text-align: left;
        cursor: pointer;
        text-decoration: none;
        color: #12132b;
        display: block;
    }
    .preview-controls a.nav-btn:hover {
        background: #f3f5f8;
    }
    .preview-search input {
        width: 100%;
        padding: 8px 10px;
        border: 1px solid #d0d5dd;
        border-radius: 6px;
    }
    .preview-frame {
        width: 100%;
        height: 100%;
        border: 1px solid #e5e5e5;
        border-radius: 8px;
    }
</style>

<div class="preview-shell">

    <!-- 1. CONTROL AREA — links + search. Never reloads. -->
    <div class="preview-controls">

        <!-- (a) Report embeds — target="previewFrame" swaps only the iframe. -->
        <a class="nav-btn" href="<%=allProductsUrl%>" target="previewFrame">All Products</a>
        <a class="nav-btn" href="<%=inStockUrl%>"     target="previewFrame">In Stock</a>
        <a class="nav-btn" href="<%=onSaleUrl%>"      target="previewFrame">On Sale</a>

        <!-- (b) Page embed — loads a Creator page (Product_Summary) into the same iframe. -->
        <a class="nav-btn" href="<%=summaryPageUrl%>" target="previewFrame">Summary (page)</a>

        <!-- (c) Plain HTML search form — also targets the iframe.
                 action is the All_Products embed URL; the input name (`searchKey` here)
                 is the Deluge script name of the field to filter on — per the
                 `#Report:<link>?<FieldName>=<value>` filter pattern in
                 functionality-based-urls.md → Reports. -->
        <form class="preview-search"
              action="<%=allProductsUrl%>"
              method="get"
              target="previewFrame">
            <input type="hidden" name="zc_Header" value="false" />
            <input type="hidden" name="zc_Footer" value="false" />
            <input type="text"   name="searchKey" placeholder="Search products..." />
        </form>
    </div>

    <!-- 2. PREVIEW AREA — iframe whose `name` matches the targets above.
            src MUST be a full embed URL; see functionality-based-urls.md. -->
    <iframe name="previewFrame"
            class="preview-frame"
            src="<%=initialSrc%>">
    </iframe>

</div>
<%}%>
```

### What makes this work

| Trigger | How it reaches the iframe |
|---|---|
| `<a href="<embed-url>" target="previewFrame">` | Browser loads the embed URL inside the iframe whose `name="previewFrame"`. |
| `<form action="<embed-url>" target="previewFrame">` | The submitted GET URL is rendered inside the iframe; the parent page stays put. |

If `target` is omitted (or set to `_self` / `_top`), the **whole page reloads** — which is exactly what this pattern is avoiding.

## URL rules

- **Iframe `src` → embed URL only.** Build it as `https://creatorapp.zoho.com/<zoho.adminuser>/<zoho.appname>/<segment>/<linkname>/`, where `<segment>` is one of `report-embed` / `form-embed` / `page-embed` — see [`functionality-based-urls.md` → Permalink and embed](../../deluge/openurl/functionality-based-urls.md). Do **not** use `#View:` / `#Form:` / `#Page:` from [`navigational-urls.md`](../../deluge/openurl/navigational-urls.md) as iframe `src` — those fragments only navigate inside the Creator app shell.
- **Build the URL from Zoho variables**, not hardcoded strings, so the snippet stays portable across owners and apps:
  - `zoho.adminuser` — application owner.
  - `zoho.appname` — application link name.
- **Anchor / form `href` / `action` → also use the same embed URL pattern.** The URL needs to be a directly fetchable page; fragment shortcuts don't resolve inside the iframe context.
- **Append style params** from [`style-based-urls.md`](../../deluge/openurl/style-based-urls.md) to control chrome and read-only affordances:
  - `zc_Header=false&zc_Footer=false` — hide the embedded component's header and footer.
  - `zc_AddRec=false&zc_EditRec=false&zc_DelRec=false&zc_Search=false&zc_ColMenu=false&zc_RecSelect=false` — strip read-only/edit affordances on reports.
  - Colors / sizes (`zc_HdrClr`, `zc_BgClr`, `zc_InpFieldWidth`, …) for visual integration with the parent page.
- **Append functional params** from [`functionality-based-urls.md`](../../deluge/openurl/functionality-based-urls.md) to drive what the embed shows:
  - Form defaults — `form-embed/<link>?<FieldName>=<value>`.
  - Report filter (EQUALS) — `?<FieldName>=<value>`; non-equal operators add `&<FieldName>_op=<constant>` (constants table in that doc).
  - Sort / group — `?sortBy=<F>:true;<F2>:false`, `?groupBy=<F>:true`.
  - Page params — `?<paramName>=<paramValue>`.

## Gotchas

- The iframe `name` and the `target=` value are **case-sensitive** and must match exactly.
- `target="_blank"` opens a new tab; `target="_top"` reloads the whole window — neither hits the iframe.
- The embed URL must be **publicly embeddable** (Permissions → "Allow this component to be embedded"). Otherwise the iframe shows a login or blocked-frame error.
- `<button onclick="openUrl(...)">` does **not** work — `openUrl()` is a Deluge function, not a JS function. Use an `<a>` styled as a button instead (see `.nav-btn` in the example).
- Inside the iframe, use the `#Script:` patterns from [`navigational-urls.md`](../../deluge/openurl/navigational-urls.md) to interact with the parent — e.g. `#Script:page.parent.refresh` to reload the host page after a successful embedded submit, or `#Script:dialog.closeAll`. To make an in-iframe anchor escape the frame entirely, set `target="_top"`.
- The iframe has its own scroll context; if the embedded report is tall, give the iframe a fixed `height` (as above) rather than relying on auto-sizing.

## Reuse checklist

1. Decide which component the iframe should show first, and build its embed URL from `zoho.adminuser` + `zoho.appname` + the right segment (`report-embed` / `form-embed` / `page-embed`) — see [`functionality-based-urls.md`](../../deluge/openurl/functionality-based-urls.md).
2. Add an `<iframe name="<frameName>" src="<initialEmbedUrl>">` somewhere on the page.
3. For every clickable control that should swap the preview:
   - `<a href="<embedUrl>" target="<frameName>">` (style it as a button if needed), **or**
   - `<form action="<embedUrl>" method="get" target="<frameName>">` for input-driven navigation.
4. Append chrome params from [`style-based-urls.md`](../../deluge/openurl/style-based-urls.md) (`zc_Header=false`, `zc_Footer=false`, action toggles, colors) and functional params from [`functionality-based-urls.md`](../../deluge/openurl/functionality-based-urls.md) (filters, sort/group, form defaults).
5. Verify: clicking a control updates **only the iframe**; scroll position, form state, and the parent page's address bar stay unchanged.
