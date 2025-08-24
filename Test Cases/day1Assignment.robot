*** Settings ***
Library    BuiltIn
Library    Collections
Variables    ${CURDIR}/var_file.yaml

*** Variables ***
${USERNAME}    usern@me
${PASSWORD}    Passw0rd
${A}    20
${B}    10
@{PRODUCTS}    Keyboard    Mouse    Monitor    Notebook
&{USER}    Name=Lucky    Email=Lucky@gmail.com
&{PRODUCT_DETAILS}    Name=Monitor    Price=499

*** Keywords ***

*** Test Cases ***
Testcase1
    [Tags]    TC1
    [Documentation]    *Owner: Mind
    ...    _TestCase1_
    Log    ${USERNAME} ${PASSWORD}    console=true

Testcase2
    ${sum}    Evaluate    ${A}+${B}
    Log     ${sum}   console=true
    
Testcase3
    Log    ${PRODUCTS}[2]    console=true
    Log    ${PRODUCTS}    console=true

Testcase4
    Log    ${USER}   console=true

Testcase5
    Log    ${PRODUCT_DETAILS}   console=true

Testcase6
    Log    ${dict_value}[profile][name]    console=true
    Log    ${dict_value}[skills]    console=true
    Log    ${dict_value}[skills][1]    console=true

