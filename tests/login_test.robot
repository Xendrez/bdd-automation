*** Settings ***
Resource    ../resources/keywords/login_keywords.robot

*** Test Cases ***
Login With Valid Credentials
    [Documentation]    Verifies that a standard user can log in to SwagLabs.
    Given the user is on the login page
    When the user logs in with valid credentials
    Then the user should see the products page
