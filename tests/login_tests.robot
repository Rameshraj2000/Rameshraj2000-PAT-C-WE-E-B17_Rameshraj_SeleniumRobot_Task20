*** Settings ***
Resource    ../resources/keywords.robot

Test Setup      Open Browser To Login Page
Test Teardown        Close browser

*** Test Cases ***
Valid Login Test
    Login With Credentials    ${VALID_USER}    ${VALID_PASS}
    Verify Products Page Loaded

Invalid Login Test
    Login With Credentials    ${INVALID_USER}    ${INVALID_PASS}
    Verify Login Error

Add To Cart Test
    Login With Credentials    ${VALID_USER}    ${VALID_PASS}
    Verify Products Page Loaded
    Add Item To Cart
    Click Cart Icon
    Wait Until Element Is Visible    ${CART_ITEM}    10s
    Verify Item In Cart

Checkout Test
    Login With Credentials    ${VALID_USER}    ${VALID_PASS}
    Add Multiple Elements
    Click Cart Icon
    Wait Until Element Is Visible     ${CHECKOUT_BTN}     10s
    Click Checkout
