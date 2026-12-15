*** Settings ***
Resource    ../pages/LoginPage.resource
Suite Setup    Open Spaceport Browser
Suite Teardown    Close Spaceport Browser
Test Teardown    Reset To Logged Out Home Page

*** Test Cases ***
Login Form Renders Expected Controls
    Go To Home Page
    Login Form Should Be Visible
    Wait For Elements State    text=${LOGIN_HEADING}    visible

Unknown User Login Stays On Public Page
    Invalid Login Should Keep User On Public Page
    ...    ghost.user    ${VALID_PASSWORD}    Username not found.

Wrong Password Shows Error
    Valid User Should Be Configured
    Invalid Login Should Keep User On Public Page
    ...    ${VALID_USER}    WrongPass123!    Incorrect password.
