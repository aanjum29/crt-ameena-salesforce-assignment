*** Settings ***

Documentation           Create new lead in Salesforce, verify
Resource                resources/common.robot
Library                 QForce 
Library                 QWeb
Library                 String
Library                 FakerLibrary

Suite Setup             Setup Browser
Suite Teardown          End Suite

*** Variables ***
${login_url}           https://login.salesforce.com
${secret}
${company}             FakerLibrary.company
${email}=              FakerLibrary.email locale=fr_FR
${address}=            FakerLibrary.Address
${firstname}=          Generate Random String      4-8
${lastname}=           Generate Random String      8-20  

*** Test Cases ***
Login to Salesforce
    Login to Salesforce Env

Create lead manually
    [Documentation]    Create lead with all the required data
    [Tags]             Lead    createlead
    LaunchApp          Sales
    ClickText          Leads
    VerifyText         List View
    ClickText          New
    VerifyText         Lead Information
    UseModal           On                  
    
    PickList           Salutation                Ms. 
    TypeText           First Name                ${firstname}                
    TypeText           Last Name                 ${lastname}
    PickList           Lead Status       Open - Not Contacted
    
    # generate random phone number
    ${rand_phone}=     Generate Random String    14                                {NUMBERS}
    #Concaenate leading + and random number and set variable value
    ${phone}=          Set Variable              +${rand_phone}
    TypeText           Phone                     ${phone}
    TypeText           Company                   ${company}                      Last Name
    TypeText           Title                     Manager                         Address Information
    TypeText           Email                     ${email}                        Rating
    TypeText           Website                   https://www.growmore.com/

    PickList           Lead Source               Web
    ClickText          Save                      partial_match=False
    UseModal           Off
    Sleep              1                   


Validate the created lead
    VerifyText        Recently Viewed
    ClickText         Details
    VerifyField        Lead Status               Open - Not Contacted   
    VerifyField       Name                       ${firstname} ${lastname}
    


