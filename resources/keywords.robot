*** Settings ***
Library     SeleniumLibrary
Library     RequestsLibrary
Variables   ../variables/config.robot
Resource    locators.robot

*** Keywords ***
Open Browser To Site
    Open Browser    ${BASE_URL} ${BROWSER}
    Maximize Browser Window

Login To Application
    Click Element    ${LOGIN_BTN}
    Input Text       ${EMAIL_INPUT}    ${EMAIL}
    Input Text       ${PASSWORD_INPUT} ${PASSWORD}
    Click Button     ${SUBMIT_BTN}
    Wait Until Page Contains    Logged in as

Add Product To Cart
    Click Element    ${PRODUCT_1}
    Click Element    ${CART_BTN}

Verify User Using API
    Create Session    api    ${API_URL}
    ${response}=    Get Request    api    /getUserDetailByEmail?email=${EMAIL}
    Should Be Equal As Integers    ${response.status_code}    200