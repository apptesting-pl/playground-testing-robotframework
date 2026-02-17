*** Settings ***
Documentation     Tables page tests: static, sortable, searchable, paginated, editable tables.
Resource          ../resources/common.resource
Test Setup        Open Playground Browser    ${TABLES_URL}
Test Teardown     Take Screenshot On Failure
Test Tags         tables

*** Test Cases ***
# --- Static Table ---
Static Table Has Three Data Rows
    Get Element Count    css=#static-table tbody tr    ==    3

Static Table First Row Contains John Doe
    Get Text    css=#static-table tbody tr >> nth=0    contains    John Doe
    Get Text    css=#static-table tbody tr >> nth=0    contains    john@example.com

Static Table Has Correct Headers
    Get Text    css=#static-table thead    contains    ID
    Get Text    css=#static-table thead    contains    Name
    Get Text    css=#static-table thead    contains    Email
    Get Text    css=#static-table thead    contains    Status

Status Badges Are Visible
    Get Element Count    css=.status.status-success    >=    1
    Get Element Count    css=.status.status-pending    >=    1
    Get Element Count    css=.status.status-error    >=    1

# --- Sortable Table ---
Sortable Table Has Five Rows
    Get Element Count    css=#sortable-table tbody tr    ==    5

Sort By Name Column Ascending
    Click    css=#sortable-table th.sortable >> nth=1
    Get Attribute    css=#sortable-table th.sortable >> nth=1    class    contains    sort-asc
    ${first_name}=    Get Text    css=#sortable-table tbody tr >> nth=0 >> td >> nth=1
    Should Be Equal    ${first_name}    Alice

Toggle Sort Direction
    Click    css=#sortable-table th.sortable >> nth=2
    ${first_asc}=    Get Text    css=#sortable-table tbody tr >> nth=0 >> td >> nth=2
    Click    css=#sortable-table th.sortable >> nth=2
    ${first_desc}=    Get Text    css=#sortable-table tbody tr >> nth=0 >> td >> nth=2
    Should Not Be Equal    ${first_asc}    ${first_desc}

Sort Indicator Class Is Applied
    Click    css=#sortable-table th.sortable >> nth=0
    Get Attribute    css=#sortable-table th.sortable >> nth=0    class    *=    sort-

Sortable Headers Are Clickable
    Get Element Count    css=#sortable-table th.sortable    ==    4

# --- Searchable Table ---
Filter Table By Product Name
    Fill Text    css=#table-search    Laptop
    ${visible}=    Evaluate JavaScript    css=#searchable-table
    ...    (table) => {
    ...        const rows = table.querySelectorAll('tbody tr');
    ...        let visible = 0;
    ...        rows.forEach(r => { if (r.style.display !== 'none') visible++; });
    ...        return visible;
    ...    }
    Should Be True    ${visible} >= 1

Filter Table By Category
    Fill Text    css=#table-search    Electronics
    ${visible}=    Evaluate JavaScript    css=#searchable-table
    ...    (table) => {
    ...        const rows = table.querySelectorAll('tbody tr');
    ...        let visible = 0;
    ...        rows.forEach(r => { if (r.style.display !== 'none') visible++; });
    ...        return visible;
    ...    }
    Should Be True    ${visible} == 3

No Results For Invalid Search
    Fill Text    css=#table-search    NonexistentProduct
    ${visible}=    Evaluate JavaScript    css=#searchable-table
    ...    (table) => {
    ...        const rows = table.querySelectorAll('tbody tr');
    ...        let visible = 0;
    ...        rows.forEach(r => { if (r.style.display !== 'none') visible++; });
    ...        return visible;
    ...    }
    Should Be True    ${visible} == 0

Clear Search Shows All Rows
    Fill Text    css=#table-search    Laptop
    Clear Text    css=#table-search
    ${visible}=    Evaluate JavaScript    css=#searchable-table
    ...    (table) => {
    ...        const rows = table.querySelectorAll('tbody tr');
    ...        let visible = 0;
    ...        rows.forEach(r => { if (r.style.display !== 'none') visible++; });
    ...        return visible;
    ...    }
    Should Be True    ${visible} == 6

Search Is Case Insensitive
    Fill Text    css=#table-search    laptop
    ${visible}=    Evaluate JavaScript    css=#searchable-table
    ...    (table) => {
    ...        const rows = table.querySelectorAll('tbody tr');
    ...        let visible = 0;
    ...        rows.forEach(r => { if (r.style.display !== 'none') visible++; });
    ...        return visible;
    ...    }
    Should Be True    ${visible} >= 1

# --- Paginated Table ---
First Page Is Displayed By Default
    Get Text    css=.pagination-btn.active    ==    1

Prev Button Is Disabled On First Page
    Get Element States    css=.pagination button >> nth=0    contains    disabled

Navigate To Next Page
    Click    text=Next
    Get Text    css=.pagination-btn.active    ==    2

Navigate Back To Previous Page
    Click    text=Next
    Click    text=Prev
    Get Text    css=.pagination-btn.active    ==    1

Click Specific Page Number
    Click    css=.pagination >> text=2
    Get Text    css=.pagination-btn.active    ==    2

Next Button Disabled On Last Page
    Click    css=.pagination >> text=3
    Get Element States    css=.pagination button >> nth=-1    contains    disabled

Pagination Shows Correct Number Of Pages
    Get Element Count    css=.pagination-btn    >=    3

# --- Editable Table ---
Edit Name Cell
    Click    css=#edit-name
    Clear Text    css=#edit-name
    Fill Text    css=#edit-name    Updated Name
    Click    h1
    Get Text    css=#editable-output    contains    Cell updated
    Get Text    css=#edit-name    ==    Updated Name

Edit Email Cell
    Click    css=#edit-email
    Clear Text    css=#edit-email
    Fill Text    css=#edit-email    new@email.com
    Click    h1
    Get Text    css=#edit-email    ==    new@email.com

Edit Phone Cell
    Click    css=#edit-phone
    Clear Text    css=#edit-phone
    Fill Text    css=#edit-phone    +48 999 000 111
    Click    h1
    Get Text    css=#edit-phone    ==    +48 999 000 111

Editable Cells Have Contenteditable Attribute
    Get Attribute    css=#edit-name    contenteditable    ==    true
    Get Attribute    css=#edit-email    contenteditable    ==    true
    Get Attribute    css=#edit-phone    contenteditable    ==    true
