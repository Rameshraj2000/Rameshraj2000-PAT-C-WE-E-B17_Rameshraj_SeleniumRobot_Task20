*** Variables ***
#Locators for cart page
${CART_ITEM}        xpath=//div[@class='inventory_item_name']
${CHECKOUT_BTN}     id=checkout

*** Keywords ***
#verify items are selected
Verify Item In Cart
    Element Should Be Visible     ${CART_ITEM}

#Click Checkout button
Click Checkout
    Click Button         ${CHECKOUT_BTN}