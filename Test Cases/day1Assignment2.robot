*** Settings ***
Library    BuiltIn
Library    Collections

*** Variables ***

*** Keywords ***
Log Say Hello
    Log    "Hello Robot framework"    console=true

Log Greet
    [Arguments]    ${name}
    Log    Hello, ${name} !    console=true

Log Show User Info
    [Arguments]    ${name}    ${email}
    Log    Name : ${name} ${\n} Email : ${email}    console=true

Log Sum Number
    [Arguments]    ${a}    ${b}
    ${sum}    Evaluate    ${a} + ${b}
    RETURN    ${sum}

*** Test Cases ***
TC1 
    [Tags]    tc1
    Log Say Hello

TC2
    [Tags]    tc2
    Log Greet    name=Krist

TC3
    [Tags]    tc3
    Log Show User Info    name=Mind    email=Mind@gmail.com

TC4
    [Tags]    tc4    tc1
    ${summary}    Log Sum Number    a=100    b=25
    Log    Summary : ${summary}    console=true
