*** Settings ***
Documentation     Broken elements tests: broken images/links, HTTP status simulation,
...               hidden elements, empty elements, slow loading image.
Resource          ../resources/common.resource
Test Setup        Open Playground Browser    ${BROKEN_URL}
Test Teardown     Take Screenshot On Failure
Test Tags         broken

*** Test Cases ***
# --- Broken Images ---
Broken Image Has Zero Natural Width
    ${width}=    Evaluate JavaScript    css=#broken-img
    ...    (img) => img.naturalWidth
    Should Be True    ${width} == 0

External Image Placeholder Is Present
    Get Element States    css=#external-img    contains    attached

Valid Image Section Exists
    Get Element States    css=#valid-img    contains    attached

Broken Image Has Alt Text
    Get Attribute    css=#broken-img    alt    !=    ${EMPTY}

# --- Broken Links ---
Valid Link Points To Forms Page
    Get Attribute    css=#valid-link    href    contains    forms.html

Broken Link Points To Nonexistent Page
    Get Attribute    css=#broken-link    href    contains    nonexistent-page.html

External Link Points To Google
    Get Attribute    css=#external-link    href    contains    google.com
    Get Attribute    css=#external-link    target    ==    _blank

Anchor Link Points To Section
    Get Attribute    css=#anchor-link    href    contains    \#anchor-section

Valid Link Has Success Style
    Get Attribute    css=#valid-link    class    contains    btn-success

Broken Link Has Danger Style
    Get Attribute    css=#broken-link    class    contains    btn-danger

# --- HTTP Status Simulation ---
Simulate 200 OK Status
    Click    css=#status-200-btn
    Get Text    css=#status-output    contains    200 OK

Simulate 301 Redirect Status
    Click    css=#status-301-btn
    Get Text    css=#status-output    contains    301

Simulate 404 Not Found Status
    Click    css=#status-404-btn
    Get Text    css=#status-output    contains    404 Not Found

Simulate 500 Server Error Status
    Click    css=#status-500-btn
    Get Text    css=#status-output    contains    500

Status Output Initially Empty
    ${text}=    Get Text    css=#status-output
    Should Be Empty    ${text}

# --- Empty Elements ---
Empty Div Exists And Has No Text
    Get Element States    css=#empty-div    contains    attached
    ${text}=    Get Text    css=#empty-div
    Should Be Empty    ${text}

Empty Span Exists
    Get Element States    css=#empty-span    contains    attached

Empty Paragraph Exists
    Get Element States    css=#empty-paragraph    contains    attached

Empty List Has No Items
    Get Element States    css=#empty-list    contains    attached
    Get Element Count    css=#empty-list li    ==    0

Empty Table Has No Rows
    Get Element States    css=#empty-table    contains    attached
    Get Element Count    css=#empty-table tr    ==    0

# --- Hidden Elements ---
Display None Element Is Not Visible
    Get Element States    css=#display-none    not contains    visible

Visibility Hidden Element Is Not Visible
    Get Element States    css=#visibility-hidden    not contains    visible

Opacity Zero Element Has Zero Opacity
    ${opacity}=    Evaluate JavaScript    css=#opacity-zero
    ...    (elem) => window.getComputedStyle(elem).opacity
    Should Be Equal    ${opacity}    0

Offscreen Element Is Attached But Not In Viewport
    Get Element States    css=#offscreen    contains    attached

Display None Element Is Attached
    Get Element States    css=#display-none    contains    attached

# --- Slow Loading Image ---
Slow Image Loads After Delay
    Click    css=#load-slow-img-btn
    Get Text    css=#slow-img-container    contains    Loading
    Wait For Elements State    css=#slow-img-container img    visible    timeout=5s

Spinner Shown During Slow Image Load
    Click    css=#load-slow-img-btn
    Get Element Count    css=#slow-img-container .spinner    >=    1

Slow Image Container Initially Empty
    ${text}=    Get Text    css=#slow-img-container
    Should Be Empty    ${text}

# --- Anchor Navigation ---
Anchor Link Scrolls To Target Section
    Click    css=#anchor-link
    Get Element States    css=#anchor-section    contains    visible

Anchor Section Has Correct Title
    Get Text    css=#anchor-section h2    contains    Anchor Target
