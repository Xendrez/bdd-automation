*** Settings ***
Resource    ../resources/keywords/login_keywords.robot
Resource    ../resources/keywords/cart_keywords.robot
Test Teardown    Close Browser

*** Test Cases ***
Remove Item From Cart
    [Documentation]    Verifies that a user can add a product and then remove it from the cart.
    [Tags]    cart
    Given the user is on the login page
    And the user logs in with valid credentials
    And the user adds a product to the cart
    When the user removes the product from the cart
    Then the cart should be empty
