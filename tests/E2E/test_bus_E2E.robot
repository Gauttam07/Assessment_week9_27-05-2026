*** Settings ***
Library  SeleniumLibrary
Resource    ../../resource/common_resources.robot
Resource    ../../resource/pages/Navigation_page.robot
Resource    ../../resource/pages/Bus_search_pages.robot
Resource    ../../resource/pages/login_page.robot

Suite Setup    Load Environment
Test Setup    Open Application
Test Teardown    Close Application

*** Test Cases ***
TC_E_002 Verify Bus Booking E2E
    [Documentation]    Verify end-to-end bus booking flow
    [Tags]    E2E

    Click Login Button
    Enter Mobile Number    ${USER_MOBILE}
    Enter OTP

    Click Buses Tab
    Navigate To Bus Search Page    Delhi    Bikaner
    Sleep    2s
    Scroll Element Into View    xpath=(//div[@class="container service-info-left-section "])[2]
    Click Element    xpath=(//button[text()="Select Seats"])[2]
    Sleep    5s
    