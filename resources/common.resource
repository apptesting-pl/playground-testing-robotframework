*** Settings ***
Documentation     Shared keywords and configuration for apptesting.pl test suite.
Library           Browser    auto_closing_level=SUITE
Library           OperatingSystem
Library           String
Library           Collections
Resource          variables.resource

*** Keywords ***
Open Playground Browser
    [Documentation]    Opens browser and navigates to the specified URL.
    [Arguments]    ${url}=${HOME_URL}
    New Browser    ${BROWSER}    headless=${HEADLESS}
    New Context    viewport={'width': ${VIEWPORT_WIDTH}, 'height': ${VIEWPORT_HEIGHT}}
    New Page    ${url}
    Wait For Load State    domcontentloaded    timeout=${TIMEOUT}

Take Screenshot On Failure
    [Documentation]    Captures screenshot when test fails.
    Run Keyword If Test Failed    Take Screenshot    fullPage=true

Wait And Click
    [Documentation]    Waits for element to be visible then clicks it.
    [Arguments]    ${selector}    ${timeout}=${TIMEOUT}
    Wait For Elements State    ${selector}    visible    timeout=${timeout}
    Click    ${selector}

Fill And Verify
    [Documentation]    Fills input and verifies the value was set.
    [Arguments]    ${selector}    ${value}
    Fill Text    ${selector}    ${value}
    Get Property    ${selector}    value    ==    ${value}

Click And Verify Text
    [Documentation]    Clicks element and verifies output text appears.
    [Arguments]    ${button}    ${output}    ${expected}
    Click    ${button}
    Get Text    ${output}    contains    ${expected}

Verify Element Has Class
    [Documentation]    Verifies element has a specific CSS class.
    [Arguments]    ${selector}    ${class_name}
    Get Attribute    ${selector}    class    contains    ${class_name}

Verify Element Not Has Class
    [Documentation]    Verifies element does not have a specific CSS class.
    [Arguments]    ${selector}    ${class_name}
    Get Attribute    ${selector}    class    not contains    ${class_name}

Get Visible Row Count
    [Documentation]    Returns count of visible table rows (not display:none).
    [Arguments]    ${table_selector}
    ${count}=    Evaluate JavaScript    ${table_selector}
    ...    (table) => {
    ...        const rows = table.querySelectorAll('tbody tr');
    ...        let visible = 0;
    ...        rows.forEach(r => { if (r.style.display !== 'none') visible++; });
    ...        return visible;
    ...    }
    RETURN    ${count}

Wait For Alert And Accept
    [Documentation]    Sets up promise to wait for alert and accepts it.
    [Arguments]    ${timeout}=5s
    ${promise}=    Promise To    Wait For Alert    action=accept    timeout=${timeout}
    RETURN    ${promise}

Wait For Alert And Dismiss
    [Documentation]    Sets up promise to wait for alert and dismisses it.
    [Arguments]    ${timeout}=5s
    ${promise}=    Promise To    Wait For Alert    action=dismiss    timeout=${timeout}
    RETURN    ${promise}

Wait For Alert With Input
    [Documentation]    Sets up promise to wait for prompt and enters text.
    [Arguments]    ${input_text}    ${timeout}=5s
    ${promise}=    Promise To    Wait For Alert    action=accept    prompt_input=${input_text}    timeout=${timeout}
    RETURN    ${promise}

Element Should Have Text
    [Documentation]    Verifies element contains expected text.
    [Arguments]    ${selector}    ${expected}
    Get Text    ${selector}    contains    ${expected}

Element Should Be Visible
    [Documentation]    Verifies element is visible.
    [Arguments]    ${selector}
    Get Element States    ${selector}    contains    visible

Element Should Not Be Visible
    [Documentation]    Verifies element is not visible.
    [Arguments]    ${selector}
    Get Element States    ${selector}    not contains    visible

Click Element With Retry
    [Documentation]    Clicks element with retry on failure.
    [Arguments]    ${selector}    ${retries}=3
    FOR    ${i}    IN RANGE    ${retries}
        ${status}=    Run Keyword And Return Status    Click    ${selector}
        IF    ${status}    RETURN
        Sleep    500ms
    END
    Fail    Failed to click ${selector} after ${retries} attempts
