*** Settings ***
Library    BuiltIn
Library    Collections

*** Variables ***
@{name}    mana    piti    chujai

*** Keywords ***        


*** Test Cases ***
TC1
    [Tags]    TC1
    # @{name}    Create List    Mana    Piti    Chujai
    FOR    ${nameValue}    IN    @{name}
        Log    My name is : '${nameValue}'    console=yes
    END

TC2
    [Tags]    TC2
    FOR    ${numberValue}    IN RANGE    0    10
        Log    Number is : ${numberValue + 1}    console=yes
    END
    
TC5
    [Tags]    TC5
    FOR    ${numberValue}    IN RANGE    0    10
        IF    ${numberValue + 1} == 5
            Log    Number is : ${numberValue + 1}     console=yes
            Continue For Loop
        END
        Log    ${numberValue + 1}    console=yes
    END

TC6
    [Tags]    TC6
    ${i}    Set Variable    1
    WHILE    ${i} <= 5
        Log  ${i}    console=yes
        ${i}    Evaluate    ${i} +1 
    END
    