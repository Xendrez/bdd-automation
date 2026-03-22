*** Settings ***
Library     Browser
Resource    ../elements/cart_page_elements.robot

*** Keywords ***
Go To Cart
    [Documentation]    Clicks the shopping cart link to navigate to the cart page.
    Click    ${LOC_CART_LINK}

Click Checkout
    [Documentation]    Clicks the Checkout button on the cart page.
    Click    ${LOC_CHECKOUT_BUTTON}
