*** Settings ***
Documentation     Alerts page tests: JS alerts, confirm, prompt, delayed alert,
...               toast notifications, inline alerts.
Resource          ../resources/common.resource
Test Setup        Open Playground Browser    ${ALERTS_URL}
Test Teardown     Take Screenshot On Failure
Test Tags         alerts

*** Test Cases ***
# --- JavaScript Alerts ---
Handle JS Alert Accept
    ${promise}=    Promise To    Wait For Alert    action=accept
    Click    css=#alert-btn
    ${result}=    Wait For    ${promise}
    Get Text    css=#alert-output    contains    Alert was shown

Handle Confirm Dialog Accept
    ${promise}=    Promise To    Wait For Alert    action=accept
    Click    css=#confirm-btn
    ${result}=    Wait For    ${promise}
    Get Text    css=#confirm-output    contains    OK

Handle Confirm Dialog Dismiss
    ${promise}=    Promise To    Wait For Alert    action=dismiss
    Click    css=#confirm-btn
    ${result}=    Wait For    ${promise}
    Get Text    css=#confirm-output    contains    Cancel

Handle Prompt Dialog With Input
    ${promise}=    Promise To    Wait For Alert    action=accept    prompt_input=Robot Framework
    Click    css=#prompt-btn
    ${result}=    Wait For    ${promise}
    Get Text    css=#prompt-output    contains    Robot Framework

Handle Prompt Dialog Cancel
    ${promise}=    Promise To    Wait For Alert    action=dismiss
    Click    css=#prompt-btn
    ${result}=    Wait For    ${promise}
    Get Text    css=#prompt-output    contains    cancelled

# --- Delayed Alert ---
Delayed Alert Appears After Three Seconds
    ${promise}=    Promise To    Wait For Alert    action=accept    timeout=10s
    Click    css=#delayed-alert-btn
    Get Text    css=#delayed-alert-output    contains    Alert will appear
    ${result}=    Wait For    ${promise}
    Get Text    css=#delayed-alert-output    contains    Delayed alert was shown

Delayed Alert Button Shows Waiting Message
    Click    css=#delayed-alert-btn
    Get Text    css=#delayed-alert-output    contains    Alert will appear in 3 seconds

# --- Toast Notifications ---
Success Toast Appears And Auto-Hides
    Click    css=#toast-success-btn
    Get Element Count    css=.toast.success    >=    1
    Wait For Elements State    css=.toast.success    visible    timeout=2s
    Wait For Elements State    css=.toast    detached    timeout=6s

Error Toast Appears
    Click    css=#toast-error-btn
    Get Element Count    css=.toast.error    >=    1
    Get Text    css=.toast.error    contains    error

Warning Toast Appears
    Click    css=#toast-warning-btn
    Get Element Count    css=.toast.warning    >=    1
    Get Text    css=.toast.warning    contains    Warning

Info Toast Appears
    Click    css=#toast-info-btn
    Get Element Count    css=.toast.info    >=    1
    Get Text    css=.toast.info    contains    information

Multiple Toasts Can Be Shown
    Click    css=#toast-success-btn
    Click    css=#toast-error-btn
    Get Element Count    css=.toast    >=    2

# --- Inline Alerts ---
Inline Success Alert Is Visible
    Get Text    css=#inline-success    contains    Operation completed successfully

Inline Error Alert Is Visible
    Get Text    css=#inline-error    contains    Something went wrong

Inline Warning Alert Is Visible
    Get Text    css=#inline-warning    contains    review your input

Inline Info Alert Is Visible
    Get Text    css=#inline-info    contains    informational message

Inline Alerts Have Correct Styling
    Get Element States    css=#inline-success    contains    visible
    Get Element States    css=#inline-error    contains    visible
    Get Element States    css=#inline-warning    contains    visible
    Get Element States    css=#inline-info    contains    visible
