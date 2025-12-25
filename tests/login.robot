*** Settings ***
Documentation    fonctionnalité d'authentifcation
Resource    ../resources/keywords.resource
Test Setup    Init Browser     
Test Teardown    Close Browser

*** Test Cases ***
Login valide
    [Tags]    regression    valid    
    Input Text    id=user-name    standard_user
    Input Password    id=password    secret_sauce
    Click Button    id=login-button
    #${url}    Get Location
    #Should Contain    ${url}    inventory
    Location Should Contain    inventory

Login invalide

    [Tags]    regression    invalid    
    Input Text    id=user-name    wrong_user
    Input Password    id=password    secret_sauce
    Click Button    id=login-button
    #${url}    Get Location
    #Should Contain    ${url}    inventory
    Element Should Be Visible    css:h3[data-test=error]    
    #Location Should Contain    inventory    