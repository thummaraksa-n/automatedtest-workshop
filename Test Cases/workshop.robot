*** Settings ***
Library    BuiltIn
Library    Collections
Library    Browser
Resource    ${CURDIR}/../Keywords/workshop.resource
Resource    ${CURDIR}/../Repositories/workshop.resource
Suite Setup    Open Web Browser

*** Test Cases ***
Web Form Test Casex
    [Tags]    TC1
    Input Text    ${text_input}     Hello Robot
    Input Text    ${password}       MySrcret123
    Input Text    ${textarea}       This is a test textarea input
    
    ${state1Input}    Get Property    ${disabled_input}    disabled
    Log   Disable Input status : ${state1Input}

    ${state2Input}    Get Property    ${readonly_input}    readOnly
    Log   Readonly Input status : ${state2Input}

    # Dropdown Type to Search
    Select Options By    ${dropdown_select}    value    3
    Fill Text    ${dropdown_list}   Chicago

    #File Upload
    Upload File By Selector    ${upload}   path=${CURDIR}/../data.log

    # Check Box 
    Uncheck Checkbox    ${uncheck} 
    Check Checkbox    ${check}
    
    # Radio
    Check Checkbox    ${radio}

    #Color
    Fill Text    ${color}     txt=#ff0000
    
    # Date Picker
    Click    //input[@name='my-date']
    Click    //th[normalize-space()='August 2025']
    Click    //span[normalize-space()='Jul']
    Click    //td[@class='day'][normalize-space()='30']
    Click    //input[@id='my-text-id']

    # Range
    ${box}           Get Bounding Box    //input[@type="range"]
    ${width}         Set Variable        ${box['width']}
    # ลากไปยังกึ่งกลาง
    Drag And Drop Relative To    //input[@type="range"]    ${width}    0    steps=20

    Take Screenshot