*** Settings ***
Documentation     Home page tests: navigation, cards, hero section, footer.
Resource          ../resources/common.resource
Test Setup        Open Playground Browser    ${HOME_URL}
Test Teardown     Take Screenshot On Failure
Test Tags         home

*** Test Cases ***
Page Title Is Correct
    Get Title    ==    Test Automation Playground | apptesting.pl

Hero Section Displays Title And Subtitle
    Get Text    h1    ==    Test Automation Playground
    Get Text    css=.hero-subtitle    contains    Practice your automation testing skills

Navigation Menu Contains All Section Links
    ${links}=    Get Elements    css=.nav-menu a
    ${count}=    Get Length    ${links}
    Should Be True    ${count} >= 9

All Nine Category Cards Are Visible
    Get Element Count    css=.cards-grid .card    ==    9

Footer Displays Copyright
    Get Text    css=.footer    contains    apptesting.pl

Navigate To Forms Via Card
    Click    css=#card-forms
    Get Url    contains    forms.html
    Get Text    h1    contains    Forms

Navigate To Interactions Via Card
    Click    css=#card-interactions
    Get Url    contains    interactions.html
    Get Text    h1    contains    Interactions

Navigate To Widgets Via Card
    Click    css=#card-widgets
    Get Url    contains    widgets.html
    Get Text    h1    contains    Widgets

Navigate To Tables Via Card
    Click    css=#card-tables
    Get Url    contains    tables.html
    Get Text    h1    contains    Tables

Navigate To Alerts Via Card
    Click    css=#card-alerts
    Get Url    contains    alerts.html
    Get Text    h1    contains    Alerts

Navigate To Windows Via Card
    Click    css=#card-windows
    Get Url    contains    windows.html
    Get Text    h1    contains    Windows

Navigate To Files Via Card
    Click    css=#card-files
    Get Url    contains    files.html
    Get Text    h1    contains    File

Navigate To Dynamic Via Card
    Click    css=#card-dynamic
    Get Url    contains    dynamic.html
    Get Text    h1    contains    Dynamic

Navigate To Broken Via Card
    Click    css=#card-broken
    Get Url    contains    broken.html
    Get Text    h1    contains    Broken

Navigate Via Menu Link
    Click    css=.nav-menu >> text=Widgets
    Get Url    contains    widgets.html

Logo Links Back To Home
    Click    css=.nav-menu >> text=Forms
    Get Url    contains    forms.html
    Click    css=.nav-logo
    Get Url    contains    index.html
