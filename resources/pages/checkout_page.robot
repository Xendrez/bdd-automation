*** Settings ***
Library     Browser
Resource    ../elements/checkout_page_elements.robot

*** Variables ***
${DEFAULT_FIRST_NAME}    Test
${DEFAULT_LAST_NAME}     User
${DEFAULT_POSTAL_CODE}   12345

*** Keywords ***
Fill Checkout Information
    [Arguments]    ${first_name}=${DEFAULT_FIRST_NAME}    ${last_name}=${DEFAULT_LAST_NAME}    ${postal_code}=${DEFAULT_POSTAL_CODE}
    [Documentation]    Fills in the checkout information form with the provided details.
    Fill Text    ${LOC_FIRST_NAME}    ${first_name}
    Fill Text    ${LOC_LAST_NAME}    ${last_name}
    Fill Text    ${LOC_POSTAL_CODE}    ${postal_code}

Continue Checkout
    [Documentation]    Clicks the Continue button on the checkout information page.
    Click    ${LOC_CONTINUE_BUTTON}

Finish Checkout
    [Documentation]    Clicks the Finish button on the checkout overview page.
    Click    ${LOC_FINISH_BUTTON}
