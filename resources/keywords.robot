*** Settings ***
Documentation     Fichier contenant les mots-clés réutilisables
Library           SeleniumLibrary


*** Variables ***
# --- Sélecteurs (bonne pratique : centraliser ici) ---
${LOGIN_BUTTON}        id:login-button
${USERNAME_FIELD}      id:user-name
${PASSWORD_FIELD}      id:password

${ADD_TO_CART_BTN}     xpath://button[contains(text(),'Add to cart')]
${REMOVE_BTN}          xpath://button[contains(text(),'Remove')]

${CART_ICON}           class:shopping_cart_link
${CHECKOUT_BTN}        id:checkout

${FIRSTNAME_FIELD}     id:first-name
${LASTNAME_FIELD}      id:last-name
${ZIP_FIELD}           id:postal-code

${CONTINUE_BTN}        id:continue
${FINISH_BTN}          id:finish


*** Keywords ***

# =========================
# NAVIGATION
# =========================

Open Browser To Login Page
    [Documentation]    Ouvre le navigateur et accède à la page de login
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window


# =========================
# AUTHENTIFICATION
# =========================

Login
    [Documentation]    Effectue une connexion valide
    Wait Until Element Is Visible    ${USERNAME_FIELD}    10s
    Input Text    ${USERNAME_FIELD}    ${USERNAME}
    Input Text    ${PASSWORD_FIELD}    ${PASSWORD}
    Click Button    ${LOGIN_BUTTON}

Login Should Be Successful
    [Documentation]    Vérifie que la connexion est réussie
    Wait Until Page Contains    Products

Login With Invalid Password
    [Documentation]    Test d'un login avec mot de passe incorrect
    Wait Until Element Is Visible    ${USERNAME_FIELD}
    Input Text    ${USERNAME_FIELD}    ${USERNAME}
    Input Text    ${PASSWORD_FIELD}    wrong_password
    Click Button    ${LOGIN_BUTTON}

Error Message Should Be Visible
    [Documentation]    Vérifie l'affichage du message d'erreur
    Wait Until Page Contains    Epic sadface


# =========================
# PRODUITS
# =========================

Add Product To Cart
    [Documentation]    Ajoute un produit au panier
    Wait Until Element Is Visible    ${ADD_TO_CART_BTN}
    Click Element    ${ADD_TO_CART_BTN}


# =========================
# PANIER
# =========================

Go To Cart
    [Documentation]    Accède au panier
    Click Element    ${CART_ICON}

Verify Product In Cart
    [Documentation]    Vérifie la présence d'un produit dans le panier
    Wait Until Page Contains    Sauce Labs

Remove Product From Cart
    [Documentation]    Supprime un produit du panier
    Click Button    ${REMOVE_BTN}


# =========================
# CHECKOUT
# =========================

Start Checkout
    [Documentation]    Démarre le processus de commande
    Click Button    ${CHECKOUT_BTN}

Fill Checkout Form
    [Documentation]    Remplit le formulaire utilisateur
    Input Text    ${FIRSTNAME_FIELD}    ${FIRSTNAME}
    Input Text    ${LASTNAME_FIELD}     ${LASTNAME}
    Input Text    ${ZIP_FIELD}          ${ZIP}
    Click Button    ${CONTINUE_BTN}

Finish Checkout
    [Documentation]    Finalise la commande
    Click Button    ${FINISH_BTN}

Verify Order Success
    [Documentation]    Vérifie que la commande est validée
    Wait Until Page Contains    Thank you for your order