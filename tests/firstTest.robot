*** Settings ***
Documentation   foncionnalité de login
Library    ../lib/biblio.py
Resource    ../resources/keywords.resource
       
*** Test Cases ***
login valid
    [Documentation]    cas valid login
    Saluer Tous Le Monde
    Saluer    Rosa
    ${r}=    Somme    50    10
    Log To Console    ${r}
    ${pr}=    Produit    50    10
    Log To Console    ${pr}
    ${var}=    get_age    2000
    Log To Console    ${var}
    

    