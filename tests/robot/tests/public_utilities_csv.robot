*** Settings ***
Resource    ../pages/PublicMessagingPage.resource
Resource    ../resources/Common.resource
Suite Setup    Open Spaceport Browser
Suite Teardown    Close Spaceport Browser
Test Tags      regression    public    csv
Test Teardown  Go To Home Page

*** Test Cases ***
CSV Driven Public Message Submission Attempts
    ${rows}=    Load Csv Data    ${CURDIR}/../data/public_messages.csv
    Run Csv Scenario Loop    ${rows}    Execute Public Message Scenario

*** Keywords ***
Execute Public Message Scenario
    [Arguments]    ${row}
    Go To Home Page
    Public Messaging Inputs Should Be Visible
    IF    $row['target'] == 'sign_and_vestaboard'
        Submit Sign And Vestaboard Message    ${row}[message]
    ELSE
        Submit Vestaboard Only Message    ${row}[message]
    END
    Message Submission Should Succeed
