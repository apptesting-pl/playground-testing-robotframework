*** Settings ***
Documentation     Windows page tests: new tab, popup, iframe, nested iframe,
...               scrollable container.
Resource          ../resources/common.resource
Test Setup        Open Playground Browser    ${WINDOWS_URL}
Test Teardown     Take Screenshot On Failure
Test Tags         windows

*** Test Cases ***
# --- New Tab ---
New Tab Link Has Target Blank
    Get Attribute    css=#new-tab-link    target    ==    _blank

New Tab Link Points To Google
    Get Attribute    css=#new-tab-link    href    contains    google.com

# --- Popup Window ---
Popup Button Is Present
    Get Element States    css=#new-window-btn    contains    visible

# --- Iframe ---
Iframe Title Is Correct
    ${title}=    Get Text    css=#test-iframe >>> css=#iframe-title
    Should Be Equal    ${title}    Iframe Content

Iframe Paragraph Shows Default Text
    Get Text    css=#test-iframe >>> css=#iframe-text    ==    This content is inside an iframe.

Click Button Inside Iframe
    Click    css=#test-iframe >>> css=#iframe-btn
    Get Text    css=#test-iframe >>> css=#iframe-text    ==    Button clicked!

Type Into Iframe Input
    Fill Text    css=#test-iframe >>> css=#iframe-input    Hello from Robot
    Get Property    css=#test-iframe >>> css=#iframe-input    value    ==    Hello from Robot

Iframe Has Correct Title Attribute
    Get Attribute    css=#test-iframe    title    ==    Test Iframe

# --- Nested Iframe ---
Nested Iframe Outer Title Is Visible
    Get Text    css=#nested-iframe >>> css=#outer-title    ==    Outer Iframe

Nested Iframe Inner Button Click
    Click    css=#nested-iframe >>> css=#inner-iframe >>> css=#iframe-btn
    Get Text    css=#nested-iframe >>> css=#inner-iframe >>> css=#iframe-text    ==    Button clicked!

Nested Iframe Structure Exists
    Get Element States    css=#nested-iframe    contains    visible
    Get Element States    css=#nested-iframe >>> css=#inner-iframe    contains    visible

# --- Scrollable Container ---
Scrollable Container Is Visible
    Get Element States    css=#scrollable-container    contains    visible

Scroll To Bottom Element
    Scroll To Element    css=#bottom-element
    Get Text    css=#bottom-element    ==    Bottom element reached!

Scrollable Container Has Overflow Content
    ${result}=    Evaluate JavaScript    css=#scrollable-container
    ...    (elem) => elem.scrollHeight > elem.clientHeight
    Should Be True    ${result}

Scrollable Container Contains Multiple Lines
    Get Element Count    css=#scrollable-container p    >=    10

Scrollable Container First Line Is Visible
    Get Text    css=#scrollable-container p >> nth=0    contains    Line 1
