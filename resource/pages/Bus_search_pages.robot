*** Settings ***
Library  SeleniumLibrary
Resource    ../common_resources.robot
Resource    ../../locators/Bus_search.robot

*** Keywords ***
Navigate To Bus Search Page
    [Documentation]  Navigates to the bus search page
    [Arguments]    ${from_city}  ${to_city}
    Click Element    ${LEAVING_FROM}
    Input Text    ${LEAVING_FROM}    ${from_city}
    Press Keys    ${LEAVING_FROM}    ARROW_DOWN
    Press Keys    ${LEAVING_FROM}    ENTER
    Sleep    5s
    Click Element    ${GOING_TO}
    Input Text    ${GOING_TO}    ${to_city}
    Press Keys    ${GOING_TO}    ARROW_DOWN
    Press Keys    ${GOING_TO}    ENTER
    Sleep    5s
    Click Element  ${SEARCH_BUTTON}
    Sleep    5s