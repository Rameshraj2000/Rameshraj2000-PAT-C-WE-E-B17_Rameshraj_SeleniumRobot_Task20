*** Variables ***
# Locators for Products Page
${PRODUCT_TITLE}    xpath=//span[text()='Products']
${ADD_TO_CART_BTN}    xpath=//button[contains(text(),'Add to cart')]
${CART_ICON}        class=shopping_cart_link
${ADD_ITEM1}        id=add-to-cart-sauce-labs-bike-light
${ADD_ITEM2}        id=add-to-cart-sauce-labs-bolt-t-shirt

*** Keywords ***
# Verify user is on products page
Verify Products Page Loaded
    Wait Until Element Is Visible     ${PRODUCT_TITLE}    10s    

# Add single item to cart
Add Item To Cart
    Click Button                   ${ADD_TO_CART_BTN}

# Click Cart Icon
Click Cart Icon
    Click Element                 ${CART_ICON}

#Click multiple products
Add Multiple Elements
    Click Button                ${ADD_TO_CART_BTN}
    Click Button                ${ADD_ITEM1}
    Click Button                ${ADD_ITEM2}