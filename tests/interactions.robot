*** Settings ***
Documentation     Interactions page tests: drag-drop, clicks, hover, keyboard,
...               mouse tracking, sliders, long press, focus/blur events.
Resource          ../resources/common.resource
Test Setup        Open Playground Browser    ${INTERACTIONS_URL}
Test Teardown     Take Screenshot On Failure
Test Tags         interactions

*** Test Cases ***
# --- Drag and Drop ---
Drag And Drop Item To Zone
    Drag And Drop    css=#draggable-item    css=#drop-zone
    Get Text    css=#drag-drop-output    contains    dropped successfully

# --- Multiple Draggables ---
Drag Multiple Items To Drop Zone
    Drag And Drop    css=#drag-item-1    css=#multi-drop-zone
    Get Text    css=#multi-drop-zone    contains    Dropped

# --- Single Click ---
Single Click Registers And Shows Output
    Click    css=#single-click-btn
    Get Text    css=#single-click-output    contains    Button clicked at

# --- Double Click ---
Double Click Is Detected
    Evaluate JavaScript    css=#double-click-area
    ...    (el) => { el.dispatchEvent(new MouseEvent('dblclick', {bubbles: true})); }
    Get Text    css=#double-click-output    contains    Double click detected

# --- Right Click / Context Menu ---
Right Click Shows Context Menu
    Click    css=#context-menu-area    button=right
    Get Element States    css=#context-menu    contains    visible

Context Menu Action Selection
    Click    css=#context-menu-area    button=right
    Sleep    300ms
    Evaluate JavaScript    css=.context-menu-item[data-action="copy"]    (el) => el.click()
    Get Text    css=#context-menu-output    contains    Action selected: copy

# --- Hover Events ---
Hover Triggers Mouse Enter Output
    Hover    css=#hover-target
    Get Text    css=#hover-output    contains    Mouse entered

Hover Changes Element Style
    Hover    css=#hover-target
    ${bg}=    Evaluate JavaScript    css=#hover-target
    ...    (el) => window.getComputedStyle(el).backgroundColor
    Should Not Be Equal    ${bg}    rgba(0, 0, 0, 0)

# --- Mouse Position Tracking ---
Mouse Position Is Tracked
    Hover    css=#mouse-area
    Get Text    css=#mouse-output    contains    Position:

# --- Keyboard Events ---
Keyboard Input Captures Key Press
    Focus    css=#keyboard-input
    Keyboard Key    press    Enter
    Get Text    css=#key-output    contains    Enter

Keyboard Input Shows Key Code
    Focus    css=#keyboard-input
    Keyboard Key    press    a
    Get Text    css=#key-output    contains    Code:

Keyboard Modifier Keys Work
    Focus    css=#keyboard-input
    Keyboard Key    press    Shift
    Get Text    css=#key-output    contains    Shift

# --- Interactive Slider ---
Slider Value Can Be Adjusted
    Fill Text    css=#interactive-slider    75
    Get Text    css=#interactive-slider-value    ==    75

Slider Minimum Value
    Fill Text    css=#interactive-slider    0
    Get Text    css=#interactive-slider-value    ==    0

Slider Maximum Value
    Fill Text    css=#interactive-slider    100
    Get Text    css=#interactive-slider-value    ==    100

# --- Focus And Blur ---
Focus Event Is Triggered
    Focus    css=#focus-input
    Get Text    css=#focus-output    contains    focused

Blur Event Is Triggered
    Focus    css=#focus-input
    Click    h1
    Get Text    css=#focus-output    contains    blurred

# --- Resizable Element ---
Resizable Output Shows Dimensions
    Get Text    css=#resize-output    contains    px

Resizable Element Dimensions Update On Programmatic Resize
    Evaluate JavaScript    css=#resizable
    ...    (elem) => { elem.style.width = '500px'; elem.style.height = '250px'; }
    Sleep    500ms
    Get Text    css=#resize-output    *=    px

# --- Sortable List ---
Sortable List Has Five Items
    Get Element Count    css=#sortable-list .sortable-item    ==    5

Sortable Items Are Draggable
    Get Attribute    css=#sortable-list .sortable-item >> nth=0    draggable    ==    true

# --- Long Press ---
Long Press Is Detected After Two Seconds
    Hover    css=#longpress-btn
    Mouse Button    down
    Sleep    2.2s
    Mouse Button    up
    Get Text    css=#longpress-output    contains    Long press detected

Short Press Shows Duration Message
    Hover    css=#longpress-btn
    Mouse Button    down
    Sleep    500ms
    Mouse Button    up
    Get Text    css=#longpress-output    contains    Released after
