*** Settings ***
Library        QForce
Library        QWeb
Library        String


*** Variables ***
${login_url}                            https://login.saleforce.com
${username}                             sheetalchougule36@agentforce.com
${password}                             Breakingbad@2025#                
${secret}



*** Keywords ***
Setup Browser
    Set Library Search Order            QWeb                    QForce
    Open Browser                        about:blank             chrome
    Set Config                          LineBreak               ${EMPTY}            #\ue000
    Set Config                          DefaultTimeout          20s                 # waits in case salesforce takes time to load           
    
End Suite
    Set Library Search Order            QWeb                    QForce
    Close All Browsers

Login to Salesforce Env
    [Documentation]                    Login to Salesforce Environment
    Set Library Search Order           QWeb                    QForce
    GoTo                               ${login_url}
    TypeText                           Username                ${username}            
    TypeText                           Password                ${password}   
    ClickText                          Log In

    #Login with MFA enabled
    ${mfa_code}=                       GetOTP                      sheetalchougule360@agentforce.com        ${secret}    ${login_url}
    TypeSecret                         Verification Code           ${mfa_code}
    ClickText                          Verify