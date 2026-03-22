*** Settings ***
Resource    ../pages/login_page.robot
Resource    ../elements/common_elements.robot

*** Keywords ***
the user is on the login page
    [Documentation]    Precondition: Opens the SwagLabs login page.
    Open Login Page

the user logs in with valid credentials
    [Documentation]    Action: Logs in with standard_user credentials.
    Login With Credentials    ${VALID_USERNAME}    ${VALID_PASSWORD}

the user should see the products page
    [Documentation]    Assertion: Verifies the inventory page is displayed.
    Get Url    *=    inventory
