*** Settings ***
Documentation    fonctionnalité d'authentifcation
Resource    ../resources/keywords.resource
Resource    ../pages/productpage.resource
Test Setup    Goto Saucedemo     
Test Teardown    Close Browser

*** Test Cases ***
Scenario produit
    productpage.Ajouter Produit
    ${nb}    productpage.Get Number of Products
    Should Be Equal As Integers    ${nb}    1
    productpage.Supprimer Produit
    ${badge}    productpage.Get Badge
    Element Should Not Be Visible    ${badge}
   