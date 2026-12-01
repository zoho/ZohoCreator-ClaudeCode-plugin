# ZML Snippet — ZML with Embedded Deluge

## Overview

> **Last resort, not the default.** Prefer an HTML snippet or a custom widget (`<widgets>`, whichever suits the use case better) first. Native components (`<chart>`, `<gauge>`, `<board>`, `<panel>`, embedded report/form) and ZML snippets are only for what neither can express. See the order of preference in [index.md](./index.md#feature-catalog).

ZML Snippets embed **ZML markup with server-side Deluge logic** inside a CDATA block. The snippet body is a Deluge program (wrapped in `<% ... %>`) that **emits ZML markup** by switching out of the Deluge context using `%>` (to start ZML) and back into Deluge using `<%` (to resume code). This enables fully dynamic, data-driven UIs where Deluge loops, conditions, and queries directly produce ZML rows, columns, and components.

**ZML Element:** `<dspZml>`

See also: [Feature Catalog in index.md](./index.md#supported-page-features)

---

## ZML Syntax

A ZML Snippet body always **starts and ends in a Deluge block**. Inside Deluge, you "drop into" ZML with `%>` and return to Deluge with `<%`. The whole body is wrapped in a single outer `<%{ ... }%>` block.

```xml
<dspZml id="snippet_1">
  <![CDATA[
    <%{
      dev = Developer[Email == zoho.loginuserid];
      if(!dev.Team.Team_Name.contains("Product Management"))
      {
        %><panel><pr width='fill'><pc width='100%' bgColor='#FFFFFF' padding='20px'>
          <pr bgColor='#3590e1'>
            <pc hAlign='left' width='28%' padding='10px'>
              <text value='My Updates' color='#3d3d3d' size='5' bold='true'/>
            </pc>
          </pr>
        <%
          for each var in Updates[Users.Email.contains(zoho.loginuserid)]
          {
            url = "#Report:My_Updates?Title=" + var.Title;
            %><pr width='fill' padding='10px'>
              <pc hAlign='left' padding='10px'>
                <text value='<%=var.Title%>'
                      action='Link' url='<%=url%>' target='new-window'
                      size='18px' color='theme'/>
              </pc>
            </pr><%
          }
        %></pc></pr></panel><%
      }
    }%>
  ]]>
</dspZml>
```

---

## Structure

| Part                         | Syntax                  | Description                                                                 |
|------------------------------|-------------------------|-----------------------------------------------------------------------------|
| Wrapper element              | `<dspZml id="...">`     | Container element with unique ID                                            |
| CDATA block                  | `<![CDATA[...]]>`       | Wraps content to prevent XML parsing of `<` and `>` inside the snippet      |
| Outer Deluge block           | `<%{ ... }%>`           | The entire body executes as Deluge; ZML is emitted as output                |
| Deluge → ZML transition      | `%>`                    | Closes the Deluge block and begins emitting raw ZML markup                  |
| ZML → Deluge transition      | `<%`                    | Resumes Deluge code after a ZML segment                                     |
| Expression tag               | `<%= var %>`            | Outputs a Deluge value inline inside a ZML attribute or text                |

> **Mental model:** Treat the snippet like a server-side template. Code runs top-to-bottom; whenever you `%>` you are "printing" ZML; whenever you `<%` you are back to scripting.

---

## Attributes

### `<dspZml>` attributes

| Attribute     | Type   | Required | Description                                                                                                                                                                                  |
|---------------|--------|----------|----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| `id`          | String | Yes      | Unique snippet identifier                                                                                                                                                                    |
| `elementName` | String | Recommended | Human-readable name. Used to derive the split-out `.dszml` filename (`<ElementName>.dszml`). When absent, the split logic falls back to `id`. Add this whenever you plan to split the snippet into a separate file. |

### Tags and attributes observed in ZML snippets

The following tags and attributes are used in the documented examples and in real-world snippets such as task-list/table layouts.

#### Supported/observed tags in sample-based layouts

- `<panel>`
- `<pr>`
- `<pc>`
- `<text>`
- `<image>`
- `<button>`
- `<prefix>` (child of `<text type='Form Data'>`)
- `<suffix>` (child of `<text type='Form Data'>`)
- `<dspZml>`

#### Common attributes by tag

| Tag | Common attributes seen in examples/samples |
|-----|--------------------------------------------|
| `<panel>` | `elementName`, `title`, `titleSize`, `boldTitle`, `italicTitle`, `titleColor` |
| `<pr>` | `width`, `height`, `padding`, `paddingTop`, `paddingRight`, `paddingBottom`, `paddingLeft`, `margin`, `marginTop`, `marginRight`, `marginBottom`, `marginLeft`, `bgColor`, `cornerRadius` |
| `<pc>` | `width`, `height`, `min-width`, `max-width`, `padding`, `paddingTop`, `paddingRight`, `paddingBottom`, `paddingLeft`, `margin`, `marginTop`, `marginRight`, `marginBottom`, `marginLeft`, `bgColor`, `cornerRadius`, `hAlign`, `vAlign`, `action`, `url`, `componentLinkName`, `appLinkName`, `functionName`, `parameters`, `successMessage`, `target`, `popupWidth`, `popupHeight`, `bgtype`, `bgImage`, `bgImagePosition`, `bgImageRepeat`, `bgHorizontalAlign`, `bgVerticalAlign`, `overlayColor` |
| `<text>` | `margin`, `marginTop`, `marginRight`, `marginBottom`, `marginLeft`, `padding`, `paddingTop`, `paddingRight`, `paddingBottom`, `paddingLeft`, `color`, `size`, `bold`, `italic`, `fontFamily`, `type`, `value`, `criteria`, `numberScale`, `decimalPlaces`, `thousandsSeparator`, `decimalSeparator`, `bgColor`, `cornerRadius`, `action`, `componentLinkName`, `parameters`, `url`, `target`, `popupWidth`, `popupHeight` |
| `<image>` | `margin`, `marginTop`, `marginRight`, `marginBottom`, `marginLeft`, `padding`, `paddingTop`, `paddingRight`, `paddingBottom`, `paddingLeft`, `width`, `height`, `color`, `bgColor`, `type`, `value`, `size`, `cornerRadius`, `iconType`, `action`, `url`, `componentLinkName`, `appLinkName`, `functionName`, `parameters`, `successMessage`, `target`, `popupWidth`, `popupHeight` |
| `<button>` | `text`, `size`, `bold`, `italic`, `fontFamily`, `color`, `bgColor`, `type` (alias: `btnType`), `cornerRadius`, `margin`, `marginTop`, `marginRight`, `marginBottom`, `marginLeft`, `action`, `url`, `componentLinkName`, `appLinkName`, `functionName`, `parameters`, `params`, `successMsg`, `executeWorkflow`, `confirmationMsg`, `confirmButtonText`, `cancelButtonText`, `target`, `popupWidth`, `popupHeight` |
| `<prefix>` | `value`, `size`, `bold`, `italic`, `color` |
| `<suffix>` | `value`, `size`, `bold`, `italic`, `color` |

> Notes:
>
> - The task-list sample also confirms shorthand layout tags like `<pr>` and `<pc>` are used extensively for row/column composition.
> - Attribute names are case-sensitive and should be preserved exactly as authored in ZML.
> - Some attributes are component-specific. For example, `url` is valid for link-like text actions, while `componentLinkName` is used for form/report navigation actions.
>
> ⚠️ **MANDATORY — `<pc>` parent rule**: `<pc>` (page column) MUST always be a direct child of `<pr>` (page row). NEVER place `<pc>` directly inside `<panel>` or any other tag. If you need a column, wrap it in a `<pr>` first.
>
> ⚠️ **MANDATORY — No emojis; use Nucleo icons**: Do NOT use emoji characters (e.g. `✅`, `⚠️`, `🔍`, `📊`, `🛒`, `❤`, `▶`, `📅`, …) inside ZML snippets — not in `<text value='...'>`, not in `<button text='...'>`, not in any attribute that renders to the user. Use `<image type='icon' value='zc-li-<style> <icon-name>' size='<N>px' color='<hex>'/>` instead, where `<style>` is `outline` / `solid` / `filled` and `<icon-name>` is the Nucleo icon link name (e.g. `ui-1-check-circle-08`, `ui-2-time`, `e-commerce-shopping-cart-simple`). Pair the icon with adjacent `<text>` in the same `<pc>` when a label is needed:
>
> ```xml
> <pc bgColor='transparent'>
>   <image type='icon' value='zc-li-outline ui-1-check-circle-08' size='18px' color='#16AD78'/>
> </pc>
> <pc paddingLeft='4px' bgColor='transparent'>
>   <text color='#16AD78' size='14px' bold='true' value='Done'/>
> </pc>
> ```
>
> Rationale: emojis render inconsistently across OS / browser / theme, do not respect the app theme color, and break PDF / print export. Nucleo icons are vector, themable, and match the rest of the Creator UI.

#### Common attribute values

| Attribute | Allowed values |
|---|---|
| `width` / `height` | `fill` (occupy remaining space), `auto` (size to content), `<N>px` (e.g. `18px`), `<N>%` (e.g. `100%`, `50%`), computed `<%=expr%>%` (e.g. `width='<%=input.pct%>%'`) |
| `bgColor` | Hex (`#FFFFFF`), RGBA (`rgba(0, 0, 0, 0)`), `transparent`, themed keyword `theme`. Default for `<pc>` is `#FFFFFF`. |
| `color` | Hex (`#12132B`), RGBA, themed keyword |
| `cornerRadius` | Single value `'10px'` OR CSS shorthand per-corner `'0 4px 4px 0'` (TL TR BR BL) |
| `hAlign` | `left`, `center`, `right`. Default `center`. |
| `vAlign` | `top`, `middle`, `bottom`. Default `middle`. |
| `target` (action) | `new-window`, `same-window`, `popup`. Default `new-window`. |
| `action` (for `<pc>` / `<text>` / `<image>`) | `Link`, `Form`, `Report`, `Page`, `ExecuteFunction` |
| `action` (for `<button>`) | `Link`, `Form`, `Report`, `Page`, `Function` |
| `<image>` `type` | `weburl` (default — use URL in `value`), `gallery` (use file name in `value`), `icon` (use icon family + name in `value`, e.g. `value='zc-li-outline ui-1-check-circle-08'`; add `size` and optional `color`), `computer` (image uploaded via the image picker) |
| `iconType` (image only) | `outline`, `solid`, `filled`. Note: the official KB conveys icon style via the `value` prefix (`zc-li-outline …` / `zc-li-solid …`) rather than a separate attribute; both forms appear in real DS. |
| `<text>` `type` | `Text` (default), `Form Data` (renders an aggregate over a report's column — see the Form Data subsection below) |
| `<text>` `numberScale` | `K` (thousands), `M` (millions), `B` (billions). Only meaningful with `type='Form Data'`. |
| `<text>` `decimalPlaces` | `0`, `1`, `2`, `3` |
| `<text>` `thousandsSeparator` / `decimalSeparator` | `,` or `.` |
| `<text>` / `<button>` `fontFamily` | `Arial`, `Georgia`, `Lato`, `Proxima nova`, `Roboto`, `Roboto slab` |
| `<button>` `type` | `flat` (default), `rounded`. Some DS samples use the alias attribute name `btnType`. |
| `<button>` `executeWorkflow` | `afterConfirmation`. When set, `confirmationMsg`, `confirmButtonText`, and `cancelButtonText` are required. |
| `<pc>` `bgtype` | `gallery` (enables the background-image attributes: `bgImage`, `bgImagePosition`, `bgImageRepeat`, `bgHorizontalAlign`, `bgVerticalAlign`, `overlayColor`) |
| `<pc>` `bgImagePosition` | `fill` (default), `fit`, `tile` |
| `<pc>` `bgImageRepeat` | `repeat` (default), `repeat-x`, `repeat-y`, `no-repeat`. Only when `bgImagePosition='tile'`. |
| `<pc>` `overlayColor` | Hex (default `#0000007f`). Applied on top of the background image. |
| `popupWidth` / `popupHeight` | `<N>px` (only with `target='popup'`) |

#### Value interpolation & escaping

- **Inline Deluge interpolation** inside attribute values: `value='Rs.<%=input.amount%> (<%=input.pct%>%)'` — multiple `<%=...%>` segments can be mixed with literal text and `%` characters.
- **HTML / XML entities** must be escaped inside attribute strings: `&` → `&amp;`, `<` → `&lt;`, `>` → `&gt;`. Example: `value='Taxes &amp; Fees'`.
- **Void / self-closing tags**: `<image .../>` and `<button .../>` may self-close when they have no child content.
- **Spacer cell**: an empty `<pc> </pc>` (with whitespace or comment) is the canonical way to render a blank column, horizontal rule, or gap.

#### Popup form action (text/pc/button)

```
<text action='OpenForm'
      componentLinkName='Set_goal_stateless_form'
      target='popup'
      popupWidth='340px'
      popupHeight='330px'
      value='Set Your Goal'/>
```

`popupWidth` and `popupHeight` are only valid when `target='popup'`.

#### Multiple siblings inside one `<pc>`

A single `<pc>` may contain multiple `<text>` / `<image>` siblings stacked inline — no inner `<pr>` is needed when the elements should render adjacent to each other within the same cell.

```
<pc>
  <text color='#12132B' size='16px' value='Total Invested amount '/>
  <text color='#16AD78' size='16px' bold='true' marginLeft='4px'
        value='Rs.<%=input.amount%> (<%=input.pct%>%)'/>
</pc>
```

#### Form Data text — aggregates with `<prefix>` and `<suffix>`

When `<text type='Form Data'>`, the `value` is a dotted aggregate reference into the app: `<app>.<form-or-report>.<field>.<aggregate>`. Supported aggregates: `sum`, `minimum`, `maximum`, `median`, `average`, `count`, `distinctCount`. Use `criteria` to filter the source set, and the numeric-formatting attributes (`numberScale`, `decimalPlaces`, `thousandsSeparator`, `decimalSeparator`) to control how the value renders.

`<prefix>` and `<suffix>` are children of a Form Data `<text>` only. They render a styled label before / after the aggregate value. Both accept `value` (required), `size`, `bold`, `italic`, `color` — each inheriting from the parent `<text>` when omitted.

```xml
<text type='Form Data'
      value='inventoryapp.northregion.totalstock.sum'
      size='5' bold='true' color='#1a1a1a'
      thousandsSeparator=',' decimalPlaces='0'>
  <prefix value='Stock: ' size='3' color='#5F6199'/>
  <suffix value=' units' size='3' color='#047B33'/>
</text>
```

---

## Deluge Integration Patterns

### 1. Conditional ZML Branches (`if / else`)

Render entirely different layouts based on the logged-in user, record state, or any Deluge expression.

```
<%{
  dev = Developer[Email == zoho.loginuserid];
  if(!dev.Team.Team_Name.contains("Product Management"))
  {
    %><panel> ... developer view ZML ... </panel><%
  }
  else
  {
    %><panel> ... product manager view ZML ... </panel><%
  }
}%>
```

Both branches emit a complete `<panel>` subtree. The `<%` and `%>` boundaries must be balanced — every block that opens with `{` must close with `}` while staying inside Deluge context.

### 2. Looping to Emit Repeating ZML (`for each`)

Iterate over a fetched dataset and emit one ZML row per record.

```
<%
  for each var in Updates[Users.Email.contains(zoho.loginuserid) && Status != "Completed"]
                  sort by Build_Start_Date asc
  {
    url = "#Report:My_Updates?Title=" + var.Title;
    %><pr width='fill' padding='10px'>
        <pc hAlign='left' padding='10px'>
          <text value='<%=var.Title%>'
                action='Link' url='<%=url%>' target='new-window'
                size='18px' color='theme'/>
        </pc>
      </pr><%
  }
%>
```

### 3. Nested Loops with Indexed Iteration (`for each index`)

Use `for each index i in list` when you need the position of an item (e.g. to render a progress tracker where each step's color depends on the current status).

```
<%
  statusList = {"In Development","Automation Requested","Automation Approved","In Testing","QA Passed","Completed"};
  for each index i in statusList
  {
    if(statusList.indexOf(var.Status) >= i)
    {
      color = "theme";
    }
    else
    {
      color = "#E5E5E5";
    }
    %><pc padding='0px' width='18px'>
        <pr width='fill' height='18px'>
          <pc width='14px' bgColor='<%=color%>' cornerRadius='20px'> </pc>
        </pr>
      </pc><%
  }
%>
```

### 4. Building Attribute Strings Dynamically

Sometimes a *group* of attributes is conditional (not just one value). Build the attribute fragment as a Deluge string and inject it with `<%=...%>`.

```
<%
  if(statusList.indexOf(var.Status) < 1)
  {
    action = "action='Form' componentLinkName='Request_For_Automation' parameters='Update=" + var.ID + "' target='popup'";
  }
  else
  {
    action = "";
  }
  %><pc padding='0px' width='18px' <%=action%> >
      ...
    </pc><%
%>
```

### 5. Safe Output with `encodeURL()`

Any text that originates from user data must be sanitized before being placed inside a ZML attribute value or text node — otherwise stray quotes or `<` characters will break the ZML parser.

```
<text value='<%=encodeURL(var.Title)%>' ... />
```

Apply `encodeURL()` on every record field used inside `'...'` attribute values.

### 6. Encoding Parameters in URLs and `parameters=`

When passing values via `parameters='...'`, escape `&` as `&amp;` because the snippet is XML-parsed:

```
<button text='Create WorkItem'
        action='Form' componentLinkName='Work_Item'
        parameters='Title=<%=tit%>&amp;Type_of_WorkItem=<%=typ%>&amp;User_Voice=<%=var1.ID%>'
        target='popup'/>
```

### 7. Accessing Page Parameters and Globals

```
<%
  regionData  = Sales[Region == input.Region];
  regionTotal = regionData.sum(Amount);
  userEmail   = zoho.loginuserid;
%>
```

---

## End-to-End Example

A two-branch snippet that shows a personalized status tracker for developers and a recent-voices list for product managers. Demonstrates conditional branches, nested loops, indexed iteration, dynamic attribute strings, URL building.

```xml
<dspZml id="my_updates_snippet">
  <![CDATA[
    <%{
      dev = Developer[Email == zoho.loginuserid];
      if(!dev.Team.Team_Name.contains("Product Management"))
      {
        %><panel><pr width='fill'><pc width='100%' bgColor='#FFFFFF' padding='20px'>
          <pr bgColor='#3590e1'>
            <pc hAlign='left' vAlign='middle' width='28%' paddingLeft='20px' padding='10px'>
              <text value='My Updates' color='#3d3d3d' size='5' bold='true'/>
            </pc>
            <pc hAlign='left' vAlign='middle' width='36%'>
              <button text='+ Add an Update' size='1' color='#ffffff' bgColor='#34495e'
                      btnType='rounded' action='Form' componentLinkName='Updates'
                      target='popup' margin='10px'/>
            </pc>
            <pc hAlign='left' vAlign='middle' width='36%'>
              <button text='+ Raise a Bug' size='1' color='#ffffff' bgColor='#34495e'
                      btnType='rounded' action='Form' componentLinkName='Work_Item'
                      params='Type_of_WorkItem=Bug' target='popup' margin='10px'/>
            </pc>
          </pr>
        <%
          statusList = {"In Development","Automation Requested","Automation Approved","In Testing","QA Passed","Completed"};
          for each var in Updates[Users.Email.contains(zoho.loginuserid) && Status != "Completed"]
                          sort by Build_Start_Date asc
          {
            url = "#Report:My_Updates?Title=" + var.Title;
            %><pr width='fill' padding='10px'>
                <pc hAlign='left' vAlign='middle' padding='10px'>
                  <text value='<%=var.Title%>'
                        action='Link' url='<%=url%>' target='new-window'
                        size='18px' color='theme'/>
                </pc>
                <pc>
                  <pr>
                    <%
                      for each a in statusList
                      {
                        %><pc paddingTop='17px' paddingRight='7px' width='14%' hAlign='center'>
                            <pr width='auto' height='auto'>
                              <pc>
                                <text color='#000000' size='14px' value='<%=a%>'> </text>
                              </pc>
                            </pr>
                          </pc><%
                      }
                    %>
                  </pr>
                  <pr>
                    <pc paddingTop='10px' bgColor='#FFFFFF' width='100%' hAlign='center'>
                      <pr width='fill'>
                        <%
                          for each index i in statusList
                          {
                            if(statusList.indexOf(var.Status) >= i)
                            {
                              color = "theme";
                            }
                            else
                            {
                              color = "#E5E5E5";
                            }
                            if(statusList.indexOf(var.Status) < 1)
                            {
                              action = "action='Form' componentLinkName='Request_For_Automation' parameters='Update=" + var.ID + "' target='popup'";
                            }
                            else
                            {
                              action = "";
                            }
                            %><pc padding='0px' width='18px' hAlign='left' vAlign='middle' <%=action%> >
                                <pr width='fill' height='18px'>
                                  <pc width='14px' bgColor='<%=color%>' cornerRadius='20px'> </pc>
                                </pr>
                              </pc><%
                            if(i != 5)
                            {
                              %><pc padding='0px' hAlign='left' vAlign='middle'>
                                  <pr width='fill' height='2px'>
                                    <pc bgColor='<%=color%>' width='100%'> </pc>
                                  </pr>
                                </pc><%
                            }
                          }
                        %>
                      </pr>
                    </pc>
                  </pr>
                </pc>
              </pr><%
          }
        %></pc></pr></panel><%
      }
      else
      {
        %><panel><pr width='fill'><pc width='100%' bgColor='#FFFFFF' padding='20px'>
          <pr bgColor='#3590e1'>
            <pc hAlign='left' width='28%' paddingLeft='20px' padding='10px'>
              <text value='Recent Voices' color='#3d3d3d' size='5' bold='true'/>
            </pc>
            <pc hAlign='left' width='72%'>
              <button text='+ Raise a Voice' size='1' color='#ffffff' bgColor='#34495e'
                      btnType='rounded' action='Form' componentLinkName='User_Voice'
                      target='popup' margin='10px'/>
            </pc>
          </pr>
        <%
          for each var1 in User_Voice[Added_Time >= zoho.currenttime.subDay(10) && Status == "To be reviewed"]
                           sort by Added_Time desc
          {
            url = "#Report:All_User_Voices?ID=" + var1.ID;
            tit = var1.Title;
            typ = var1.Type;
            %><pr width='fill' padding='10px'>
                <pc hAlign='left' vAlign='middle' min-width='50%' padding='10px'>
                  <text value='<%=var1.Title%>'
                        action='Link' url='<%=url%>' target='new-window'
                        size='3' bold='false'/>
                </pc>
                <pc max-width='50%'>
                  <button text='Create WorkItem' size='1' color='#ffffff' bgColor='#6a89cc'
                          btnType='rounded' action='Form' componentLinkName='Work_Item'
                          parameters='Title=<%=tit%>&amp;Type_of_WorkItem=<%=typ%>&amp;User_Voice=<%=var1.ID%>'
                          target='popup' margin='2px'/>
                </pc>
              </pr><%
          }
        %></pc></pr></panel><%
      }
    }%>
  ]]>
</dspZml>
```

---

## Additional Example — Static Task List / Table Layout

The following example is adapted from the provided sample snippet. It demonstrates a static table-like task list using nested `<pr>` and `<pc>` layout blocks, status pills, icon images, avatar images, and grouped content inside a `<panel>`.

```xml
<dspZml id="task_list_snippet">
  <![CDATA[
    <%{ %>
    <panel elementName='Panel'>
      <pr width='fill' height='auto'>
        <pc bgColor='#F9F9FC' width='100%' hAlign='left' vAlign='middle'>
          <pr width='fill' height='auto'>
            <pc padding='12px' bgColor='transparent' width='10%' hAlign='left' vAlign='middle'>
              <text margin='0px' padding='0px' color='#5F6199' size='13px' bold='true' type='Text' value='Key'></text>
            </pc>
            <pc padding='12px' bgColor='transparent' width='24%' hAlign='left' vAlign='middle'>
              <text margin='0px' padding='0px' color='#5F6199' size='13px' bold='true' type='Text' value='Name'></text>
            </pc>
            <pc padding='12px' bgColor='transparent' width='14%' hAlign='left' vAlign='middle'>
              <text margin='0px' padding='0px' color='#5F6199' size='13px' bold='true' type='Text' value='Status'></text>
            </pc>
            <pc padding='12px' bgColor='transparent' width='12%' hAlign='center' vAlign='middle'>
              <text margin='0px' padding='0px' color='#5F6199' size='13px' bold='true' type='Text' value='Assignee'></text>
            </pc>
            <pc padding='12px' bgColor='transparent' width='20%' hAlign='left' vAlign='middle'>
              <text margin='0px' padding='0px' color='#5F6199' size='13px' bold='true' type='Text' value='Due date'></text>
            </pc>
            <pc padding='12px' bgColor='transparent' width='16%' hAlign='center' vAlign='middle'>
              <text margin='0px' padding='0px' color='#5F6199' size='13px' bold='true' type='Text' value='Priority'></text>
            </pc>
          </pr>
        </pc>
      </pr>

      <pr width='fill' height='auto'>
        <pc padding='0' paddingBottom='1px' bgColor='#EAEBF9' width='100%' cornerRadius='0px'>
          <pr width='fill' height='auto'>
            <pc bgColor='#FFFFFF' width='100%' cornerRadius='0px'>
              <pr width='fill' height='auto'>
                <pc padding='16px' bgColor='transparent' width='4%' hAlign='center' vAlign='middle'>
                  <image margin='0px' color='#D1D5DB' type='icon' value='zc-li-outline ui-1-check-circle-08' size='24px' />
                </pc>
                <pc padding='16px' bgColor='transparent' width='10%' hAlign='left' vAlign='middle'>
                  <text margin='0px' padding='0px' color='#333333' size='14px' type='Text' value='DSH-27'></text>
                </pc>
                <pc padding='16px' bgColor='transparent' width='24%' hAlign='left' vAlign='middle'>
                  <text margin='0px' padding='0px' color='#1a1a1a' size='14px' type='Text' value='Usability Testing'></text>
                </pc>
                <pc padding='16px' bgColor='transparent' width='14%' hAlign='left' vAlign='middle'>
                  <text margin='0px' paddingTop='4px' paddingLeft='10px' paddingRight='10px' paddingBottom='4px' color='#9F2D00' size='12px' type='Text' bgColor='#FFEDD4' cornerRadius='6px' value='In progress'></text>
                </pc>
                <pc padding='16px' bgColor='transparent' width='12%' hAlign='center' vAlign='middle'>
                  <pr width='auto' height='auto'>
                    <pc bgColor='transparent'>
                      <image margin='0px' width='36px' height='36px' type='weburl' value='https://placehold.net/avatar.svg' cornerRadius='36px' />
                    </pc>
                    <pc bgColor='transparent'>
                      <image margin='0px' marginLeft='0px' width='36px' height='36px' type='weburl' value='https://placehold.net/avatar-2.svg' cornerRadius='36px' />
                    </pc>
                  </pr>
                </pc>
                <pc padding='16px' bgColor='transparent' width='20%' hAlign='left' vAlign='middle'>
                  <text margin='0px' padding='0px' color='#1a1a1a' size='14px' type='Text' value='20 Feb, 2025'></text>
                </pc>
                <pc padding='16px' bgColor='transparent' width='16%' hAlign='center' vAlign='middle'>
                  <pr width='auto' height='auto'>
                    <pc bgColor='transparent'>
                      <image margin='0px' color='#EA4335' type='icon' value='zc-li-outline ui-2-time' size='22px' />
                    </pc>
                    <pc paddingLeft='4px' bgColor='transparent'>
                      <text margin='0px' padding='0px' color='#EA4335' size='13px' bold='true' type='Text' value='Urgent'></text>
                    </pc>
                  </pr>
                </pc>
              </pr>
            </pc>
          </pr>
        </pc>
      </pr>
    </panel>
    <% }%>
  ]]>
</dspZml>
```

### What this example adds

This sample adds coverage for tags/attributes not emphasized in the earlier examples:

- `elementName` on `<panel>`
- `height='auto'` and `width='fill'` on `<pr>`
- `cornerRadius` on both container and text-pill elements
- side-specific spacing attributes:
  - `paddingTop`
  - `paddingRight`
  - `paddingBottom`
  - `paddingLeft`
  - `marginLeft`
- `<image type='icon'>` and `<image type='weburl'>`
- explicit `width` and `height` on image avatars
- nested `<pr>`/`<pc>` combinations for grouped avatars and priority indicator blocks
- table-like header and repeated row composition using only ZML layout primitives

## Splitting Into a Separate `.dszml` File

The whole CDATA content of a `<dspZml>` is written to a separate `<ElementName>.dszml` file under `pages/<PageName>/content/`. The parent page has **no CDATA**: its `<dspZml>` holds only a `<file name:...>` tag. This mirrors the `.dshtml` workflow for HTML snippets and keeps the parent page focused on layout.

### Layout on disk

```
pages/
  <PageName>/
    <PageName>.zml         -- contains <dspZml ...><file name:X.dszml/></dspZml>
    content/
        <ElementName>.dszml     -- htmlpage header + content + <%{ ... }%> body
```

### Parent page shape

```xml
<dspZml id='Allocation_Detail_Snippet' elementName='Allocation_Detail_Snippet'>
  <file name:Allocation_Detail_Snippet.dszml/>
</dspZml>
```

### `.dszml` file content

The file holds everything that used to sit inside the CDATA: the `htmlpage Name()` / `content` header and the snippet body wrapped in `<%{ ... }%>` (or `<%{%> ... <%}%>`). **Raw ZML markup with `<% ... %>` blocks for Deluge code. Do not** entity-escape; the commit pipeline does that and wraps the file back in CDATA.

```
htmlpage Allocation_Detail_Snippet()
content
<%{
  recList = Gift_Allocations[ID == input.Allocation_ID];
  if(recList.count() == 0)
  {
    %><panel elementName='Not_Found_Panel'> ... </panel><%
  }
  else
  {
    %><panel elementName='Allocation_Summary_Panel'> ... </panel><%
  }
}%>
```

> The split is performed automatically when a page is imported from Creator. When authoring a new page, write the `.dszml` file in this form — the commit pipeline (`combinePageContent`) wraps it back in `<![CDATA[ ... ]]>` inside the `<dspZml>` before upload.

---

## Authoring Checklist

- [ ] The whole body is wrapped in a single `<%{ ... }%>` block.
- [ ] Every `%>` that opens ZML is matched by a `<%` that returns to Deluge **before** the next `{` or `}`.
- [ ] All Deluge `{ ... }` blocks (if / else / for each) are balanced.
- [ ] Every user-supplied value inside a `'...'` attribute uses `encodeURL()`.
- [ ] `&` inside `parameters='...'` is written as `&amp;`.
- [ ] Variables used by `<%=...%>` are assigned in the surrounding Deluge scope.
- [ ] Inner ZML components (forms, reports referenced by `componentLinkName`) exist in the app.

---

## DS Output

During DS export, the entire CDATA content is preserved intact. Inner component references (`componentLinkName='Updates'`, `componentLinkName='Work_Item'`, report names in `url='#Report:...'`, etc.) are resolved to portable link names.

### Example — ZML Snippet in DS Content

```
page Dynamic_Dashboard
{
    displayname = "Dynamic Dashboard"
    Content="<zml><panel elementName=\"panel_1\" type=\"default\"><pr><pc width=\"100%\"><dspZml id=\"snippet_1\"><![CDATA[<%{total = Sales.sum(Amount);%><panel elementName=\"inner\" type=\"default\"><pr><pc width=\"100%\"><text type=\"Static\" value=\"Total: <%= total %>\" /><\/pc><\/pr><\/panel><%}%>]]><\/dspZml><\/pc><\/pr><\/panel><\/zml>"
}
```

### Example — ZML Snippet with Parameter-Based Filtering

```
page Region_Summary(string Region)
{
    displayname = "Region Summary"
    Content="<zml><panel elementName=\"panel_1\" type=\"default\"><pr><pc width=\"100%\"><dspZml id=\"region_snippet\"><![CDATA[<%{regionName = input.Region; revenue = Sales[Region == input.Region].sum(Amount);%><panel elementName=\"region_panel\" type=\"default\"><pr><pc width=\"50%\"><text type=\"Static\" value=\"Region: <%= regionName %>\" /><\/pc><pc width=\"50%\"><text type=\"Static\" value=\"Revenue: $<%= revenue %>\" /><\/pc><\/pr><\/panel><%}%>]]><\/dspZml><\/pc><\/pr><\/panel><\/zml>"
}
```

---

## ZML Snippet vs HTML Snippet

| Aspect           | ZML Snippet (`<dspZml>`)                          | HTML Snippet (`<dsp>`)                     |
|------------------|---------------------------------------------------|--------------------------------------------|
| Markup language  | ZML (panels, rows, columns, ZML components)       | Raw HTML/CSS                    |
| Deluge access    | `<%{ ... }%>` body with `<% %>` / `<%= %>` tags   | `<% ... %>` blocks and `<%= %>`            |
| Layout system    | Uses ZML grid system (`<pr>`/`<pc>`)              | Uses custom HTML/CSS                       |
| Best for         | Data-driven ZML layouts that reuse ZML components | Custom UI with full HTML control           |
| Sanitization     | `encodeURL(...)` on dynamic text       | Standard HTML escaping                     |
| Reference        | This file                                         | [HTML Snippet](./htmlSnippet.md)           |

---

## Related DS Structure Files

- [HTML Snippet with Deluge](./htmlSnippet.md) — Raw HTML alternative to ZML Snippets
- [Panel](./panel.md) — Container that holds ZML Snippet elements
- [Page Parameters](./pageParameters.md) — Parameters accessible inside snippets via `input.<Name>`; see [Parameter Usage in ZML Elements](./pageParameters.md#parameter-usage-in-zml-elements)
- [Page Onload Scripts](./pageOnloadScripts.md) — Pre-computed values available to snippets
- [DS Output Structure](./dsOutputStructure.md) — Complete DS syntax reference
- [index.md — Feature Catalog](./index.md#supported-page-features) — All supported features

---

## References — Official Zoho ZML Documentation

Tags, attributes, defaults, and constraints documented above are sourced from the Zoho Creator Developer Guide:

- [Getting Started with ZML](https://help.zoho.com/portal/en/kb/creator/developer-guide/zml-guide/articles/getting-started-with-zml)
- [`<panel>` tag attributes](https://help.zoho.com/portal/en/kb/creator/developer-guide/zml-guide/articles/panel-tag-attributes)
- [`<pr>` tag](https://help.zoho.com/portal/en/kb/creator/developer-guide/zml-guide/articles/pr-tag)
- [`<pc>` tag](https://help.zoho.com/portal/en/kb/creator/developer-guide/zml-guide/articles/pc-tag)
- [`<text>` tag](https://help.zoho.com/portal/en/kb/creator/developer-guide/zml-guide/articles/text-tag)
- [`<prefix>` tag](https://help.zoho.com/portal/en/kb/creator/developer-guide/zml-guide/articles/prefix-tag)
- [`<suffix>` tag](https://help.zoho.com/portal/en/kb/creator/developer-guide/zml-guide/articles/suffix-tag)
- [`<image>` tag](https://help.zoho.com/portal/en/kb/creator/developer-guide/zml-guide/articles/image-tag)
- [`<button>` tag](https://help.zoho.com/portal/en/kb/creator/developer-guide/zml-guide/articles/button-tag)
