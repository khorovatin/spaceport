*** Settings ***
Resource   ../resources/Common.resource

*** Variables ***
${LOGIN_HEADING}           Log In to Spaceport
${USERNAME_INPUT}          input[name="username"]
${PASSWORD_INPUT}          input[name="password"]
${LOGIN_BUTTON}            role=button[name="Log In"]
${LOGOUT_ICON}             css=.menu i.sign.out.icon
${LOGOUT_CONFIRM}          text=Log out?

*** Keywords ***
Login Form Should Be Visible
    Get Element States    ${USERNAME_INPUT}    contains    visible    enabled
    Get Element States    ${PASSWORD_INPUT}    contains    visible    enabled
    Get Element States    ${LOGIN_BUTTON}    contains    visible    enabled

Login With Credentials
    [Arguments]    ${username}    ${password}
    Fill Text Safely    ${USERNAME_INPUT}    ${username}
    Fill Text Safely    ${PASSWORD_INPUT}    ${password}
    Click When Ready    ${LOGIN_BUTTON}

Valid User Should Be Configured
    Skip If    not $VALID_USER
    ...    Set TEST_USERNAME and TEST_PASSWORD to an existing Spaceport account to run this test.

Log In As Valid User
    Valid User Should Be Configured
    Go To Home Page
    Login With Credentials    ${VALID_USER}    ${VALID_PASSWORD}
    User Should Be Logged In

User Should Be Logged In
    Wait For Elements State    ${LOGOUT_ICON}    visible
    Wait For Elements State    text=${LOGIN_HEADING}    detached

Log Out
    Click When Ready    ${LOGOUT_ICON}
    Click When Ready    ${LOGOUT_CONFIRM}

Should Stay On Public Home Page
    Get Url    ^=    ${BASE_URL}
    Wait For Elements State    text=${LOGIN_HEADING}    visible
    Get Element Count    ${LOGOUT_ICON}    ==    0

Login Error Should Be Shown
    [Arguments]    ${expected_error}
    Page Should Contain Text    ${expected_error}

Invalid Login Should Keep User On Public Page
    [Arguments]    ${username}    ${password}    ${expected_error}
    Go To Home Page
    Login Form Should Be Visible
    Login With Credentials    ${username}    ${password}
    Login Error Should Be Shown    ${expected_error}
    Should Stay On Public Home Page
