# Craft checklist

**Card content (check first):**
- Write the one question the card answers and the action it leads to.
- List 4–6 candidate metrics. Keep the 2–3 that answer the question. Prefer rates and medians to raw totals.
- Give each number a comparison: previous period, team median, or target. A number with no comparison is decoration.
- Every chart mark needs a named measure, a shared scale, and a label. No per-row tracks or sliders without an axis, no single-line sparklines with no values, and no mark that repeats the number beside it.
- If one value per row is enough, show the number, plus an inline bar in its own column if it helps to compare rows.
- If no mark meets these rules, use plain numbers.

**Look first:** find every problem in a shot before you fix one. For each element, name the line it shares with its neighbours and the rule that sets its shape and size. An element with no shared line or no rule is a defect.

**Layout:** each region uses one rule: items share a left edge, or items are centred. Do not mix the two in one region. Icons in a column share one x position. Bars that sit side by side across panes share one centre line. Indent uses fixed steps. Panels have padding, and the same padding on like panels. Gaps come from the token scale: equal gaps between like items, and a smaller gap inside a group than between groups. Measure with `preview_evaluate`: for the row starts, icons, and controls in each region, read `getBoundingClientRect()` and list the distinct left edges, centre lines, and gaps. Values that differ by 1–3 px are defects. Each other distinct value needs a reason.

**Type:** few sizes, clear steps (page title > section title > body > meta). Weight and colour carry hierarchy, not size alone. Sentence case. Numbers right-aligned and tabular where they are compared. Check that the font loads. For a web font, run `await document.fonts.load("<weight> 1em <font>")` with `preview_evaluate` for each weight in use; each result must include a face whose `weight` is that weight or a range that contains it. Report a missing weight. For a system font, look at the shots from each target OS, and report an OS you cannot check as unverified. Do not dim text you must read with low opacity.

**Shape:** one radius scale (larger for panels, smaller for controls). Buttons and fields are all round or all rectangular, with one height per control size; mix shapes only for a special case that you can name. List the distinct computed `border-radius` and height values of the controls in scope to check. Light borders, few shadows, few nested boxes, no dividers that do not separate anything.

**Icons and chrome:** one icon set and stroke weight. Remove decorative icons. Show secondary controls (help, actions) on hover and focus, and always on touch. Tooltips must not cover the value they explain. Every control has a visible focus state. Primary actions look like buttons, not links.

**Colour:** colour carries meaning, not decoration. Do not remove colour that has a meaning. Keep numbers neutral and show direction with a small coloured mark. Neutral states are gray. One ramp per measure with distinct steps. In dark mode, check muted text contrast, chart lines and fills, and that each ramp step stays distinct. Review dark mode on its own.

**Charts:** small, readable ticks, a quiet grid, the first and last labels kept at every width, the same bar width across related charts, labels in full before you truncate.

**Tables:** comfortable row height, headers aligned with their values, inline bars in the column they measure, empty columns hidden, plain values ("Unknown", names, not codes).

**States:** no fake data in empty states. Use an icon, one sentence, and an optional action. Errors are visibly errors, and their copy does not repeat the button. Cards fit their content.

**Small screens:** complex charts become lists, tabs become a select, wide tables scroll with an edge fade or drop low-value columns, filters wrap without orphans, grids stay even.

**Code:** inline code has a soft fill, no border, and the size of the text around it. Syntax colours that sit next to each other stay distinct in light and dark.

**Truncation:** keep the part that tells items apart. Truncate branch names and paths in the middle; keep IDs and suffixes.

**Copy:** first ask if the string must be there. Read each string next to its label, value, and button. Delete a caption that repeats its label or value, a hint about a problem the user would not think of, and text that defends a fix or a design decision. Keep a consequence the user must know before an action, a scope or compatibility fact the user cannot see, the meaning of an empty state with its next step, and the unit on a bare value. Delete whole clauses, not words. If no text is left, delete the element. Copy that only one state needs goes in that state. The copy that stays is short and plain, with the same noun for the same thing on every screen. Necessary detail goes in a drawer or tooltip, not on the card face.
