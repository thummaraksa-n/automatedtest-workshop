*** Settings ***
Library    Browser
Resource    ${CURDIR}/../Variables/page_load_effect.robot

*** Keywords ***
Open Web Browser
    Set Browser Timeout    timeout=20s
    New Browser    ${browser}    headless=False
    New Context    viewport={"width": 1200, "height": 768}    ignoreHTTPSErrors=True
    New Page    url=${url}

Click ${effect} Effect
    Click    //a[text()="${effect}"]
    Click    //a[text()="Show Page Loader"]
    Wait For Elements State    selector=//a[text()="Go back"]    state=visible    timeout=15s
    ...    message="I can't see element"
    Click    //a[text()="Go back"]

For Loop Click Effects
     ${countEffect}    Get Element Count    //nav/a
    FOR    ${i}    IN RANGE    1    ${countEffect}${1}
        Click    //nav/a[${i}]
        Click    //a[text()="Show Page Loader"]
        Wait For Elements State    selector=//a[text()="Go back"]    state=visible    timeout=15s
        ...    message="I can't see element"
        Click    //a[text()="Go back"]
    END

For Loop Click Effects2
    ${countEffect}    Get Element Count    //a[contains(@href, 'index')]
    FOR    ${i}    IN RANGE    1    ${countEffect}+${1}
        Click    //a[contains(@href, 'index')][${i}]
        Click    //a[text()="Show Page Loader"]
        Wait For Elements State    selector=//a[text()="Go back"]    state=visible    timeout=15s
        ...    message="I can't see element"
        Click    //a[text()="Go back"]
    END
    
For In Click Effects
    [Arguments]    @{effects}
    ${countEffect}    Get Element Count    //a[contains(@href, 'index')]
    FOR    ${value}    IN    @{effects}
        Click    //a[text()="${value}"]
        Click    //a[text()="Show Page Loader"]
        Wait For Elements State    selector=//a[text()="Go back"]    state=visible    timeout=15s
        ...    message="I can't see element"
        Click    //a[text()="Go back"]
    END
    