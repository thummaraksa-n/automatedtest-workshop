*** Settings ***
Library    Browser
Resource    ${CURDIR}/../Keywords/page_load_effects.resource

*** Test Cases ***
TC1
    [Tags]    TC1
    Open Web Browser
    For In Click Effects    Wave    Circle
    # For Loop Click Effects
    # For Loop Click Effects2
    # Click Wave Effect
    # Click Circle Effect
    # Click Spill Effect
    # Click Effect    effect=Lazy Stretch
    # Click Effect    effect=Circle
    # Click Effect    effect=Spill

TC2
    [Tags]    TC2
    @{colors}    Create List    red    green    blue    white
    FOR    ${value}    IN    @{colors}
        IF    '${value}' == 'blue'
            BREAK
        END
        Log    Color : ${value}    console=yes
    END
    
TC3
    [Tags]    TC3
    @{colors}    Create List    red    green    blue    white
    FOR  ${index}  ${value}    IN ENUMERATE    @{colors}
        Log    Color ${index + 1} : ${value}    console=yes
    END
    
TC4
    [Tags]    TC4
    FOR    ${index}    IN RANGE    1    11    1
        Log    ${index}    console=yes
    END
    
TC5
    [Tags]    TC5
    @{colors}    Create List    red    green    blue    white
    @{days}    Create List    Sunday    Wennesday    Friday    Holiday
    FOR    ${value1}    ${value2}    IN ZIP    ${days}    ${colors}
        Log    ${value1} : ${value2}    console=yes
    END
    