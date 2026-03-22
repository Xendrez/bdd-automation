*** Settings ***
Resource    ../resources/keywords/login_keywords.robot
Resource    ../resources/keywords/cart_keywords.robot
Test Teardown    Close Browser

*** Test Cases ***
Add Product To Cart
    [Documentation]    Verifies that a user can add a product to the cart and see the badge update.
    [Tags]    cart
    Given the user is on the login page
    And the user logs in with valid credentials
    When the user adds a product to the cart
    Then the cart badge should show "1"
