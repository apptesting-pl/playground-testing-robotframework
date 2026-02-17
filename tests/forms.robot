*** Settings ***
Documentation     Forms page tests: text inputs, checkboxes, radios, dropdowns,
...               date/time, sliders, color picker, input states, form submission.
Resource          ../resources/common.resource
Test Setup        Open Playground Browser    ${FORMS_URL}
Test Teardown     Take Screenshot On Failure
Test Tags         forms

*** Test Cases ***
# --- Text Inputs ---
Fill Text Input And Verify Value
    Fill Text    css=#text-input    Sample Text
    Get Property    css=#text-input    value    ==    Sample Text

Fill Email Input And Verify Value
    Fill Text    css=#email-input    test@example.com
    Get Property    css=#email-input    value    ==    test@example.com

Fill Password Input And Verify Value
    Fill Text    css=#password-input    SecurePass123
    Get Property    css=#password-input    value    ==    SecurePass123

Fill Number Input And Verify Value
    Fill Text    css=#number-input    42
    Get Property    css=#number-input    value    ==    42

Fill Phone Input And Verify Value
    Fill Text    css=#phone-input    +48123456789
    Get Property    css=#phone-input    value    ==    +48123456789

Fill URL Input And Verify Value
    Fill Text    css=#url-input    https://example.com
    Get Property    css=#url-input    value    ==    https://example.com

# --- Textarea ---
Fill Textarea And Verify Value
    Fill Text    css=#textarea    Line 1\nLine 2\nLine 3
    Get Property    css=#textarea    value    contains    Line 1

# --- Checkboxes ---
Check And Uncheck Checkboxes
    Check Checkbox    css=#checkbox-1
    Get Element States    css=#checkbox-1    contains    checked
    Check Checkbox    css=#checkbox-2
    Get Element States    css=#checkbox-2    contains    checked
    Uncheck Checkbox    css=#checkbox-1
    Get Element States    css=#checkbox-1    not contains    checked

Checkbox 3 Is Pre-Checked
    Get Element States    css=#checkbox-3    contains    checked

Disabled Checkbox Cannot Be Checked
    Get Element States    css=#checkbox-disabled    contains    disabled

Checkbox Selection Updates Output
    Check Checkbox    css=#checkbox-1
    Get Text    css=#checkbox-output    contains    option1

# --- Radio Buttons ---
Select Radio Button And Verify Output
    Click    css=#radio-1
    Get Element States    css=#radio-1    contains    checked
    Get Text    css=#radio-output    ==    Selected: radio1

Radio 3 Is Pre-Selected
    Get Element States    css=#radio-3    contains    checked

Switching Radio Deselects Previous
    Click    css=#radio-1
    Get Element States    css=#radio-1    contains    checked
    Click    css=#radio-2
    Get Element States    css=#radio-1    not contains    checked
    Get Element States    css=#radio-2    contains    checked
    Get Text    css=#radio-output    ==    Selected: radio2

Disabled Radio Button
    Get Element States    css=#radio-disabled    contains    disabled

# --- Dropdowns ---
Select Single Dropdown Option
    Select Options By    css=#dropdown    value    option2
    Get Text    css=#dropdown-output    ==    Selected: option2

Select Multiple Options From Multi-Select
    Select Options By    css=#multi-select    value    item1    item3
    Get Text    css=#dropdown-output    contains    item1
    Get Text    css=#dropdown-output    contains    item3

# --- Date and Time ---
Set Date Picker Value
    Fill Text    css=#date-picker    2026-12-31
    Get Property    css=#date-picker    value    ==    2026-12-31

Set Time Picker Value
    Fill Text    css=#time-picker    14:30
    Get Property    css=#time-picker    value    ==    14:30

Set DateTime Picker Value
    Fill Text    css=#datetime-picker    2026-06-15T10:00
    Get Property    css=#datetime-picker    value    ==    2026-06-15T10:00

Set Month Picker Value
    Fill Text    css=#month-picker    2026-06
    Get Property    css=#month-picker    value    ==    2026-06

Set Week Picker Value
    Fill Text    css=#week-picker    2026-W26
    Get Property    css=#week-picker    value    ==    2026-W26

# --- Range Slider ---
Adjust Range Slider Value
    Fill Text    css=#range-slider    75
    Get Text    css=#range-slider-value    ==    75

# --- Color Picker ---
Select Color And Verify Output
    Fill Text    css=#color-picker    \#ff0000
    Get Text    css=#color-output    contains    \#ff0000

# --- Input States ---
Disabled Input Is Not Editable
    Get Element States    css=#disabled-input    contains    disabled
    Get Property    css=#disabled-input    value    ==    Cannot edit this

Readonly Input Has Correct Attribute
    Get Attribute    css=#readonly-input    readonly    ==    ${EMPTY}
    Get Property    css=#readonly-input    value    ==    Can select but not edit

Required Input Has Required Attribute
    Get Attribute    css=#required-input    required    ==    ${EMPTY}

Pattern Input Has Pattern Attribute
    Get Attribute    css=#pattern-input    pattern    ==    [A-Za-z]+

# --- Form Submission ---
Submit Form With Valid Data
    Fill Text    css=#full-name       John Doe
    Fill Text    css=#submit-email    john@example.com
    Fill Text    css=#submit-message  Hello World
    Check Checkbox    css=#agree-terms
    Click    css=#submit-btn
    Get Text    css=#form-output    contains    John Doe
    Get Text    css=#form-output    contains    john@example.com

Reset Form Clears All Fields
    Fill Text    css=#full-name       Test User
    Fill Text    css=#submit-email    test@test.com
    Click    css=#reset-btn
    Get Property    css=#full-name    value    ==    ${EMPTY}
    Get Property    css=#submit-email    value    ==    ${EMPTY}

Clear Output Button Works
    Fill Text    css=#full-name       Test
    Fill Text    css=#submit-email    t@t.com
    Click    css=#submit-btn
    Get Text    css=#form-output    !=    ${EMPTY}
    Click    css=#clear-btn
    Get Text    css=#form-output    ==    ${EMPTY}
