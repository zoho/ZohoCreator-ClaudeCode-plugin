# Pages & Templates -- Tips & Tricks

Curated platform pitfalls and idioms for pages, snippets, and record templates. Read with `page/index.md`.

### Use Record Template for basic PDFs
**When:** Need a printable PDF from a single record.
**Do:** Use a Record Template; avoid complex scripting unless heavy customization is required.

### Page break inside Record Summary / templates
**When:** Force a page break at a specific point in the template.
**Do:** Add `style="page-break-after: always;"` to the `div` element after which the break should happen:

```html
<div style="page-break-after: always;">
    ...content above the break...
</div>
```

Behaviour can change across Creator updates -- always test in the actual print preview before suggesting to a customer.

### Repeated header / footer on every page (PDF / print)
**When:** Header or footer should appear on every page of a multi-page template.
**Do:** Mark the header block with `zcpage-headerhtml="true"` (analogously for footer):

```html
<div class="mr-auto p-2" zcpage-headerhtml="true">
    <h1>Quotation Details</h1>
    ...
</div>
```

Reference: https://help.zoho.com/portal/en/community/topic/way-to-make-header-and-footer-repeat-in-page-or-record-template

### A4-sized page template
**When:** Designing print-perfect pages with deterministic page breaks.
**Do:** Use this scaffold as a starting point. (Note: original from KB has nested rather than sibling `js_page` divs; that nesting is what drives the cascading `page-break-before` -- preserved as-is.)

```html
<%{%>
<style>
:root {
    --jsHorizontalPagePadding: 1.75cm;
    --jsVerticalPagePadding: 1.75cm;
}
.js_page_container * {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}
.js_page_container {
    font-family: 'Poppins';
}
.js_page {
    padding: 12px;
    background: white;
    width: 21cm;
    height: 29.7cm;
    display: flex;
    align-items: center;
    justify-content: center;
}
.js_page:not(.js_page1) {
    page-break-before: always;
}
.js_page_section {
    border: 0.5px solid #000;
    width: calc(21cm - var(--jsHorizontalPagePadding));
    height: calc(29.7cm - var(--jsVerticalPagePadding));
}
</style>
<div class="js_page_container">
<div class="js_page js_page1">
<div class="js_page_section">Page 1
<div class="js_page js_page2">
<div class="js_page_section">Page 2
<div class="js_page js_page3">
<div class="js_page_section">Page 3
<%}%>
```

### Embed a form inside a page for inline data entry
**When:** Users should submit records without leaving a dashboard view.
**Do:** Place a form directly on the page (`<embeddedForm>`) -- see `page/embeddedForm.md`.

### Alert dialog on button click (workaround)
**When:** Clicking a button needs to display a modal alert with custom message and OK. Direct `alert` from a button workflow isn't available.
**Do:** Create a dedicated Alert page and `openUrl` to it with the message as a query param. The page uses the Creator icon sprite for the dialog icon and is opened in a popup window.

> Verbatim from KB Row 35 -- HTML has unbalanced tags (e.g. `</div class="Page">` is invalid, divs are not all closed). Review and balance the structure before deploying.

```html
<%{
// https://static.zohocdn.com/creator/app/images/modern-theme-sprite.28e891f10dc0555a20482177e1b8a9e7.svg
// (This SVG contains all the icons used in Zoho Creator; reposition the icon via .zc-live-empty-record::before background-position)
%>
<style>
.zc-live-empty-record::before {
    content: "";
    background-position: -7px -1168px !important;
    display: block;
    margin: 0 auto;
    background: url("https://static.zohocdn.com/creator/app/images/modern-theme-sprite.28e891f10dc0555a20482177e1b8a9e7.svg");
    width: 100px;
    height: 100px;
}
.zc-live-empty-record::before {
    content: "";
    margin: 0 auto;
}
.zc-live-empty-record {
    font-size: .90625rem;
    color: #12132b;
    text-shadow: none;
}
.ok-button {
    border: none;
    border-radius: 8px;
    cursor: pointer;
    padding: 12px 24px;
    min-width: 120px;
    font-family: Arial, sans-serif;
    background-color: var(--theme_brand_color);
    color: white;
    text-transform: uppercase;
    box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
}
.ok-button:hover {
    background-color: #34495e;
    box-shadow: 0 6px 8px rgba(0, 0, 0, 0.15);
}
.ok-button:active {
    background-color: #1a242f;
    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
    transform: translateY(1px);
}
.ok-button:focus {
    outline: none;
    box-shadow: 0 0 0 3px rgba(44, 62, 80, 0.5);
}
.BelowElem {
    padding: 26px 6px;
    width: 100%;
    text-align: center;
}
</style>
</div class="Page">
<div elname="relatedNoDataElement" class="zc-live-empty-record" blockidentifier="datablock1"><%=ifnull(input.info,"Please provide message with variable -    ?info=Message")%><div class="zc-dem-more-records hide " ismorestriphide="hide" id="zc-morerecord-cont" >
<div class="BelowElem">
Ok
<%
}%>
```

### Multiple independent image carousels on one page (no JS)
**When:** A page needs several image carousels working independently using only HTML + CSS + a Deluge helper.
**Do:** Define one helper function `Design.ImageCarosal(list image_list, string uniqueID)` and call it once per carousel with a unique `uniqueID`. The function emits radio buttons + CSS that drive sibling-selector animation.

