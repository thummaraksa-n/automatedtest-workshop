*** Settings ***
Library    BuiltIn
Library    Collections
Library    Browser
Resource    ${CURDIR}/../Keywords/demo_qa_keyword.resource
Resource    ${CURDIR}/../Repositories/demo_qa_repositories.resource
Suite Setup    Open Web Browser

*** Test Cases ***
TC1 TEXT BOX
    [Tags]    TC1
    Go To    https://demoqa.com/text-box    wait_until=load
    Input Text    xpath=${text_fullname}    text=Mind
    Input Text    xpath=${text_email}    text=Mind@gmail
    Input Text With Options    xpath=${text_current_address}    text=ARI    $delay=0.25s    clear=true
    Input Text With Options    xpath=${text_permanent_address}    text=Bangkok    $delay=0.25s    clear=true
    Take Screenshot
    Take Screenshot    selector=${text_permanent_address}

TC2 Check box
    [Tags]    TC2
    Go To    https://demoqa.com/checkbox    wait_until=load
    Click    //button[@title="Toggle"]
    # Check Checkbox    //span[text()="Downloads"]
    # Check Checkbox    //span[text()="Desktop"]
    Check Box With Name Desktop
    Check Box With Name Downloads
    Take Screenshot

TC3 Radio
    [Tags]    TC3
    Go To    https://demoqa.com/radio-button    wait_until=load
    Check Checkbox    //label[@for="yesRadio"]
    Take Screenshot

TC4 Button
    [Tags]    TC4
    Go To    https://demoqa.com/buttons    wait_until=load
    Click With Options    //button[@id="doubleClickBtn"]    clickCount=2
    Click With Options    //button[@id="rightClickBtn"]    button=right
    Click    //button[text()="Click Me"]
    Take Screenshot

TC5 Link
    [Tags]    TC5
    Go To    https://demoqa.com/links    wait_until=load
    Click    id=simpleLink
    Sleep    2s
    ${tabs}    Get Page Ids
    Switch Page    ${tabs}[0]
    Take Screenshot    fullPage=True

TC6 Upload Files
    [Tags]    TC6
    Go To    https://demoqa.com/upload-download    wait_until=load
    Upload File By Selector    //input[@id="uploadFile"]    path=${CURDIR}/../data.log
    Take Screenshot    fullPage=True

TC7_Date picker
    [Tags]   tc7
    Go To    https://demoqa.com/date-picker     wait_until=load
    Click    id=datePickerMonthYearInput
    Select Options By    //select[@class="react-datepicker__month-select"]    value    6
    Select Options By    //select[@class="react-datepicker__year-select"]     text    1993
    Click    //div[contains(@aria-label, 'July') and text()="30"]
    ${value}    Get Text    id=datePickerMonthYearInput
    Should Be Equal    ${value}    07/30/1995    msg=ผิดจ้าาไปเช็คใหม่
    Take Screenshot

TC8_Slider
    [Tags]    TC8
    # Slider
    Go To     https://demoqa.com/slider    wait_until=load
    ${box}           Get Bounding Box    input[type="range"]
    ${width}         Set Variable        ${box['width']}

    # ลาก slider กลับไปซ้ายสุดก่อน (reset) 
    Drag And Drop Relative To       input[type="range"]    -${width}    0    steps=20
    Take Screenshot

    # ลากไปยังกึ่งกลาง
    Drag And Drop Relative To    css=input[type="range"]    ${width}    0    steps=20
    Take Screenshot
