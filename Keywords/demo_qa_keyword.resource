*** Settings ***
Library    Browser
Library    collections
Library    BuiltIn
Resource    ${CURDIR}/../Variables/demo_qa_variables.resource

*** Keywords ***
Open Web Browser
    New Browser    ${browser}    headless=False
    New Context     viewport={"width": 1200, "height": 768}    ignoreHTTPSErrors=True
    New Page        url=${url}

Input Text
    [Arguments]    ${xpath}    ${text}
    Fill Text    ${xpath}    ${text}

Input Text With Options
    [Arguments]    ${xpath}    ${text}    ${$delay}=1s   ${clear}=True
    Type Text    ${xpath}    ${text}    ${$delay}   clear=${clear}

Check Box With Name ${name}
    Check Checkbox    //span[text()="${name}"]