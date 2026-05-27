*** Settings ***
Library  SeleniumLibrary
Resource  ../common_resources.robot
Resource  ../../locators/Flight_search.robot

*** Keywords ***
Navigate To Flight Search Page
    [Documentation]  Navigates to the flight search page
    [Arguments]    ${from_city}  ${to_city}
    Click Element    ${FROM_CITY_INPUT}
    Input Text    ${CITY_INPUT_FROM}    ${from_city}
    Wait Until Element Is Visible    ${DROP_DOWN_OPTIONS}
    Click Element  ${DROP_DOWN_OPTIONS}
    Sleep    2s
    Input Text    ${CITY_INPUT_TO}    ${to_city}
    Sleep    2s
    Wait Until Element Is Visible    ${DROP_DOWN_OPTIONS}
    Click Element  ${DROP_DOWN_OPTIONS}
    Click Element  ${SEARCH_BUTTON}
    Sleep    2s

