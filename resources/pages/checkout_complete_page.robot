*** Settings ***
Library     Browser
Resource    ../elements/checkout_complete_elements.robot

*** Keywords ***
Get Confirmation Header
    [Documentation]    Returns the text of the order confirmation header.
    ${header}=    Get Text    ${LOC_COMPLETE_HEADER}
    RETURN    ${header}
