*** Settings ***
Resource   ../resources/Common.resource
Resource   ./SignupPageLocators.resource

*** Keywords ***
Signup Section Should Be Visible
    [Documentation]    The form only renders when the API reports the request comes from
    ...    Protospace (always true with DEBUG=true); otherwise a "Please Visit" notice shows.
    Wait For Elements State    text=${SIGNUP_HEADING}    visible
    Wait For Elements State    ${FIRST_NAME_INPUT}    visible
    Wait For Elements State    ${EMAIL_INPUT}    visible
    Wait For Elements State    ${PASSWORD_INPUT}    visible
    Wait For Elements State    ${CONFIRM_PASSWORD_INPUT}    visible
    Page Should Contain Text    ${PAYMENT_NOTICE_TEXT}
    Wait For Elements State    ${SIGN_UP_BUTTON}    disabled

Fill Signup Form
    [Arguments]    ${user}
    Fill Text Safely    ${FIRST_NAME_INPUT}    ${user}[first_name]
    Fill Text Safely    ${LAST_NAME_INPUT}    ${user}[last_name]
    Fill Text Safely    ${PREFERRED_NAME_INPUT}    ${user}[preferred_name]
    Fill Text Safely    ${EMAIL_INPUT}    ${user}[email]
    Select Prior Membership    ${user}[prior_member]
    Fill Text Safely    ${PASSWORD_INPUT}    ${user}[password]
    Fill Text Safely    ${CONFIRM_PASSWORD_INPUT}    ${user}[confirm_password]
    IF    ${user}[ready_to_pay]
        Click When Ready    ${READY_TO_PAY_CHECKBOX}
    END
    IF    ${user}[share_photo]
        Click When Ready    ${PHOTO_CONSENT_CHECKBOX}
    END

Submit Signup Form
    [Arguments]    ${user}
    Fill Signup Form    ${user}
    Click When Ready    ${SIGN_UP_BUTTON}

Select Prior Membership
    [Arguments]    ${prior_member}
    ${is_prior}=    String To Boolean    ${prior_member}
    IF    ${is_prior}
        Click When Ready    ${PRIOR_MEMBER_YES_LABEL}
    ELSE
        Click When Ready    ${PRIOR_MEMBER_NO_LABEL}
    END

Csv Row To Signup Payload
    [Arguments]    ${row}
    ${prior_member}=    String To Boolean    ${row}[prior_member]
    ${ready_to_pay}=    String To Boolean    ${row}[ready_to_pay]
    ${share_photo}=    String To Boolean    ${row}[share_photo]
    ${payload}=    Create Dictionary
    ...    first_name=${row}[first_name]
    ...    last_name=${row}[last_name]
    ...    preferred_name=${row}[preferred_name]
    ...    email=${row}[email]
    ...    prior_member=${prior_member}
    ...    password=${row}[password]
    ...    confirm_password=${row}[confirm_password]
    ...    ready_to_pay=${ready_to_pay}
    ...    share_photo=${share_photo}
    RETURN    ${payload}

Signup Should Succeed
    Wait For Elements State    text=${SIGNUP_COMPLETE_HEADING}    visible    timeout=30s
    Wait For Elements State    text=${SIGNUP_HEADING}    detached

Signup Button Should Be Disabled
    Wait For Elements State    ${SIGN_UP_BUTTON}    disabled

Negative Signup Should Remain On Public Form
    [Documentation]    ``expected_error`` is either error text the form should show, or
    ...    ``button_disabled`` when the form must block submission client-side.
    [Arguments]    ${row}
    Go To Home Page
    Signup Section Should Be Visible
    ${payload}=    Csv Row To Signup Payload    ${row}
    Fill Signup Form    ${payload}
    IF    $row['expected_error'] == 'button_disabled'
        Signup Button Should Be Disabled
    ELSE
        Click When Ready    ${SIGN_UP_BUTTON}
        Page Should Contain Text    ${row}[expected_error]
    END
    Wait For Elements State    text=${SIGNUP_HEADING}    visible
