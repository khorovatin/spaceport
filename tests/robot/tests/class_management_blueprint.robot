*** Settings ***
Documentation    Blueprint for authenticated member and class workflows once protected pages are available.
Resource         ../resources/Common.resource
Suite Setup      Open Spaceport Browser
Suite Teardown   Close Spaceport Browser
Test Tags        requires-backend    blueprint

*** Test Cases ***
Create Synthetic Class Record After Admin Login
    ${class}=    Generate Fake Class
    Log    ${class}
    Skip    Expand after authenticated class creation pages or APIs are accessible.

Enroll Synthetic Members Into Synthetic Class
    ${users}=    Generate Multiple Fake Users    3    prior_member=${False}
    ${class}=    Generate Fake Class
    Log Many    ${users}
    Log    ${class}
    Skip    Expand after enrollment pages or backend fixtures are available.
