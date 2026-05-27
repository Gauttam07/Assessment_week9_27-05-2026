*** Settings ***
Library  SeleniumLibrary
Resource  ../common_resources.robot
Resource  ../../locators/Login_locators.robot

*** Keywords ***
Close Image Popup
    [Documentation]    Close ixigo iframe popup if present
    ${popup_present}=    Run Keyword And Return Status
    ...    Wait Until Element Is Visible    xpath=//iframe[contains(@id,'wiz-iframe')]    5s

    IF    ${popup_present}
        Select Frame    xpath=//iframe[contains(@id,'wiz-iframe')]
        Wait Until Element Is Visible    id=closeButton    10s
        Execute JavaScript    document.getElementById('closeButton').click()
        Unselect Frame
    END
Click Login Button
    [Documentation]    Clicks the login button to initiate the login process
    Close Image Popup
    Wait Until Element Is Visible    ${login_button}    10s
    Click Element    ${login_button}
Enter Mobile Number
    [Documentation]    Enters the mobile number for login
    [Arguments]    ${USER_MOBILE}
    Sleep    2s
    Input Text    ${mobile_number_input}    ${USER_MOBILE}
    Wait Until Element Is Visible    ${continue_to_otp}    10s
    Click Button    ${continue_to_otp}
Enter OTP
    [Documentation]    Enters the OTP for login
    Sleep    20s
    Wait Until Location Is    https://www.ixigo.com/?loginVisible=true
    
