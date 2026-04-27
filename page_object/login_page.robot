*** Variables ***
# Locators for Login Page
${USERNAME_FIELD}     xpath=//input[@placeholder='Username']
${PASSWORD_FIELD}     id=password
${LOGIN_BUTTON}       id=login-button
${ERROR_MESSAGE}      xpath=//h3[contains(text(),'Epic sadface')]

*** Keywords ***
# Enter username into input field
Enter Username
    [Arguments]    ${username}
    Input Text     ${USERNAME_FIELD}      ${username}

# Enter password into input field
Enter Password
    [Arguments]    ${password}
    Input Text     ${PASSWORD_FIELD}      ${password}

# Click login button
Click login Button
    Click Button     ${LOGIN_BUTTON}

# Verify error message for invalid login
Verify Login Error
    Element Should Be Visible    ${ERROR_MESSAGE}