*** Settings ***
Documentation    Needs TEST_USERNAME / TEST_PASSWORD for an existing account; the
...              login and logout tests skip when TEST_USERNAME is not set.
Resource    ../pages/LandingPage.resource
Resource    ../pages/LoginPage.resource
Suite Setup    Open Spaceport Browser
Suite Teardown    Close Spaceport Browser
Test Tags    smoke    public    stable
Test Teardown  Reset To Logged Out Home Page

*** Test Cases ***
Successful Login Navigates To Dashboard
    Log In As Valid User

Logout Returns To Public Home Page
    Log In As Valid User
    Log Out
    Login Form Should Be Visible
    Get Element Count    ${LOGOUT_ICON}    ==    0

Unauthenticated Access To Protected Sections Shows Error
    Protected Page Should Require Login    /members
