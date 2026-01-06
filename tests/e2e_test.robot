*** Settings ***
Resource    ../resources/keywords.robot
Suite Setup    Open Browser To Site
Suite Teardown    Close Browser

*** Test Cases ***
End To End Website Validation
    Login To Application
    Verify User Using API
    Add Product To Cart
    Page Should Contain    Shopping Cart
    Click Element    ${LOGOUT_BTN}
    Page Should Contain    Login to your account