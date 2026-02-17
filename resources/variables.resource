*** Settings ***
Documentation     Common variables for apptesting.pl playground test suite.

*** Variables ***
${BASE_URL}           https://apptesting.pl
${HOME_URL}           ${BASE_URL}/index.html
${FORMS_URL}          ${BASE_URL}/pages/forms.html
${INTERACTIONS_URL}   ${BASE_URL}/pages/interactions.html
${WIDGETS_URL}        ${BASE_URL}/pages/widgets.html
${TABLES_URL}         ${BASE_URL}/pages/tables.html
${ALERTS_URL}         ${BASE_URL}/pages/alerts.html
${WINDOWS_URL}        ${BASE_URL}/pages/windows.html
${FILES_URL}          ${BASE_URL}/pages/files.html
${DYNAMIC_URL}        ${BASE_URL}/pages/dynamic.html
${BROKEN_URL}         ${BASE_URL}/pages/broken.html
${BROWSER}            chromium
${HEADLESS}           true
${TIMEOUT}            15s
${VIEWPORT_WIDTH}     1920
${VIEWPORT_HEIGHT}    1080
