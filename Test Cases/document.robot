*** Settings ***
Variables    ${CURDIR}/variables.yaml

*** Test Cases ***
Test All Types From YAML
    [Documentation]    
    ...    = คำอธิบาย =
    ...    วัตถุประสงค์: ทดสอบการจัดรูปแบบ documentation
    ...
    ...    == Inline Styles ==
    ...    *ตัวหนา* , _ตัวเอียง_ , _*ข้อความหนา+เอียง*_ , ${\n}โค้ด inline ``โค้ดแบบ inline``
    ...    ${\n}                        
    ...    ลิงก์: https://robotframework.org
    ...                
    ...    == รายการแบบ Bullet ==
    ...    - เปิดเว็บไซต์
    ...    - กรอกชื่อผู้ใช้
    ...    - คลิกปุ่มล็อกอิน  
    ...                    
    ...    == ตาราง (Table) ==
    ...    | Username | Role     |
    ...    | admin    | Manager  |
    ...    | guest    | Viewer   |          
    ...    
    ...    == block ==
    ...    | inside block
    ...    |    some   additional whitespace
    ...    |        some detail inside block
    Log    ${string_value}
    Log    ${int_value}
    Log    ${float_value}
    Log    ${boolean_true}
    Log    ${boolean_false}
    Log    ${null_value}
    Log    ${list_value}
    Log    ${dict_value}
    Log    ${dict_value['profile']}
    Log    ${dict_value['skills'][1]}
    Log    ${nested_dict['environment']['url']}
    Log    ${nested_dict['credentials']['password']}
    Log    ${nested_list[0]['name']} is ${nested_list[0]['role']}