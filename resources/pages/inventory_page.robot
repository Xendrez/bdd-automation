*** Settings ***
Library     Browser
Resource    ../elements/inventory_page_elements.robot

*** Keywords ***
Add First Product To Cart
    [Documentation]    Clicks the Add to Cart button for the first product (Sauce Labs Backpack).
    Click    ${LOC_ADD_TO_CART_BUTTON}

Get Cart Badge Count
    [Documentation]    Returns the text of the cart badge showing the number of items.
    ${count}=    Get Text    ${LOC_CART_BADGE}
    RETURN    ${count}

Remove First Product From Cart
    [Documentation]    Clicks the Remove button for the first product (Sauce Labs Backpack).
    Click    ${LOC_REMOVE_BACKPACK_BUTTON}

Get Cart Badge Element Count
    [Documentation]    Returns the number of cart badge elements on the page (0 if empty).
    ${count}=    Get Element Count    ${LOC_CART_BADGE}
    RETURN    ${count}
