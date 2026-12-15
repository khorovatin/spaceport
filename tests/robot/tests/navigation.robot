*** Settings ***
Resource    ../pages/LandingPage.resource
Suite Setup    Open Spaceport Browser
Suite Teardown    Close Spaceport Browser
Test Tags      regression    public    stable
Test Teardown  Go To Home Page

*** Test Cases ***
Charts Link Opens Charts Page
    Go To Home Page
    Landing Page Should Be Visible
    Charts Link Should Navigate
