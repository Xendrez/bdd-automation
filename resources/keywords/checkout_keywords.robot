*** Settings ***
Resource    ../pages/cart_page.robot
Resource    ../pages/checkout_page.robot
Resource    ../pages/checkout_complete_page.robot

*** Keywords ***
the user completes the checkout process
    [Documentation]    Action: Navigates to cart and completes the full checkout flow.
    Go To Cart
    Click Checkout
    Fill Checkout Information
    Continue Checkout
    Finish Checkout

the user should see the order confirmation
    [Documentation]    Assertion: Verifies the order confirmation page is displayed.
    ${header}=    Get Confirmation Header
    Should Be Equal    ${header}    Thank you for your order!