> Verbatim from KB Row 36 -- page snippet has divs nested when siblings were intended, and the function contains literal newlines inside concatenated strings. Review before deploying.

Page snippet:

```html
<style>
.CarosalContent {
    display: flex;
    flex-wrap: wrap;
    gap: 20px;
    padding: 12px;
    width: CALC(100% - 30px);
    justify-content: space-evenly;
}
.carousel-instance {
    flex: 0 0 calc(48% - 35px);
    max-width: 100%;
    box-sizing: border-box;
}
@media screen and (max-width: 600px) {
    .carousel-instance {
        flex: 0 0 100%;
        max-width: 100%;
    }
}
</style>
<div class="page-container">
    <div class="CarosalContent">
        <div class="carousel-instance">
<%=thisapp.Design.ImageCarosal({"img1","img2"},"MainBanner")%>
        <div class="carousel-instance">
          <%=thisapp.Design.ImageCarosal({"img1","img2","img3","img4"},"SecondBanner")%>
         <div class="carousel-instance">
          <%=thisapp.Design.ImageCarosal({"img1","img2","img3","img4"},"2SecondBanner")%>
   <div class="carousel-instance">
          <%=thisapp.Design.ImageCarosal({"img1","img2","img3","img4"},"3SecondBanner")%>
   <div class="carousel-instance">
          <%=thisapp.Design.ImageCarosal({"img1","img2","img3","img4"},"e4SecondBanner")%>
```

Helper function:

```deluge
string Design.ImageCarosal(list image_list, string uniqueID)
{
    total_images = image_list.size();
    container_width = total_images * 100;
    move_percent = 100.0 / total_images;
    radio_html = "";
    image_html = "";
    dots_html = "";
    arrows_html = "";
    css_logic = "";
    count = 0;
    for each img in image_list
    {
        idx = count + 1;
        instance_id = "group-" + uniqueID + "-slide-" + idx;
        checked = if(idx == 1,"checked","");
        radio_html = radio_html + "<input type='radio' class='carousel-state' name='nav-" + uniqueID + "' id='" + instance_id + "' " + checked + ">";
        image_html = image_html + "<img src='" + img + "'>";
        dots_html = dots_html + "<label for='" + instance_id + "' class='dot-label'></label>";
        prev_idx = if(idx == 1,total_images,idx - 1);
        next_idx = if(idx == total_images,1,idx + 1);
        prev_id = "group-" + uniqueID + "-slide-" + prev_idx;
        next_id = "group-" + uniqueID + "-slide-" + next_idx;
        arrows_html = arrows_html + "<div class='arrows-wrapper' id='arrows-" + instance_id + "'>";
        arrows_html = arrows_html + "<label for='" + prev_id + "' class='prev-arrow'>&#10094;</label>";
        arrows_html = arrows_html + "<label for='" + next_id + "' class='next-arrow'>&#10095;</label>";
        arrows_html = arrows_html + "
";
        offset = count * move_percent;
        css_logic = css_logic + "#" + instance_id + ":checked ~ .carousel-container .slides-inner { transform: translateX(-" + offset + "%); }";
        css_logic = css_logic + "#" + instance_id + ":checked ~ .dot-container label[for='" + instance_id + "'] { background-color: #333; }";
        css_logic = css_logic + "#" + instance_id + ":checked ~ .carousel-container #arrows-" + instance_id + " { display: flex; }";
        count = count + 1;
    }
    style_block = "<style>";
    style_block = style_block + ".carousel-state { display: none; }";
    style_block = style_block + ".carousel-container { position: relative; width: 100%; overflow: hidden; border-radius: 12px; border: 1px solid #eee; background: #f9f9f9; }";
    style_block = style_block + ".slides-inner { display: flex; width: " + container_width + "%; transition: transform 0.6s cubic-bezier(0.7, 0, 0.3, 1); }";
    style_block = style_block + ".slides-inner img { width: 100%; height: 220px; object-fit: cover; }";
    // Rounded Arrow Styles
    style_block = style_block + ".arrows-wrapper { display: none; }";
    style_block = style_block + ".prev-arrow, .next-arrow { position: absolute; top: 50%; transform: translateY(-50%); z-index: 10; width: 35px; height: 35px; border-radius: 50%; display: flex; align-items: center; justify-content: center; background: rgba(255, 255, 255, 0.9); color: #000; font-size: 14px; cursor: pointer; box-shadow: 0 2px 4px rgba(0,0,0,0.1); transition: 0.3s; }";
    style_block = style_block + ".prev-arrow { left: 8px; } .next-arrow { right: 8px; }";
    style_block = style_block + ".prev-arrow:hover, .next-arrow:hover { background: #000; color: #fff; }";
    style_block = style_block + ".dot-container { text-align: center; padding: 10px 0 30px 0; }";
    style_block = style_block + ".dot-label { display: inline-block; height: 8px; width: 8px; background-color: #ccc; border-radius: 50%; margin: 0 4px; cursor: pointer; }";
    style_block = style_block + css_logic + "</style>";
    content = "<div class='carousel-instance'>" + radio_html;
    content = content + "<div class='carousel-container'>" + arrows_html + "<div class='slides-inner'>" + image_html + "
";
    content = content + "<div class='dot-container'>" + dots_html + "
" + style_block + "
";
    return content;
}
```
