*** Settings ***
Library  SeleniumLibrary
Resource    ../../resource/pages/Navigation_page.robot
Resource    ../../resource/pages/login_page.robot
Resource    ../../resource/common_resources.robot
Resource    ../../resource/pages/Flight_search_pages.robot
Resource    ../../resource/pages/Filter_pages.robot
Resource    ../../resource/pages/ixigo_flight_booking.robot

Suite Setup    Load Environment
Test Setup    Open Application
Test Teardown    Close Application

*** Test Cases ***
FTC-005 E2E Flight Search and Booking
    [Documentation]    Verify that users can search for flights, select a flight, and proceed to booking
    [Tags]    E2E
    
    Click Login Button
    Enter Mobile Number    ${USER_MOBILE}
    Enter OTP
    Sleep    5s
    Navigate To Flight Search Page    Delhi  Jaipur
    Sleep    5s
    Location Should Contain    flight
    Wait Until Page Contains Element    xpath=//div[@class="flex flex-col"]/div[2]/div/div

    Click Non-Stop Filter
    Click Price Filter
    
    Click Element    (//button[text()="Book"])[1]
    Sleep    5s
    Add Cancellation
    Add Details    John    Doe
    Add Contact Details    johndoe123@gmail.com
    Review Details
    Move To Payment Section