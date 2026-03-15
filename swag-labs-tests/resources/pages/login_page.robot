*** Settings ***
Library     Browser
Resource    ../elements/common_elements.robot
Resource    ../elements/login_page_elements.robot

*** Keywords ***
Open Login Page
    [Documentation]    Launches a browser and navigates to the SwagLabs login page.
    IF    '${HEADLESS}' == 'True'
        New Browser    chromium    headless=True
    ELSE
        New Browser    chromium    headless=False
    END
    New Page    ${APP_URL}

Login With Credentials
    [Arguments]    ${username}    ${password}
    [Documentation]    Fills in the username and password fields, then clicks the login button.
    Fill Text    ${LOC_USERNAME_INPUT}    ${username}
    Fill Text    ${LOC_PASSWORD_INPUT}    ${password}
    Click    ${LOC_LOGIN_BUTTON}

Get Login Error Message
    [Documentation]    Returns the text of the error message displayed on the login page.
    ${error}=    Get Text    ${LOC_ERROR_MESSAGE}
    RETURN    ${error}
