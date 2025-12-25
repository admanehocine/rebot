*** Settings ***
Library    SeleniumLibrary


*** Variables ***
${username}    id:user-name
${password}    id:password
${loginbtn}    id=login-button
${error_msg}    css:h3[data-test=error]

*** Keywords ***
Saisir username
    [Arguments]    ${u}
    Input Text    ${username}    ${u}

Saisir password
    [Arguments]    ${p}
    Input Text    ${password}    ${p}

Click sur login
    Click Button    ${loginBtn}

Get error
    RETURN    ${error_msg}

Do login
    [Arguments]    ${u}    ${p}
    Saisir username     ${u}
    Saisir password    ${p}
    Click sur login