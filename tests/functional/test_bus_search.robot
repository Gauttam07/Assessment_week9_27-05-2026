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
FTC_006 Verify Bus Search Functionality
    [Documentation]    Verify that users can search for buses and view results
    [Tags]    functional
    Click Login Button
    Enter Mobile Number    ${USER_MOBILE}
    Enter OTP
    Click Buses Tab
    Navigate To Bus Search Page    Delhi  Jaipur

