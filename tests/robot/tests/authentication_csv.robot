*** Settings ***
Resource    ../pages/LoginPage.resource

Suite Setup    Open Spaceport Browser
Suite Teardown    Close Spaceport Browser
Test Tags      regression    auth    csv
Test Teardown  Reset To Logged Out Home Page

*** Test Cases ***
CSV Driven Invalid Login Matrix
    ${rows}=    Load Csv Data    ${CURDIR}/../data/invalid_login.csv
    Run Csv Scenario Loop    ${rows}    Execute Invalid Login Scenario

*** Keywords ***
Execute Invalid Login Scenario
    [Arguments]    ${row}
    Invalid Login Should Keep User On Public Page    ${row}[username]    ${row}[password]    ${row}[expected_error]
