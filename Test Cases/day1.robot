*** Settings ***
Library    BuiltIn
Library    Collections
Variables    ${CURDIR}/../Configs/data.yaml

*** Variables ***
${firstname}    Natth
@{animal}    Ant    Bird    Dog
&{profile}    firstname=Natth    lastname=Th    nickname=Mind
${user}        {"name": "Alice", "age": 30, "roles": ["admin", "editor"]}
${browser}    chrome

*** Keywords ***
Log Message
    Log    ${firstname}    console=true

Log Message With Agrument
    [Arguments]    ${name}=Krist
    Log    Hi ${name}    console=true

Log Sum With Agrument
    [Arguments]    ${a}    ${expression}    ${b}
    ${sum}    Evaluate    ${a} ${expression} ${b}
    Log    ผลรวมจ้า : ${sum}    console=True
    RETURN    ${sum}

Log Message ${text} embeb
    [Arguments]    ${value}
    Log    ข้อความ : ${text} ${Value}   console=true

Log Message List Variables
    [Arguments]    @{name}
    Log    List value: @{name}    console=true

Log Value Evaluate
    ${random_number}    Evaluate    random.randint(0, 10)
    Log    Random Number : ${random_number}    console=true

*** Test Cases ***
TC1 
    [Tags]    tc1
    Log    Firstname = ${firstname}    console=True
    ${nickname}    Set Variable    Mint
    Log    Nickname = ${SPACE*5} xx ${\n} ${nickname}    console=true
    Log    ${CURDIR}    console=true
    Log    Run browser: ${browser}    console=true

TC2
    [Tags]    tc2
    Log    Animal = ${animal}[2]    console=True
    @{colors}    Create List    red    blue    green    yellow    purple
    Log    ${colors}    console=true
    Append To List    ${colors}    Rainbow
    Log    New = ${colors}    console=true

TC3
    [Tags]    tc3
    Log    Profile nickname = ${profile}[nickname]    console=True
    Log    Profile lastname = ${profile.lastname}    console=True
    Log    Profile = ${profile}    console=True
    Log    ${user}    console=true
    ${user}    Create Dictionary    name=MJ    Age=32
    Log    ${user}    console=true
    Log    ${user.name}    console=true

TC4
    [Tags]    tc4    tc1
    ${json_user}=       Evaluate    json.loads('${user}')    json
    Log    ${json_user["name"]}    console=yes
    Log    ${json_user["age"]}    console=yes
    Log    ${json_user["roles"]}    console=yes
    Log    ${json_user["roles"][1]}    console=yes

TC5
    [Tags]    tc5
    Log    ${value1}    console=true
    Log    ${list_value}    console=true
    Log    ${dict_var}    console=true

TC6 Log Message
    [Tags]    tc6
    Log Message
    Log Message With Agrument    name=Marry
    Log Message With Agrument    
    Log Sum With Agrument    a=10  expression=*  b=11
    ${resp}     Log Sum With Agrument    a=10  expression=+  b=11
    Log  >>>>>>> Log Value: ${resp}    console=true
    Log Message Hello Kaaaa embeb    value=Test
    Log Message List Variables    Value1    Value2    Value3
    Log Sum With Agrument    a=80    expression=<    b=200
    Log Value Evaluate
