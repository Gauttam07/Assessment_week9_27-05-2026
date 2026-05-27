*** Settings ***
Library  SeleniumLibrary
Resource    ../../resource/pages/Navigation_page.robot
Resource    ../../resource/common_resources.robot
Resource    ../../resource/pages/Flight_search_pages.robot


Suite Setup    Load Environment
Test Setup    Open Application
Test Teardown    Close Application

*** Test Cases ***
FTC_004 Verify Flight Search Functionality
    [Documentation]    Verify that users can search for flights and view results
    [Tags]    functional
    Navigate To Flight Search Page    Delhi  Jaipur
    Location Should Contain    flight
    Wait Until Page Contains Element    xpath=//div[@class="row card-body  light  "]/div
    Sleep    5s

