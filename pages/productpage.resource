*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${add_btn}    id:add-to-cart-sauce-labs-backpack
${remove_btn}    id:remove-sauce-labs-backpack
${badge}    css:[data-test=shopping-cart-badge]
${panier}    css:[data-test=shopping-cart-link]

*** Keywords ***
Ajouter Produit
    Click Button    ${add_btn}

Supprimer Produit
    Click Button    ${remove_btn}

Get Number of Products
    ${nb}    Get Text    ${badge}
    RETURN    ${nb}

Get Badge
    RETURN    ${badge}