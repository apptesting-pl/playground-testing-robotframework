*** Settings ***
Documentation     Widgets page tests: accordion, tabs, modal, tooltip,
...               progress bar, autocomplete, spinner.
Resource          ../resources/common.resource
Test Setup        Open Playground Browser    ${WIDGETS_URL}
Test Teardown     Take Screenshot On Failure
Test Tags         widgets

*** Test Cases ***
# --- Accordion ---
Open Accordion Section 1
    Click    css=#accordion-header-1
    Get Attribute    css=#accordion-item-1    class    contains    active

Accordion Section 2 Is Open By Default
    Get Attribute    css=#accordion-item-2    class    contains    active

Opening New Accordion Closes Previous
    Click    css=#accordion-header-1
    Get Attribute    css=#accordion-item-1    class    contains    active
    Click    css=#accordion-header-3
    Get Attribute    css=#accordion-item-3    class    contains    active
    Get Attribute    css=#accordion-item-1    class    not contains    active

Close Accordion By Clicking Same Header
    Click    css=#accordion-header-2
    Get Attribute    css=#accordion-item-2    class    not contains    active

Accordion Content Is Visible When Active
    Click    css=#accordion-header-1
    Get Text    css=#accordion-item-1 .accordion-body    contains    Content for section 1

# --- Tabs ---
Tab 1 Is Active By Default
    Get Attribute    css=#tab-btn-1    class    contains    active
    Get Attribute    css=#tab-1    class    contains    active

Switch To Tab 2
    Click    css=#tab-btn-2
    Get Attribute    css=#tab-btn-2    class    contains    active
    Get Text    css=#tab-2    contains    Content for tab 2

Switch To Tab 3
    Click    css=#tab-btn-3
    Get Attribute    css=#tab-btn-3    class    contains    active
    Get Text    css=#tab-3    contains    Content for tab 3

Switching Tab Deactivates Previous
    Click    css=#tab-btn-2
    Get Attribute    css=#tab-btn-1    class    not contains    active

Tab Content Changes With Selection
    Get Attribute    css=#tab-1    class    contains    active
    Click    css=#tab-btn-2
    Get Attribute    css=#tab-1    class    not contains    active
    Get Attribute    css=#tab-2    class    contains    active

# --- Modal ---
Open And Close Modal Via X Button
    Click    css=#modal-trigger
    Get Attribute    css=#modal-1    class    contains    active
    Get Text    css=.modal-title    ==    Modal Title
    Click    css=.modal-close
    Get Attribute    css=#modal-1    class    not contains    active

Close Modal Via Footer Button
    Click    css=#modal-trigger
    Get Attribute    css=#modal-1    class    contains    active
    Click    css=[data-modal-close]
    Get Attribute    css=#modal-1    class    not contains    active

Modal Body Contains Text
    Click    css=#modal-trigger
    Get Text    css=.modal-body    contains    This is modal content

Modal Has Header And Footer
    Click    css=#modal-trigger
    Get Element States    css=.modal-header    contains    visible
    Get Element States    css=.modal-footer    contains    visible

# --- Tooltip ---
Tooltip Is Visible On Hover
    Hover    css=#tooltip-btn
    Get Text    css=#tooltip    ==    Tooltip text!

Tooltip Has Correct Structure
    Get Element States    css=.tooltip-wrapper    contains    visible
    Get Element Count    css=.tooltip-wrapper #tooltip    ==    1

# --- Progress Bar ---
Progress Bar Starts At Zero
    Get Text    css=#progress-bar    ==    0%

Progress Bar Increases On Click
    ${initial}=    Get Text    css=#progress-bar
    Click    text=Increase
    ${updated}=    Get Text    css=#progress-bar
    Should Not Be Equal    ${initial}    ${updated}

Progress Bar Cycles Back To Zero After Full
    FOR    ${i}    IN RANGE    6
        Click    text=Increase
    END
    Get Text    css=#progress-bar    ==    0%

# --- Autocomplete ---
Autocomplete Shows Suggestions On Input
    Fill Text    css=#autocomplete    Py
    Get Attribute    css=#autocomplete-list    class    contains    show
    Get Text    css=.autocomplete-item >> nth=0    contains    Python

Select Autocomplete Suggestion
    Fill Text    css=#autocomplete    Java
    Click    text=JavaScript
    Get Text    css=#autocomplete-output    ==    Selected: JavaScript
    Get Property    css=#autocomplete    value    ==    JavaScript

Autocomplete Hides On Empty Input
    Fill Text    css=#autocomplete    Py
    Get Attribute    css=#autocomplete-list    class    contains    show
    Clear Text    css=#autocomplete
    Get Attribute    css=#autocomplete-list    class    not contains    show

Autocomplete Filters Correctly
    Fill Text    css=#autocomplete    Rust
    Get Element Count    css=.autocomplete-item    ==    1
    Get Text    css=.autocomplete-item    contains    Rust

# --- Spinner ---
Spinner Shows And Auto-Hides
    Click    css=#show-spinner-btn
    Get Attribute    css=#spinner-container    class    not contains    hidden
    Wait For Elements State    css=#spinner-container    hidden    timeout=5s

Spinner Has Correct CSS Class
    Click    css=#show-spinner-btn
    Get Element Count    css=#spinner-container .spinner    ==    1
