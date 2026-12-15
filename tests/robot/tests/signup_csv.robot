*** Settings ***
Resource    ../pages/SignupPage.resource
Suite Setup    Open Spaceport Browser
Suite Teardown    Close Spaceport Browser
Test Tags      regression    signup    csv
Test Teardown  Reset To Logged Out Home Page

*** Test Cases ***
CSV Driven Signup Negative Matrix
    ${rows}=    Load Csv Data    ${CURDIR}/../data/signup_negative_cases.csv
    Run Csv Scenario Loop    ${rows}    Negative Signup Should Remain On Public Form

CSV Driven Signup Positive Matrix
    ${rows}=    Load Csv Data    ${CURDIR}/../data/signup_positive_cases.csv
    Run Csv Scenario Loop    ${rows}    Execute Positive Signup Scenario

*** Keywords ***
Execute Positive Signup Scenario
    [Documentation]    Names and email come from Faker so reruns don't collide with
    ...    accounts made by earlier runs; the CSV supplies the form options.
    [Arguments]    ${row}
    Go To Home Page
    Signup Section Should Be Visible
    ${payload}=    Generate Signup Payload
    ...    password=${row}[password]
    ...    prior_member=${row}[prior_member]
    ...    ready_to_pay=${row}[ready_to_pay]
    ...    share_photo=${row}[share_photo]
    Submit Signup Form    ${payload}
    Signup Should Succeed
