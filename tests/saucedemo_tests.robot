*** Settings ***
Documentation     Suite de tests automatisés pour le site SauceDemo
...               Objectif : Valider les fonctionnalités principales (login, produits, panier, checkout)
Library           SeleniumLibrary
Resource          ../resources/keywords.robot
Variables         ../variables/variables.robot

Suite Setup       Open Browser To Login Page
Suite Teardown    Close Browser

Test Setup        Comment    Début d'un test → état propre recommandé
Test Teardown     Comment    Fin du test → possibilité d'ajouter screenshot si échec


*** Test Cases ***

# =========================
# TESTS AUTHENTIFICATION
# =========================

Test Login Valide
    [Documentation]    Vérifie qu'un utilisateur valide peut se connecter
    Login
    Login Should Be Successful

Test Login Invalide
    [Documentation]    Vérifie le message d'erreur en cas de mauvais mot de passe
    Login With Invalid Password
    Error Message Should Be Visible


# =========================
# TESTS PRODUITS
# =========================

Test Affichage Produits
    [Documentation]    Vérifie que la liste des produits est affichée après login
    Login
    Page Should Contain    Products


# =========================
# TESTS PANIER
# =========================

Test Ajouter Produit Panier
    [Documentation]    Vérifie l'ajout d'un produit au panier
    Login
    Add Product To Cart
    Go To Cart
    Verify Product In Cart

Test Supprimer Produit
    [Documentation]    Vérifie la suppression d'un produit du panier
    Login
    Add Product To Cart
    Go To Cart
    Remove Product From Cart
    Page Should Not Contain    Sauce Labs


# =========================
# TEST CHECKOUT
# =========================

Test Checkout Complet
    [Documentation]    Vérifie le processus complet de commande
    Login
    Add Product To Cart
    Go To Cart
    Start Checkout
    Fill Checkout Form
    Finish Checkout
    Verify Order Success