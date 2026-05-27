*** Settings ***
Library  SeleniumLibrary
Resource  ../../resource/common_resources.robot
Resource  ../../resource/pages/login_page.robot

Suite Setup  Load Environment
Test Setup  Open Application
Test Teardown  Close Application

*** Test Cases ***
FTC_001 - Login
     Click Login Button
     Enter Mobile Number    ${USER_MOBILE}
     Enter OTP

FTC_002 - Wrong Phone Number
     Click Login Button
     Enter Mobile Number    123467890
     Page Should Contain  Please enter a valid phone number

