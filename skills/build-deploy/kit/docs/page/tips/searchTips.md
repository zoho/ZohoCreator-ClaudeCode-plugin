# Search Navbar Pattern

A reusable pattern for building a **search navbar** at the top of a page — combines an embedded search form with action icons (cart / wishlist / etc.) and an embedded results report below.

## When to use

- A product/catalog page with a search bar + dropdown filter + quick-action icons.
- Cases where the icons need **conditional links** (e.g. open the cart only if it has items; otherwise show an alert popup).
- Embed pattern: search form + icons sit in a fixed navbar, results render in a scrollable area below.

## Structure

```
<%{
    serviceUser = Service_User[Email == zoho.loginuserid];
    %>
<style> /* navbar + form styling */ </style>

<div class="whole_container">

    <!-- 1. Search navbar (form + action icons) -->
    <div class="search-navbar">
        <div id="searchForm"
             zc_mobileView='inline'
             elName='zc-component'
             formLinkName='Product_Search'
             params='zc_Header=false&amp;zc_SuccMsg=...&amp;zc_SubmitVal=Submit&amp;zc_ResetVal=Reset&zc_Focus=false'>
        </div>

        <div class="cart-wish-icon-div">
            <%
                // resolve icon link based on user state
                wishlisticonurl = ...;
                carticonurl     = ...;
            %>
            <a class="whishlist-icon" href="<%=wishlisticonurl%>"> <svg>...</svg> </a>
            <a class="cart-icon"      href="<%=carticonurl%>">     <svg>...</svg> </a>
        </div>
    </div>

    <!-- 2. Results area (embedded report driven by the form's submit params) -->
    <div class="embedstyle">
        <div elName='zc-component'
             viewLinkName='Products'
             params='category_var=&subCategory=&searchKey=&start=1&end=12'
             zc_mobileView='inline'
             style="border:0;background:transparent;">
        </div>
    </div>
</div>
<% } %>
```

## Key parts

### 1. Embedded search form

Use a stateless form (e.g. `Product_Search`) embedded via:

```html
<div id="searchForm"
     elName='zc-component'
     formLinkName='Product_Search'
     params='zc_Header=false&zc_SubmitVal=Submit&zc_ResetVal=Reset&zc_Focus=false'>
</div>
```

Important `params`:
- `zc_Header=false` — hides the embedded form's title bar.
- `zc_SubmitVal` / `zc_ResetVal` — button labels.
- `zc_Focus=false` — don't auto-focus the first field on load.

### 2. Conditional action icons (cart / wishlist)

Resolve the `href` for each icon in Deluge **before** rendering — based on the current user's data — so the same `<a>` opens different forms/reports/popups depending on context:

```deluge
serviceUser = Service_User[Email == zoho.loginuserid];

// Wishlist icon
if (serviceUser.count() > 0) {
    wishlist = Wishlist[Service_User.Email == zoho.loginuserid];
    if (wishlist.count() > 0) {
        wishlisticonurl = "#Report:My_Wishlist_Report?zc_LoadIn=dialog&zc_Header=true&...";
    } else {
        wishlisticonurl = "#Form:Alert?zc_LoadIn=dialog&zc_Header=false&Message=Your wishlist is empty!";
    }
} else {
    wishlisticonurl = "#Form:Alert?zc_LoadIn=dialog&zc_Header=false&Message=The wishlist can only be accessed by the service user";
}
```

Then render:

```html
<a class="whishlist-icon" href="<%=wishlisticonurl%>"> <svg>...</svg> </a>
```

### 3. URL fragment patterns

| Target | Fragment | Example |
|---|---|---|
| Open a form as popup | `#Form:<linkname>?zc_LoadIn=dialog&...` | `#Form:Alert?zc_LoadIn=dialog&zc_Header=false&Message=...` |
| Open a report as popup | `#Report:<linkname>?zc_LoadIn=dialog&zc_Header=true&...` | `#Report:My_Wishlist_Report?zc_LoadIn=dialog&zc_Header=true` |
| Open a page as popup | `#Page:<linkname>?zc_LoadIn=dialog` | `#Page:Order?zc_LoadIn=dialog` |

Common params for popup navigation:
- `zc_LoadIn=dialog` — opens in a popup overlay (instead of navigating away).
- `zc_Header=false` / `zc_Header=true` — show/hide the popup header.
- `zc_Footer=true|false` — show/hide footer / pagination.
- `zc_AddRec=false`, `zc_EditRec=false`, `zc_DuplRec=false`, `zc_DelRec=false`, `zc_Search=false`, `zc_ColMenu=false`, `zc_MoreAction=false`, `zc_RecSelect=false` — strip read-only/edit affordances when embedding.
- `Message=...` — used for the built-in `Alert` form to display a single message.

### 4. Embedded report below the navbar

Wire the form's submit values into a report embed by passing them via `params`:

```html
<div elName='zc-component'
     viewLinkName='Products'
     params='category_var=&subCategory=&searchKey=&start=1&end=12'
     zc_mobileView='inline'>
</div>
```

The form's `onSuccess` typically navigates with the same fragment style (`#View:Products?category_var=...&searchKey=...`) so the report below re-renders with the new filters.

## CSS pattern notes

The navbar relies on a few CSS variables for consistent sizing:

```css
:root{
    --drop-down-width: 283px;
    --input-height: 52px;
    --search-bar-width: 260px;
}
```

Use these on:
- The select2 dropdown (`.search-navbar .select2-container`)
- The text field (`.search-navbar div[elname="formRow"] > div .form-group .zc_textfield`)
- The icon anchors (`.cart-wish-icon-div a`)

so all three line up at the same height (`--input-height`) regardless of internal padding.

The search field's leading-search-icon and the dropdown's leading-icon are injected via `::before` pseudo-elements using inline SVG `data:` URIs — no external image file needed.

## Reuse checklist

To adapt this pattern to another search context:

1. **Form** — change `formLinkName='Product_Search'` to your form's link name.
2. **Submit params** — adjust the form's `onSuccess` workflow to redirect to the right `#View:` with the user's chosen filter values.
3. **Action icons** — replace the wishlist/cart Deluge blocks with whatever your domain needs (e.g. notifications, history). Each icon should compute its `href` from a Deluge query against the current user's data.
4. **Empty-state fallback** — for every action that requires data, fall back to `#Form:Alert?...&Message=...` so the user sees a clear popup instead of a broken page.
5. **Results embed** — point the lower embed at the correct view (`viewLinkName=...`) and pass starting filter params.
