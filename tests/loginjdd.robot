*** Settings ***
Resource    ../pages/loginpage.resource
Resource    ../resources/keywords.resource
Library    DataDriver    ../data/jdd.csv    dialect=excel    encoding=utf-8
Test Setup    Init Browser
Test Teardown    Close Browser
Test Template    Data Given Test

*** Keywords ***

Data Given Test
    [Arguments]    ${username}    ${password}    ${result}
    loginpage.Saisir username    ${username}
    loginpage.Saisir password    ${password}
    loginpage.Click sur login
    IF    "${result}"=="ok"
        Location Should Contain    inventory
    ELSE
        ${msg}    loginpage.Get error
        Element Should Be Visible    ${msg}    
    END
    
#*** Test Cases ***        Username        Password        Resultat
#Login uCpC    standard_user    secret_sauce    ok
#Login uIpC    wrong_user    secret_sauce    ko
#Login uCpI    standard_user    wrong_sauce    ko
#Login uIpI    wrong_user    wrong_sauce    ko
*** Test Cases ***
Login with data