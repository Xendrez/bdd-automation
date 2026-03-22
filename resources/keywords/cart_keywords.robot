*** Settings ***
Resource    ../pages/inventory_page.robot

*** Keywords ***
the user adds a product to the cart
    [Documentation]    Action: Adds the first product to the shopping cart.
    Add First Product To Cart

the cart badge should show "${count}"
    [Documentation]    Assertion: Verifies the cart badge displays the expected count.
    ${actual}=    Get Cart Badge Count
    Should Be Equal As Strings    ${actual}    ${count}
