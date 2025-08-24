*** Settings ***
Library    BuiltIn
Library    Collections

*** Variables ***

*** Keywords ***

*** Test Cases ***
Simple if
    [Tags]    if1
    ${random_number}    Evaluate    random.randint(0, 10)
    IF    ${random_number} > 5
        Log    ได้เลข${random_number}    console=True
    END
    IF    ${random_number} == 8
        Log    ได้ค่า 8    console=True
        
    END

If Elses
    [Tags]    if2
    ${random_number}    Evaluate    random.randint(0, 10)
    IF    ${random_number} >= 5
        Log    You Pass    console=yes
    ELSE
        Log    You Not Pass    console=yes
    END
    
If Else Else If
    [Tags]    if3
    ${random_number}    Evaluate    random.choice(['A','B','C','D','E'])
    IF    '${random_number}' == 'A'
        Log    คุณได้ A    console=yes
    ELSE IF    '${random_number}' == 'B'
        Log    คุณได้ B    console=yes
    ELSE
        Log    คุณไม่ผ่าน
    END

Nasted IF Example
    [Tags]    if4
    ${attendance} =    Set Variable    85
    ${score} =    Set Variable    45
    IF    ${attendance} >= 80
            IF    ${score} >= 50
                Log    ผ่านทั้งสองเงื่อนไข    console=yes
            ELSE
                Log    ขาดคะแนนไม่ผ่านเกณท์    console=yes
            END
    ELSE
        Log    ขาดคะแนนไม่เข้าเรียน    console=yes
            
    END

Nasted If V2
    [Tags]    if5
    Log    TEST

Pass If Score And Attendance OK
    [Tags]    if6
    ${score}=       Set Variable    50
    ${attendance}=  Set Variable    85
    IF    ${score} >= 60 and ${attendance} >= 80
        Log    ✅ ผ่านเกณฑ์ทั้งสอง
    ELSE
        Log    ❌ ไม่ผ่านเกณฑ์
    END

Allow Admin or Developer
    [Tags]    if7
    ${role}=    Set Variable    Developer
    IF    '${role}' == 'Admin' or '${role}' == 'Developer'
        Log    เข้าได้    console=yes
    ELSE
        Log    เข้าไม่ได้    console=yes
    END
    
Check If No Error
    [Tags]    if8
    ${has_error}=    Set Variable    False
    IF    not ${has_error}
        Log    ✅ ทำงานสำเร็จ ไม่มีข้อผิดพลาด    console=yes
    ELSE
        Log    ⚠️ พบข้อผิดพลาด    console=yes
    END

Complex Condition Example
    [Tags]    if9
    ${is_member}=        Set Variable    False
    ${email_verified}=   Set Variable    False
    ${role}=             Set Variable    admin
    IF    (${is_member} and ${email_verified}) or '${role}' == 'admin'
        Log    ✅ เข้าระบบได้    console=yes
    ELSE
        Log    ❌ ปฏิเสธการเข้าระบบ    console=yes
    END
    # ถ้าเป็น admin จะเข้าระบบได้เสมอ หรือ ถ้าเป็นสมาชิกและยืนยันอีเมลแล้วก็ได้