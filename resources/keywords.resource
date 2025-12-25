*** Settings ***
Documentation    fonctionnalité d'authentifcation
Library    SeleniumLibrary
Resource    ../pages/loginpage.resource

*** Variables ***
${best_consultant}    rosa
${worst_consultant}    yasmine


*** Keywords ***
Saluer Tous Le Monde
    Log To Console    bonjour tout le monde


Somme
    [Arguments]    ${a}    ${b}
    ${r}=    Evaluate    ${a}+${b}
    RETURN    ${r}

Produit
    [Arguments]    ${a}    ${b}
    ${r}=    Evaluate    ${a}*${b}
    RETURN    ${r}

Saluer
    [Arguments]    ${nom}
    Log To Console    Salut ${nom}

Init Browser
    Open Browser    https://www.saucedemo.com/    chrome
    Set Selenium Implicit Wait    5   

Goto Saucedemo    
    Init Browser
    Do login    standard_user    secret_sauce