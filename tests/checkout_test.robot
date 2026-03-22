*** Settings ***
Resource    ../resources/keywords/login_keywords.robot
Resource    ../resources/keywords/cart_keywords.robot
Resource    ../resources/keywords/checkout_keywords.robot
Test Teardown    Close Browser

*** Test Cases ***
Successful Checkout With Single Item
    [Documentation]    Verifies that a user can add a product and complete the checkout flow.
    [Tags]    checkout    e2e
    Given the user is on the login page
    And the user logs in with valid credentials
    And the user adds a product to the cart
    When the user completes the checkout process
    Then the user should see the order confirmation
