
*** Variables ***
# === List prefix name of xpath ===
# Lable             lbl
# DropDownList      ddl
# TextBox           txt
# Table             tbl
# DateTimePicker    dtp
# Button            btn
# List              lst
# RadioButton       rdo
# Toggle (switch)   tgg
# MenuList          mnu
# CheckBox          cbx
# TabPage           tab
# Panel             pnl
# Image             img
# ProgressBar       prg
# Icon              icn
# PlaceHolder       phd

${text_input}        //input[@id='my-text-id']
${password}          //input[@name='my-password'] 
${textarea}          //textarea[@name='my-textarea'] 
${disabled_input}    //input[@placeholder="Disabled input"]
${readonly_input}    //input[@value="Readonly input"]
${dropdown_select}   //select[@name='my-select']
${dropdown_list}     //input[@placeholder="Type to search..."]
${upload}            //input[@name='my-file']
${uncheck}           //label[normalize-space()='Checked checkbox']
${check}             //label[normalize-space()='Default checkbox']
${radio}             //label[normalize-space()='Default radio']
${color}             //input[@name='my-colors']


