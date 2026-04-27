*** Settings ***
Library        SeleniumLibrary
Resource        variables.robot
Resource    ../page_object/login_page.robot
Resource    ../page_object/product_page.robot
Resource    ../page_object/cart_page.robot

*** Keywords ***
#Launch Browser and open application
Open Browser To Login Page
    Open Browser         ${URL}    ${BROWSER}
    Maximize Browser Window

#perform Login
Login With Credentials
    [Arguments]    ${username}    ${password}
    Enter Username    ${username}
    Enter Password    ${password}
    Click Login Button