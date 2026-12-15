*** Settings ***
Resource   ../resources/Common.resource

*** Variables ***
${SIGN_INPUT}                [data-testid="sign-and-vestaboard-input"] >> input
${SIGN_SUBMIT}               [data-testid="sign-and-vestaboard-submit"]
${VESTABOARD_INPUT}          [data-testid="vestaboard-only-input"] >> input
${VESTABOARD_SUBMIT}         [data-testid="vestaboard-only-submit"]

*** Keywords ***
Public Messaging Inputs Should Be Visible
    Page Should Contain Text    Send a message to the sign + Vestaboard:
    Page Should Contain Text    Send a message to the Vestaboard only:

Submit Sign And Vestaboard Message
    [Arguments]    ${text}
    Fill Text Safely    ${SIGN_INPUT}    ${text}
    Click When Ready    ${SIGN_SUBMIT}

Submit Vestaboard Only Message
    [Arguments]    ${text}
    Fill Text Safely    ${VESTABOARD_INPUT}    ${text}
    Click When Ready    ${VESTABOARD_SUBMIT}

Message Submission Should Succeed
    Page Should Contain Text    Success!
