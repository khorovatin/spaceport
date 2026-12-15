*** Settings ***
Resource    ../pages/SignupPage.resource
Suite Setup    Open Spaceport Browser
Suite Teardown    Close Spaceport Browser
Test Teardown    Reset To Logged Out Home Page

*** Test Cases ***
Signup Form Renders Required Fields
    Go To Home Page
    Signup Section Should Be Visible

Synthetic New Member Can Sign Up
    Go To Home Page
    ${payload}=    Generate Signup Payload    prior_member=${False}    ready_to_pay=${True}    share_photo=${True}
    Submit Signup Form    ${payload}
    Signup Should Succeed

Returning Member Is Sent To Password Reset
    Go To Home Page
    ${payload}=    Generate Signup Payload    prior_member=${True}    ready_to_pay=${True}    share_photo=${True}
    Fill Signup Form    ${payload}
    Page Should Contain Text    ${RETURNING_MEMBER_TEXT}
    Signup Button Should Be Disabled
