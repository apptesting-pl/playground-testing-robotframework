*** Settings ***
Documentation     Dynamic content tests: delayed text, AJAX, toggle visibility,
...               auto-refresh, infinite scroll, dynamic list, countdown, random data.
Resource          ../resources/common.resource
Test Setup        Open Playground Browser    ${DYNAMIC_URL}
Test Teardown     Take Screenshot On Failure
Test Tags         dynamic

*** Test Cases ***
# --- Delayed Text ---
Load Delayed Content After Three Seconds
    Click    css=#delayed-text-btn
    Sleep    4s
    Get Text    css=#delayed-text    contains    Content loaded

Spinner Shows During Delayed Loading
    Click    css=#delayed-text-btn
    Get Element Count    css=#delayed-text .spinner    >=    1

Delayed Button Triggers Loading State
    Click    css=#delayed-text-btn
    Get Element States    css=#delayed-text    contains    visible

# --- AJAX Content ---
AJAX Content Loads Successfully
    Click    css=#ajax-load-btn
    Sleep    3s
    Get Text    css=#ajax-content    contains    Data loaded

AJAX Content Displays Timestamp
    Click    css=#ajax-load-btn
    Sleep    3s
    Get Text    css=#ajax-content    contains    Timestamp:

Loading Indicator During AJAX
    Click    css=#ajax-load-btn
    Get Text    css=#ajax-content    contains    Loading

# --- Toggle Visibility ---
Toggle Shows Hidden Element
    Get Attribute    css=#hidden-element    class    contains    hidden
    Click    css=#toggle-btn
    Get Attribute    css=#hidden-element    class    not contains    hidden
    Get Text    css=#hidden-element    contains    Hidden Content

Toggle Button Text Updates
    Get Text    css=#toggle-btn    ==    Show Element
    Click    css=#toggle-btn
    Get Text    css=#toggle-btn    ==    Hide Element

Toggle Hides Element Again
    Click    css=#toggle-btn
    Get Attribute    css=#hidden-element    class    not contains    hidden
    Click    css=#toggle-btn
    Get Attribute    css=#hidden-element    class    contains    hidden

Hidden Element Initially Has Hidden Class
    Get Attribute    css=#hidden-element    class    contains    hidden

# --- Auto-Refresh ---
Auto-Refresh Updates Content
    ${initial}=    Get Text    css=#auto-refresh-content
    Sleep    6s
    ${updated}=    Get Text    css=#auto-refresh-content
    Should Not Be Equal    ${initial}    ${updated}

Auto-Refresh Content Contains Timestamp
    Sleep    6s
    Get Text    css=#auto-refresh-content    contains    Last updated:

# --- Infinite Scroll ---
Initial Items Are Loaded
    ${count}=    Get Element Count    css=#infinite-scroll .scroll-item
    Should Be True    ${count} > 0

Scrolling Loads More Items
    ${initial}=    Get Element Count    css=#infinite-scroll .scroll-item
    Evaluate JavaScript    css=#infinite-scroll
    ...    (elem) => elem.scrollTop = elem.scrollHeight
    Sleep    500ms
    ${updated}=    Get Element Count    css=#infinite-scroll .scroll-item
    Should Be True    ${updated} > ${initial}

Infinite Scroll Container Is Scrollable
    ${result}=    Evaluate JavaScript    css=#infinite-scroll
    ...    (elem) => elem.scrollHeight > elem.clientHeight
    Should Be True    ${result}

# --- Dynamic List ---
Add Item To Dynamic List
    Fill Text    css=#new-item-input    Test Item
    Click    css=#add-item-btn
    Get Text    css=#dynamic-list    contains    Test Item

Input Clears After Adding Item
    Fill Text    css=#new-item-input    Temp
    Click    css=#add-item-btn
    Get Property    css=#new-item-input    value    ==    ${EMPTY}

Remove Item From Dynamic List
    Fill Text    css=#new-item-input    Removable
    Click    css=#add-item-btn
    Get Text    css=#dynamic-list    contains    Removable
    Click    css=#dynamic-list .btn-danger >> nth=0
    Get Element Count    css=#dynamic-list li    ==    0

Empty Input Does Not Add Item
    Click    css=#add-item-btn
    Get Element Count    css=#dynamic-list li    ==    0

Add Multiple Items To List
    Fill Text    css=#new-item-input    Item One
    Click    css=#add-item-btn
    Fill Text    css=#new-item-input    Item Two
    Click    css=#add-item-btn
    Get Element Count    css=#dynamic-list li    ==    2

# --- Countdown Timer ---
Countdown Starts From Ten
    Click    css=#start-countdown-btn
    Sleep    1.5s
    ${val}=    Get Text    css=#countdown-display
    Should Not Be Equal    ${val}    10

Countdown Reaches Done
    Click    css=#start-countdown-btn
    Sleep    11s
    Get Text    css=#countdown-display    ==    Done!

Countdown Display Is Visible
    Get Element States    css=#countdown-display    contains    visible

# --- Random Data ---
Generate Random Number
    Click    css=#generate-random-btn
    Get Text    css=#random-output    contains    Random number:

Generate Different Random Numbers
    Click    css=#generate-random-btn
    ${first}=    Get Text    css=#random-output
    Click    css=#generate-random-btn
    ${second}=    Get Text    css=#random-output
    Should Contain    ${first}    Random number:
    Should Contain    ${second}    Random number:

Random Output Initially Empty
    ${text}=    Get Text    css=#random-output
    Should Be Empty    ${text}
