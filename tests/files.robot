*** Settings ***
Documentation     File operations tests: single/multi upload, downloads,
...               restricted file types, upload zones.
Resource          ../resources/common.resource
Test Setup        Open Playground Browser    ${FILES_URL}
Test Teardown     Take Screenshot On Failure
Test Tags         files

*** Variables ***
${FIXTURE_DIR}    ${CURDIR}${/}..${/}fixtures

*** Test Cases ***
# --- Single File Upload ---
Upload Single Text File
    ${file_path}=    Normalize Path    ${FIXTURE_DIR}${/}test-upload.txt
    Upload File By Selector    css=#file-upload    ${file_path}
    Get Text    css=#file-upload-output    contains    test-upload.txt

# --- Multiple File Upload ---
Upload Multiple Files
    ${file1}=    Normalize Path    ${FIXTURE_DIR}${/}test-upload.txt
    ${file2}=    Normalize Path    ${FIXTURE_DIR}${/}test-upload-2.txt
    Upload File By Selector    css=#multi-upload    ${file1}    ${file2}
    Get Text    css=#multi-upload-output    contains    2 file(s)

# --- Download Links ---
Download TXT Link Has Correct Href
    Get Attribute    css=#download-txt    href    contains    sample.txt

Download PDF Link Has Correct Href
    Get Attribute    css=#download-pdf    href    contains    sample.pdf

Download CSV Link Has Correct Href
    Get Attribute    css=#download-csv    href    contains    sample.csv

Download TXT File Triggers Download
    [Documentation]    Verifies download link has proper attributes for triggering download
    Get Attribute    css=#download-txt    href    contains    sample.txt
    Get Attribute    css=#download-txt    download    ==    ${EMPTY}

Download Links Have Download Attribute
    Get Attribute    css=#download-txt    download    !=    ${NONE}
    Get Attribute    css=#download-pdf    download    !=    ${NONE}
    Get Attribute    css=#download-csv    download    !=    ${NONE}

# --- Restricted File Types ---
Image Only Upload Accepts Correct Types
    Get Attribute    css=#image-only-upload    accept    ==    .jpg,.jpeg,.png,.gif

PDF Only Upload Accepts Correct Types
    Get Attribute    css=#pdf-only-upload    accept    ==    .pdf

# --- Upload Zones ---
Single Upload Zone Is Visible
    Get Element States    css=#single-upload-zone    contains    visible
    Get Text    css=#single-upload-zone    contains    Click or drag a file

Multi Upload Zone Is Visible
    Get Element States    css=#multi-upload-zone    contains    visible
    Get Text    css=#multi-upload-zone    contains    Click or drag multiple files

Single Upload Zone Contains File Input
    Get Element Count    css=#single-upload-zone input[type="file"]    ==    1

Multi Upload Zone Contains Multiple File Input
    Get Attribute    css=#multi-upload    multiple    ==    ${EMPTY}

Upload Zones Have Icon
    Get Element Count    css=#single-upload-zone .file-upload-icon    ==    1
    Get Element Count    css=#multi-upload-zone .file-upload-icon    ==    1
