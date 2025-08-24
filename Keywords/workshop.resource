*** Settings ***
Library    Browser
Library    collections
Library    BuiltIn
Resource    ${CURDIR}/../Variables/workshop.resource

*** Keywords ***
Open Web Browser
    New Browser    ${browser}    headless=False
    New Context     viewport={"width": 1200, "height": 768}    ignoreHTTPSErrors=True
    New Page        url=${url}

Input Text
    [Arguments]    ${xpath}    ${text}
    Fill Text    ${xpath}    ${text}
