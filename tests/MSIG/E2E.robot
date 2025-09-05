*** Settings ***
Resource    ../../utils/common_keywords.robot
Library    ../../libraries/ScreenshotListener.py    ${ENABLE_SCREENSHOT}
Test Setup    Launch URL and Login in to the application
Test Teardown    Run Keywords    Close Context    Close Browser

*** Test Cases ***
TC_E2E_001
    [Tags]    E2E- Without Sov    
    [Documentation]    End to End Testing for New Submission - In Draft Stage: This stage is primarily for Submission Clearance process
    Create User If the User is not present    ${NewUser}
    Select Impersonate option from the actions    ${NewUser['email']}    ${NewUser['search_user']}
    Verify My Assignments Tab is displayed as a default tab
    ${submission_id}    Create New Submission    ${TC_E2E_001['FileName']}    @{TC_E2E_001['SubmissionColumnNames']}
    Set Suite Variable   ${submission_id_1}    ${submission_id}
    Select Submission using submission id    ${submission_id}    @{TC_E2E_001['SubmissionColumnNames']}
    Verify Submission page is displayed
    Click Edit Submission
    Click and verify Clearance tab
    Click Insured Tab
    Verify PDF Data in Insured Tab    @{TC_E2E_001['expectedPDFText']}
    Fill the data for issue fields    ${TC_E2E_001['SicCode']}    ${TC_E2E_001['SicDescription']}    ${TC_E2E_001['NAICSCode']}
    Verify User Mod is message for updated fields
    Click Processing Tab                    
    Fill the data for issue fields in processing    ${TC_E2E_001['UnderwriterName']}    ${TC_E2E_001['UnderwriterEmail']}    ${TC_E2E_001['OperationsName']}        ${TC_E2E_001['OperationsEmail']}    ${TC_E2E_001['UnderwrittingOffice']}    ${TC_E2E_001['Channel']}
    Click Producer Tab
    Verify PDF Data in Producer Tab    @{TC_E2E_001['expectedTextInProducer']}
    Fill the data for issues field in Producer    ${TC_E2E_001['ProducerName']}      ${TC_E2E_001['ProducerEmail']}  
    Click Coverage Tab
    Verify the Coverage data    ${TC_E2E_001['EffectiveDate']}     ${TC_E2E_001['ExpirationDate']}     ${TC_E2E_001['Product']}
    Fill the data for issues field in Coverage    ${TC_E2E_001['Covered']}    
    Click Issues Tab
    @{expectedIssues}    Create List    ${TC_E2E_001['SicCode']}    ${TC_E2E_001['SicDescription']}    ${TC_E2E_001['NAICSCode']}    ${TC_E2E_001['UnderwriterName']}    ${TC_E2E_001['UnderwriterEmail']}    ${TC_E2E_001['UnderwrittingOffice']}     ${TC_E2E_001['OperationsName']}    ${TC_E2E_001['OperationsEmail']}    ${TC_E2E_001['Channel']}    ${TC_E2E_001['ProducerName']}
    Verify updated datas in Issues Tab    @{expectedIssues}
    Click Finish Tab
    Verify and click the save and close button
    Switch to Documents
    @{expectedModification}    Create List    "${TC_E2E_001['SicCode']}"    "${TC_E2E_001['SicDescription']}"    "${TC_E2E_001['NAICSCode']}"    "${TC_E2E_001['UnderwriterName']}"    "${TC_E2E_001['UnderwriterEmail']}"    "${TC_E2E_001['UnderwrittingOffice']}"     "${TC_E2E_001['OperationsName']}"    "${TC_E2E_001['OperationsEmail']}"    "${TC_E2E_001['Channel']}"    "${TC_E2E_001['ProducerName']}"    "${TC_E2E_001['ProducerEmail']}"    "${TC_E2E_001['Covered']['Product']}"    "${TC_E2E_001['Covered']['ProductSegment']}"    
    Verify datas in UserModification file    @{expectedModification}
    Verify WorkFlow History is Empty For Draft stage
    Save Submission And verify popup
    Verify Submission updated
    Verify WorkFlow Options Advance Stage and Reject

TC_E2E_002
    [Tags]    E2E-Reject
    [Documentation]    End to End Testing for Reject Submission - In Draft Stage: This stage is primarily for Submission Clearance process
    Create User If the User is not present    ${NewUser}
    Select Impersonate option from the actions    ${NewUser['email']}    ${NewUser['search_user']}
    Verify My Assignments Tab is displayed as a default tab
    ${submission_id}    Create New Submission    ${TC_E2E_002['FileName']}    @{TC_E2E_002['SubmissionColumnNames']}
    Set Suite Variable   ${submission_id_reject}    ${submission_id}
    Select Submission using submission id    ${submission_id}    @{TC_E2E_002['SubmissionColumnNames']}
    Verify Submission page is displayed
    Click Edit Submission
    Click and verify Clearance tab
    Click Insured Tab
    Verify PDF Data in Insured Tab    @{TC_E2E_002['expectedPDFText']}
    Fill the data for issue fields    ${TC_E2E_002['SicCode']}    ${TC_E2E_002['SicDescription']}    ${TC_E2E_002['NAICSCode']}
    Verify User Mod is message for updated fields
    Click Processing Tab
    Fill the data for issue fields in processing    ${TC_E2E_002['UnderwriterName']}    ${TC_E2E_002['UnderwriterEmail']}    ${TC_E2E_002['OperationsName']}      
    ...    ${TC_E2E_002['OperationsEmail']}    ${TC_E2E_002['UnderwrittingOffice']}    ${TC_E2E_002['Channel']}
    Click Producer Tab
    Verify PDF Data in Producer Tab    @{TC_E2E_002['expectedTextInProducer']}
    Fill the data for issues field in Producer    ${TC_E2E_002['ProducerName']}      ${TC_E2E_002['ProducerEmail']}
    Click Coverage Tab
    Verify the Coverage data    ${TC_E2E_002['EffectiveDate']}     ${TC_E2E_002['ExpirationDate']}     ${TC_E2E_002['Product']}
    Fill the data for issues field in Coverage    ${TC_E2E_002['Covered']}
    Click Issues Tab
     @{expectedIssues}    Create List    ${TC_E2E_002['SicCode']}    ${TC_E2E_002['SicDescription']} 
     ...    ${TC_E2E_002['NAICSCode']}    ${TC_E2E_002['UnderwriterName']}    ${TC_E2E_002['UnderwriterEmail']} 
     ...    ${TC_E2E_002['UnderwrittingOffice']}     ${TC_E2E_002['OperationsName']}    ${TC_E2E_002['OperationsEmail']}    ${TC_E2E_002['Channel']}    ${TC_E2E_002['ProducerName']}
    Verify updated datas in Issues Tab    @{expectedIssues}
    Click Finish Tab
    Verify and click the save and close button
    Switch to Documents
     @{expectedModification}    Create List    "${TC_E2E_002['SicCode']}"    "${TC_E2E_002['SicDescription']}"  
     ...    "${TC_E2E_002['NAICSCode']}"    "${TC_E2E_002['UnderwriterName']}"    "${TC_E2E_002['UnderwriterEmail']}"   
     ...    "${TC_E2E_002['UnderwrittingOffice']}"     "${TC_E2E_002['OperationsName']}"    "${TC_E2E_002['OperationsEmail']}"    "${TC_E2E_002['Channel']}"   
     ...    "${TC_E2E_002['ProducerName']}"    "${TC_E2E_002['ProducerEmail']}"    "${TC_E2E_002['Covered']['Product']}"    "${TC_E2E_002['Covered']['ProductSegment']}" 
    Verify datas in UserModification file    @{expectedModification}
    Verify WorkFlow Options Advance Stage and Reject
    Reject Submission and Verify the Tag name    ${TC_E2E_002['FailureReasons']}    ${TC_E2E_002['FailureDetails']}    ${TC_E2E_002['Action']}
    Verify WorkFlow History for Rejection    ${TC_E2E_002['WorkFlowHistory']}
    Reactive the Rejected Submission
    Save Submission And verify popup
    Verify Submission updated

TC_E2E_003
    [Tags]    E2E-With Sov
     [Documentation]    End to End Testing for New Submission - In Draft Stage: SOV Losss run
    Create User If the User is not present    ${NewUser}
    Select Impersonate option from the actions    ${NewUser['email']}    ${NewUser['search_user']}
    Verify My Assignments Tab is displayed as a default tab
   ${submission_id}    Create new submission with SOV and Loss run    ${TC_E2E_003['FileName']}    @{TC_E2E_003['SubmissionColumnNames']}
   Set Suite Variable   ${submission_id_sov}    ${submission_id}
    Select Submission using submission id   ${submission_id}    @{TC_E2E_003['SubmissionColumnNames']}
    Verify Submission page is displayed
   Click Edit Submission
   Click and verify Clearance tab
   Click Insured Tab
   Verify PDF Data in Insured Tab    @{TC_E2E_003['expectedPDFText']}
   Fill the data for issue fields    ${TC_E2E_003['SicCode']}    ${TC_E2E_003['SicDescription']}    ${TC_E2E_003['NAICSCode']}
   Verify User Mod is message for updated fields
   Click Processing Tab
    Fill the data for issue fields in processing    ${TC_E2E_003['UnderwriterName']}    ${TC_E2E_003['UnderwriterEmail']}    ${TC_E2E_003['OperationsName']}      
    ...    ${TC_E2E_003['OperationsEmail']}    ${TC_E2E_003['UnderwrittingOffice']}    ${TC_E2E_003['Channel']}
   Click Producer Tab
   Verify PDF Data in Producer Tab    @{TC_E2E_003['expectedTextInProducer']}
   Fill the data for issues field in Producer    ${TC_E2E_003['ProducerName']}      ${TC_E2E_003['ProducerEmail']}
   Click Coverage Tab
   Verify the Coverage data    ${TC_E2E_003['EffectiveDate']}     ${TC_E2E_003['ExpirationDate']}     ${TC_E2E_003['Product']}
    Fill the data for issues field in Coverage    ${TC_E2E_003['Covered']}
   Click Issues Tab
   @{expectedIssues}    Create List    ${TC_E2E_003['SicCode']}    ${TC_E2E_003['SicDescription']} 
     ...    ${TC_E2E_003['NAICSCode']}    ${TC_E2E_003['UnderwriterName']}    ${TC_E2E_003['UnderwriterEmail']} 
     ...    ${TC_E2E_003['UnderwrittingOffice']}     ${TC_E2E_003['OperationsName']}    ${TC_E2E_003['OperationsEmail']}    ${TC_E2E_003['Channel']}    ${TC_E2E_003['ProducerName']}
   Click Finish Tab
   Verify and click the save and close button
   Switch to Documents
    @{expectedModification}    Create List    "${TC_E2E_003['SicCode']}"    "${TC_E2E_003['SicDescription']}"  
     ...    "${TC_E2E_003['NAICSCode']}"    "${TC_E2E_003['UnderwriterName']}"    "${TC_E2E_003['UnderwriterEmail']}"   
     ...    "${TC_E2E_003['UnderwrittingOffice']}"     "${TC_E2E_003['OperationsName']}"    "${TC_E2E_003['OperationsEmail']}"    "${TC_E2E_003['Channel']}"   
     ...    "${TC_E2E_003['ProducerName']}"    "${TC_E2E_003['ProducerEmail']}"    "${TC_E2E_003['Covered']['Product']}"    "${TC_E2E_003['Covered']['ProductSegment']}" 
   Verify datas in UserModification file    @{expectedModification}
   Open uploaded SOV File   
   Verify datas are matching for the uploaded SOV file    ${TC_E2E_003['SOVFile']}
   ${length}    Get Length    ${TC_E2E_003['dropdownOptions']}
   Verify Properties datas for the given dropdown options    ${length}
    Verify Loss run file is pending for stage 2
   Save Submission And verify popup
   Verify Submission updated
   Verify WorkFlow Options Advance Stage and Reject

TC_E2E_004
    [Tags]    E2E-Sanction Screening
    [Documentation]    End to End Testing for New Submission - In Draft Stage: Sanction Screening Flagged with "False Positive"
    Create User If the User is not present    ${NewUser}
    Select Impersonate option from the actions    ${NewUser['email']}    ${NewUser['search_user']}
    Verify My Assignments Tab is displayed as a default tab
    ${submission_id}    Create New Submission    ${TC_E2E_004['FileName']}    @{TC_E2E_004['SubmissionColumnNames']}   
    Select Submission using submission id     ${submission_id}    @{TC_E2E_004['SubmissionColumnNames']}
    Verify Submission page is displayed
    Click Edit Submission
    Click and verify Clearance tab
    Click Insured Tab
    Verify PDF Data in Insured Tab    @{TC_E2E_004['expectedPDFText']}
    Fill the data for issue fields    ${TC_E2E_004['SicCode']}    ${TC_E2E_004['SicDescription']}    ${TC_E2E_004['NAICSCode']}
    Verify User Mod is message for updated fields
    Click Processing Tab
    Fill the data for issue fields in processing    ${TC_E2E_004['UnderwriterName']}    ${TC_E2E_004['UnderwriterEmail']}    ${TC_E2E_004['OperationsName']}      
    ...    ${TC_E2E_004['OperationsEmail']}    ${TC_E2E_004['UnderwrittingOffice']}    ${TC_E2E_004['Channel']}
    Click Producer Tab
    Verify PDF Data in Producer Tab    @{TC_E2E_004['expectedTextInProducer']}
    Fill the data for issues field in Producer    ${TC_E2E_004['ProducerName']}      ${TC_E2E_004['ProducerEmail']}    ${TC_E2E_004['ProducerCode']}
    Click Coverage Tab
    Verify the Coverage data    ${TC_E2E_004['EffectiveDate']}     ${TC_E2E_004['ExpirationDate']}     ${TC_E2E_004['Product']}
    Fill the data for issues field in Coverage    ${TC_E2E_004['Covered']}
    Click Issues Tab
   @{expectedIssues}    Create List    ${TC_E2E_004['SicCode']}    ${TC_E2E_004['SicDescription']} 
     ...    ${TC_E2E_004['NAICSCode']}    ${TC_E2E_004['UnderwriterName']}    ${TC_E2E_004['UnderwriterEmail']} 
     ...    ${TC_E2E_004['UnderwrittingOffice']}     ${TC_E2E_004['OperationsName']}    ${TC_E2E_004['OperationsEmail']}   
     ...    ${TC_E2E_004['Channel']}    ${TC_E2E_004['ProducerName']}
    Verify updated datas in Issues Tab    @{expectedIssues}
    Click Finish Tab
    Verify and click the save and close button
    Switch to Documents
   @{expectedModification}    Create List    "${TC_E2E_004['SicCode']}"    "${TC_E2E_004['SicDescription']}"  
     ...    "${TC_E2E_004['NAICSCode']}"    "${TC_E2E_004['UnderwriterName']}"    "${TC_E2E_004['UnderwriterEmail']}"   
     ...    "${TC_E2E_004['UnderwrittingOffice']}"     "${TC_E2E_004['OperationsName']}"    "${TC_E2E_004['OperationsEmail']}"    "${TC_E2E_004['Channel']}"   
     ...    "${TC_E2E_004['ProducerName']}"    "${TC_E2E_004['ProducerCode']}"    "${TC_E2E_004['ProducerEmail']}"    "${TC_E2E_004['Covered']['Product']}"    "${TC_E2E_004['Covered']['ProductSegment']}" 
    Verify datas in UserModification file    @{expectedModification}
    Verify WorkFlow History is Empty For Draft stage
    Save Submission And verify popup
    Verify Submission updated
    Navigate To All Submissions page from submissions
    Select Submission using submission id    ${submission_id}    @{TC_E2E_004['SubmissionColumnNames']}
    Verify Submission page is displayed
    Verify Sanction Screening Flagged is visible in the submission
    Verify Task Number in the submission    ${TC_E2E_004['taskNumber']}
    Verify and click the Task In Submission
    Verify the auto generated task details    ${TC_E2E_004['taskDetails']}
    Complete Task with the given reason    ${TC_E2E_004['reason']}
    Verify the task is completed and sanction label is appears as per the reason    ${TC_E2E_004['reason']}
    Verify Sanction Screening Flagged is not visible

TC_E2E_005
    [Tags]    E2E-Sanction Screening
    [Documentation]    End to End Testing for New Submission - In Draft Stage: Sanction Screening Flagged with "Confirmed – TRUE HIT"
    Create User If the User is not present    ${NewUser}
    Select Impersonate option from the actions    ${NewUser['email']}    ${NewUser['search_user']}
    Verify My Assignments Tab is displayed as a default tab
    ${submission_id}    Create New Submission    ${TC_E2E_005['FileName']}    @{TC_E2E_005['SubmissionColumnNames']}
    Select Submission using submission id     ${submission_id}    @{TC_E2E_005['SubmissionColumnNames']}
    Verify Submission page is displayed
    Click Edit Submission
    Click and verify Clearance tab
    Click Insured Tab
    Verify PDF Data in Insured Tab    @{TC_E2E_005['expectedPDFText']}
    Fill the data for issue fields    ${TC_E2E_005['SicCode']}    ${TC_E2E_005['SicDescription']}    ${TC_E2E_005['NAICSCode']}
    Verify User Mod is message for updated fields
    Click Processing Tab
     Fill the data for issue fields in processing    ${TC_E2E_005['UnderwriterName']}    ${TC_E2E_005['UnderwriterEmail']} 
     ...    ${TC_E2E_005['OperationsName']}    ${TC_E2E_005['OperationsEmail']}    ${TC_E2E_005['UnderwrittingOffice']}    ${TC_E2E_005['Channel']}
    Click Producer Tab
    Verify PDF Data in Producer Tab    @{TC_E2E_005['expectedTextInProducer']}
    Fill the data for issues field in Producer    ${TC_E2E_005['ProducerName']}      ${TC_E2E_005['ProducerEmail']}    ${TC_E2E_005['ProducerCode']}
    Click Coverage Tab
    Verify the Coverage data    ${TC_E2E_005['EffectiveDate']}     ${TC_E2E_005['ExpirationDate']}     ${TC_E2E_005['Product']}
    Fill the data for issues field in Coverage    ${TC_E2E_005['Covered']}
    Click Issues Tab
     @{expectedIssues}    Create List    ${TC_E2E_005['SicCode']}    ${TC_E2E_005['SicDescription']} 
     ...    ${TC_E2E_005['NAICSCode']}    ${TC_E2E_005['UnderwriterName']}    ${TC_E2E_005['UnderwriterEmail']} 
     ...    ${TC_E2E_005['UnderwrittingOffice']}     ${TC_E2E_005['OperationsName']}    ${TC_E2E_005['OperationsEmail']}   
     ...    ${TC_E2E_005['Channel']}    ${TC_E2E_005['ProducerName']}
    Verify updated datas in Issues Tab    @{expectedIssues}
    Verify updated datas in Issues Tab    @{expectedIssues}
    Click Finish Tab
    Verify and click the save and close button
    Switch to Documents
     @{expectedModification}    Create List    "${TC_E2E_005['SicCode']}"    "${TC_E2E_005['SicDescription']}"  
     ...    "${TC_E2E_005['NAICSCode']}"    "${TC_E2E_005['UnderwriterName']}"    "${TC_E2E_005['UnderwriterEmail']}"   
     ...    "${TC_E2E_005['UnderwrittingOffice']}"     "${TC_E2E_005['OperationsName']}"    "${TC_E2E_005['OperationsEmail']}"    "${TC_E2E_005['Channel']}"   
     ...    "${TC_E2E_005['ProducerName']}"    "${TC_E2E_005['ProducerCode']}"     "${TC_E2E_005['ProducerEmail']}"    "${TC_E2E_005['Covered']['Product']}"    "${TC_E2E_005['Covered']['ProductSegment']}" 
    Verify datas in UserModification file    @{expectedModification}
    Verify WorkFlow History is Empty For Draft stage
    Save Submission And verify popup
    Verify Submission updated
    Navigate To All Submissions page from submissions
    Select Submission using submission id    ${submission_id}     @{TC_E2E_005['SubmissionColumnNames']}    
    Verify Submission page is displayed
    Verify Sanction Screening Flagged is visible in the submission
    Verify Task Number in the submission    ${TC_E2E_005['taskNumber']}
    Verify and click the Task In Submission
    Verify the auto generated task details    ${TC_E2E_005['taskDetails']}
    Complete Task with the given reason    ${TC_E2E_005['reason']}
    Verify the task is completed and sanction label is appears as per the reason    ${TC_E2E_005['reason']}

TC_E2E_006
    [Tags]    E2E-Sanction Screening
    [Documentation]    End to End Testing for New Submission - In Draft Stage: Sanction Screening Flagged with "Confirmed – NO HIT"
    Create User If the User is not present    ${NewUser}
    Select Impersonate option from the actions    ${NewUser['email']}    ${NewUser['search_user']}
    Verify My Assignments Tab is displayed as a default tab
    ${submission_id}    Create New Submission    ${TC_E2E_006['FileName']}    @{TC_E2E_006['SubmissionColumnNames']}
    Select Submission using submission id     ${submission_id}    @{TC_E2E_006['SubmissionColumnNames']}
    Verify Submission page is displayed
    Click Edit Submission
    Click and verify Clearance tab
    Click Insured Tab
    Verify PDF Data in Insured Tab    @{TC_E2E_006['expectedPDFText']}
    Fill the data for issue fields    ${TC_E2E_006['SicCode']}    ${TC_E2E_006['SicDescription']}    ${TC_E2E_006['NAICSCode']}
    Verify User Mod is message for updated fields
    Click Processing Tab
    Fill the data for issue fields in processing    ${TC_E2E_006['UnderwriterName']}    ${TC_E2E_006['UnderwriterEmail']} 
     ...    ${TC_E2E_006['OperationsName']}    ${TC_E2E_006['OperationsEmail']}    ${TC_E2E_006['UnderwrittingOffice']}    ${TC_E2E_006['Channel']}
    Click Producer Tab
    Verify PDF Data in Producer Tab    @{TC_E2E_006['expectedTextInProducer']}
    Fill the data for issues field in Producer    ${TC_E2E_006['ProducerName']}      ${TC_E2E_006['ProducerEmail']}    ${TC_E2E_006['ProducerCode']}
    Click Coverage Tab
    Verify the Coverage data    ${TC_E2E_006['EffectiveDate']}     ${TC_E2E_006['ExpirationDate']}     ${TC_E2E_006['Product']}
   Fill the data for issues field in Coverage    ${TC_E2E_006['Covered']}
    Click Issues Tab
     @{expectedIssues}    Create List    ${TC_E2E_006['SicCode']}    ${TC_E2E_006['SicDescription']} 
     ...    ${TC_E2E_006['NAICSCode']}    ${TC_E2E_006['UnderwriterName']}    ${TC_E2E_006['UnderwriterEmail']} 
     ...    ${TC_E2E_006['UnderwrittingOffice']}     ${TC_E2E_006['OperationsName']}    ${TC_E2E_006['OperationsEmail']}   
     ...    ${TC_E2E_006['Channel']}    ${TC_E2E_006['ProducerName']}
    Verify updated datas in Issues Tab    @{expectedIssues}
    Click Finish Tab
    Verify and click the save and close button
    Switch to Documents
    @{expectedModification}    Create List    "${TC_E2E_006['SicCode']}"    "${TC_E2E_006['SicDescription']}"  
     ...    "${TC_E2E_006['NAICSCode']}"    "${TC_E2E_006['UnderwriterName']}"    "${TC_E2E_006['UnderwriterEmail']}"   
     ...    "${TC_E2E_006['UnderwrittingOffice']}"     "${TC_E2E_006['OperationsName']}"    "${TC_E2E_006['OperationsEmail']}"    "${TC_E2E_006['Channel']}"   
     ...    "${TC_E2E_006['ProducerName']}"    "${TC_E2E_006['ProducerCode']}"     "${TC_E2E_006['ProducerEmail']}"    "${TC_E2E_006['Covered']['Product']}"    "${TC_E2E_006['Covered']['ProductSegment']}" 
    Verify datas in UserModification file    @{expectedModification}
    Verify WorkFlow History is Empty For Draft stage
    Save Submission And verify popup
    Verify Submission updated
    Navigate To All Submissions page from submissions
    Select Submission using submission id    ${submission_id}    @{TC_E2E_006['SubmissionColumnNames']}
    Verify Submission page is displayed
    Verify Sanction Screening Flagged is visible in the submission
    Verify Task Number in the submission    ${TC_E2E_006['taskNumber']}
    Verify and click the Task In Submission
    Verify the auto generated task details    ${TC_E2E_006['taskDetails']}
    Complete Task with the given reason    ${TC_E2E_006['reason']}
    Verify the task is completed and sanction label is appears as per the reason    ${TC_E2E_006['reason']}
    Verify Sanction Screening Flagged is not visible

TC_E2E_007
    [Tags]    E2E- Without Sov    
    [Documentation]    End to End Testing for New Submission - (Cleared to Under Review Stage) with SOV Loss run"
    Create User If the User is not present    ${NewUser}
    Select Impersonate option from the actions    ${NewUser['email']}    ${NewUser['search_user']}
    Verify My Assignments Tab is displayed as a default tab
    Click All submissions option
    Select Submission using submission id    ${submission_id_1}    @{TC_E2E_007['SubmissionColumnNames']}
    Verify Submission page is displayed
    Advance Stage 2
    Verify Stage is updated in the submission    ${TC_E2E_007['stage']}
    Click Edit Submission
    Click Answers Tab
    Verify Answers Lists    ${TC_E2E_007['expectedQuestion']}
    Verify Company Website Link    ${TC_E2E_007['expectedTitle']}
    Verify Risk360 Card Pages Navigation    ${TC_E2E_007['Risk360_Card_Names']}    ${TC_E2E_007['Risk360_Card_Pages_Names']}
    Create New Task    ${TC_E2E_007['taskdata']}
    Verify the created task details    ${TC_E2E_007['taskDetails']}
    Create New Mail    ${TC_E2E_007['emailData']}
    Verify Email Sent Successfully
    Verify Sent Email    ${TC_E2E_007['emailVerify']}
    Upload SOV and Loss Run Documents    @{TC_E2E_007['FileName']}
    Wait for Upload to Complete
    Open uploaded SOV File   
    Verify datas are matching for the uploaded SOV file    ${TC_E2E_003['SOVFile']}
    ${length}    Get Length    ${TC_E2E_003['dropdownOptions']}
    Verify Properties datas for the given dropdown options    ${length}
    Verify Claims Data From Loss Run File
    # Verify Policies Data From Loss Run File
    Verify Analysis Data From Loss Run File    ${TC_E2E_007['CardName']}    ${TC_E2E_007['expectedAnalysisData']}    ${TC_E2E_007['expectedTableData']}
    # Verify Schema by downloading the json file
    Verify WorkFlow History    ${TC_E2E_007['expectedWorkFlowHistory']}
    Save Submission And verify popup
    Verify Submission updated in Stage 2
    Verify WorkFlow Options Advance Stage and Reject

TC_E2E_008
    [Tags]    E2E-With Sov
    [Documentation]    End to End Testing for New Submission - (Cleared to Under Review Stage) without SOV Loss run upload in Stage 2, since we have uploaded in Stage 1"
    Create User If the User is not present    ${NewUser}
    Select Impersonate option from the actions    ${NewUser['email']}    ${NewUser['search_user']}
    Verify My Assignments Tab is displayed as a default tab
    Click All submissions option
    Select Submission using submission id    ${submission_id_sov}    @{TC_E2E_008['SubmissionColumnNames']}
    Verify Submission page is displayed
    Advance Stage 2
    Verify Stage is updated in the submission    ${TC_E2E_008['stage']}
    Click Edit Submission
    Click Answers Tab
    Verify Answers Lists    ${TC_E2E_008['expectedQuestion']}
    Verify Company Website Link    ${TC_E2E_008['expectedTitle']}
    Verify Risk360 Card Pages Navigation    ${TC_E2E_008['Risk360_Card_Names']}    ${TC_E2E_008['Risk360_Card_Pages_Names']}
    Create New Task    ${TC_E2E_008['taskdata']}
    Verify the created task details    ${TC_E2E_008['taskDetails']}
    Create New Mail    ${TC_E2E_008['emailData']}
    Verify Email Sent Successfully
    Verify Sent Email    ${TC_E2E_008['emailVerify']}
    Open uploaded SOV File   
    Verify datas are matching for the uploaded SOV file    ${TC_E2E_003['SOVFile']}
    ${length}    Get Length    ${TC_E2E_003['dropdownOptions']}
    Verify Properties datas for the given dropdown options    ${length}
    Verify Claims Data From Loss Run File
    # Verify Policies Data From Loss Run File
    Verify Analysis Data From Loss Run File    ${TC_E2E_008['CardName']}    ${TC_E2E_008['expectedAnalysisData']}    ${TC_E2E_008['expectedTableData']}
    # Verify Schema by downloading the json file
    Verify WorkFlow History    ${TC_E2E_008['expectedWorkFlowHistory']}
    Save Submission And verify popup
    Verify Submission updated in Stage 2
    Verify WorkFlow Options Advance Stage and Reject

TC_E2E_009
    [Tags]    E2E-Reject
    [Documentation]    End to End Testing for New Submission - (Cleared to Under Review Stage) with Reject & Reactivate"
    Create User If the User is not present    ${NewUser}
    Select Impersonate option from the actions    ${NewUser['email']}    ${NewUser['search_user']}
    Verify My Assignments Tab is displayed as a default tab
    Click All submissions option
    Select Submission using submission id    ${submission_id_reject}    @{TC_E2E_009['SubmissionColumnNames']}
    Verify Submission page is displayed
    Advance Stage 2
    Verify Stage is updated in the submission    ${TC_E2E_009['stage']}
    Click Edit Submission
    Click Answers Tab
    Verify Answers Lists    ${TC_E2E_009['expectedQuestion']}
    Verify Company Website Link    ${TC_E2E_009['expectedTitle']}
    Verify Risk360 Card Pages Navigation    ${TC_E2E_009['Risk360_Card_Names']}    ${TC_E2E_009['Risk360_Card_Pages_Names']}
    Create New Task    ${TC_E2E_009['taskdata']}
    Verify the created task details    ${TC_E2E_009['taskDetails']}
    Create New Mail    ${TC_E2E_009['emailData']}
    Verify Email Sent Successfully
    Verify Sent Email    ${TC_E2E_009['emailVerify']}
    Upload SOV and Loss Run Documents    @{TC_E2E_009['FileName']}
    Wait for Upload to Complete
    Open uploaded SOV File   
    Verify datas are matching for the uploaded SOV file    ${TC_E2E_003['SOVFile']}
    ${length}    Get Length    ${TC_E2E_003['dropdownOptions']}
    Verify Properties datas for the given dropdown options    ${length}
    Verify Claims Data From Loss Run File
    # Verify Policies Data From Loss Run File
    Verify Analysis Data From Loss Run File    ${TC_E2E_009['CardName']}    ${TC_E2E_009['expectedAnalysisData']}    ${TC_E2E_009['expectedTableData']}
    # Verify Schema by downloading the json file
    Verify WorkFlow History    ${TC_E2E_009['expectedWorkFlowHistory']}
    Reject Submission and Verify the Tag name    ${TC_E2E_002['FailureReasons']}    ${TC_E2E_002['FailureDetails']}    ${TC_E2E_002['Action']}
    Reactive the Rejected Submission
    Save Submission And verify popup
    Verify Submission updated in Stage 2
    Verify WorkFlow Options Advance Stage and Reject

TC_E2E_010
    [Tags]    E2E-Email_Verification
    [Documentation]    End to End Testing for New Submission - With Mail Verifications
    ${submision_id}    Run Pre-requiste Steps for Stage 1
    Set Suite Variable    ${submission_id_email}    ${submision_id} 
    Advance Stage 2
    Verify Stage is updated in the submission    ${TC_E2E_010['stage']}
    Click Edit Submission
    Click Answers Tab
    Verify Answers Lists    ${TC_E2E_010['expectedQuestion']}
    Verify Risk360 Card Pages Navigation    ${TC_E2E_010['Risk360_Card_Names']}    ${TC_E2E_010['Risk360_Card_Pages_Names']}
    Create New Task    ${TC_E2E_010['taskdata']}
    Select Task Card     ${TC_E2E_010['taskdata']['taskName']}
    Verify the created task details    ${TC_E2E_010['taskDetails']}
    Create New Mail For Upload 40 MB File    ${TC_E2E_010['emailData_Upload_40_MB_File']}
    Verify Email Sent Successfully
    Verify Sent Email Data    ${TC_E2E_010['emailVerifyFor40Mb']}    Upload with <40mb file
    Create New Mail For Upload Multiple Files    ${TC_E2E_010['emailData_Upload_Multiple_Files']}
    Verify Email Sent Successfully
    Verify Sent Email Data    ${TC_E2E_010['emailVerifyForMultipleFiles']}    Upload with mulitiple file types
    Create New Mail For Upload Multiple Submission Assets    ${TC_E2E_010['emailData_Upload_Multiple_Submission_Assets']}
    Verify Email Sent Successfully
    Verify Sent Email Data    ${TC_E2E_010['emailVerifyMultipleAssets']}    Upload with muliple assets
    Upload SOV and Loss Run Documents    @{TC_E2E_010['FileName']}
    Wait for Upload to Complete
    Open uploaded SOV File   
    Verify datas are matching for the uploaded SOV file    ${TC_E2E_003['SOVFile']}
    ${length}    Get Length    ${TC_E2E_003['dropdownOptions']}
    Verify Properties datas for the given dropdown options    ${length}
    Verify Claims Data From Loss Run File
    # Verify Policies Data From Loss Run File
    Verify Analysis Data From Loss Run File    ${TC_E2E_010['CardName']}    ${TC_E2E_010['expectedAnalysisData']}    ${TC_E2E_010['expectedTableData']}
    # Verify Schema by downloading the json file
    Save Submission And verify popup
    Verify Submission updated in Stage 2
    Verify WorkFlow Options Advance Stage and Reject

TC_E2E_011
    [Tags]    E2E- Without Sov    
    [Documentation]    End to End Testing for New Submission - (Under Review stage + Child submission)  with SOV and LR upload"
    Create User If the User is not present    ${NewUser}
    Select Impersonate option from the actions    ${NewUser['email']}    ${NewUser['search_user']}
    Verify My Assignments Tab is displayed as a default tab
    Click All submissions option
    Select Submission using submission id    ${submission_id_1}    @{TC_E2E_011['SubmissionColumnNames']}
    Verify Submission page is displayed
    Advance Stage    ${TC_E2E_011['stageNo']}    
    Verify Stage is updated in the submission    ${TC_E2E_011['stage']}
    Click Edit Submission
    Click and verify Clearance tab
    Create Child Submission    ${TC_E2E_011['productName']}
    Wait For Processing Stage    ${TC_E2E_011['stageNo']}
    ${newSubmissionID}    Get New Submission ID After Child Submission
    Set Suite Variable    ${new_submission_id_1}   ${newSubmissionID}  
    Navigate To All Submissions page from submissions 
    Select Submission using submission id    ${submission_id_1}    @{TC_E2E_011['SubmissionColumnNames']}
    Wait For Processing Stage    ${TC_E2E_011['stageNo']}
    Verify Summary Menu is displayed
    Switch To Summary Tab    ${TC_E2E_011['SummaryHeader']}
    Verify Premium Amount    
    Verify Summary Table Data    ${TC_E2E_011['SummaryTableHeader']}    ${TC_E2E_011['SummaryTableData']}
    Click Answers Tab
    Click Edit Submission
    Verify Answers Lists    ${TC_E2E_011['expectedQuestion']}
    Verify Risk360 Card Pages Navigation    ${TC_E2E_011['Risk360_Card_Names']}    ${TC_E2E_011['Risk360_Card_Pages_Names']}
    Create New Task    ${TC_E2E_011['taskdata']}
    Verify the created task details    ${TC_E2E_011['taskDetails']}
    Create New Mail    ${TC_E2E_011['emailData']}
    Verify Email Sent Successfully
    Verify Sent Email    ${TC_E2E_011['emailVerify']}
    Upload SOV and Loss Run Documents    @{TC_E2E_011['FileName']}
    Wait for Upload to Complete for SOV and Loss Run    ${TC_E2E_011['stageNo']}
    Open uploaded SOV File   
    Verify datas are matching for the uploaded SOV file    ${TC_E2E_003['SOVFile']}
    ${length}    Get Length    ${TC_E2E_003['dropdownOptions']}
    Verify Properties datas for the given dropdown options    ${length}
    Verify Claims Data From Loss Run File
    # Verify Policies Data From Loss Run File
    Verify Analysis Data From Loss Run File    ${TC_E2E_011['CardName']}    ${TC_E2E_011['expectedAnalysisData']}    ${TC_E2E_011['expectedTableData']}
    # Verify Schema by downloading the json file
    Verify WorkFlow History    ${TC_E2E_011['expectedWorkFlowHistory']}
    Save Submission And verify popup
    Verify Submission updated in the Current Stage    ${TC_E2E_011['stageNo']}
    Verify WorkFlow Options Advance Stage and Reject

TC_E2E_012
    [Tags]    E2E-With Sov
    [Documentation]    End to End Testing for New Submission - (Under Review stage + Child submission)  without SOV and LR upload"
    Create User If the User is not present    ${NewUser}
    Select Impersonate option from the actions    ${NewUser['email']}    ${NewUser['search_user']}
    Verify My Assignments Tab is displayed as a default tab
    Click All submissions option
    Select Submission using submission id    ${submission_id_sov}    @{TC_E2E_012['SubmissionColumnNames']}
    Verify Submission page is displayed
    Advance Stage    ${TC_E2E_012['stageNo']}    
    Verify Stage is updated in the submission    ${TC_E2E_012['stage']}
    Click Edit Submission
    Click and verify Clearance tab
    Create Child Submission    ${TC_E2E_012['productName']}
    Wait For Processing Stage    ${TC_E2E_012['stageNo']}
    ${newSubmissionID}    Get New Submission ID After Child Submission
    Set Suite Variable    ${new_submission_id_sov}   ${newSubmissionID}  
    Navigate To All Submissions page from submissions 
    Select Submission using submission id    ${submission_id_sov}    @{TC_E2E_012['SubmissionColumnNames']}
    Wait For Processing Stage    ${TC_E2E_012['stageNo']}
    Verify Summary Menu is displayed
    Switch To Summary Tab    ${TC_E2E_012['SummaryHeader']}
    Verify Premium Amount    
    Verify Summary Table Data    ${TC_E2E_012['SummaryTableHeader']}    ${TC_E2E_012['SummaryTableData']}
    Click Edit Submission
    Click Answers Tab
    Verify Answers Lists    ${TC_E2E_012['expectedQuestion']}
    Verify Company Website Link    ${TC_E2E_012['expectedTitle']}
    Verify Risk360 Card Pages Navigation    ${TC_E2E_012['Risk360_Card_Names']}    ${TC_E2E_012['Risk360_Card_Pages_Names']}
    Create New Task    ${TC_E2E_012['taskdata']}
    Verify the created task details    ${TC_E2E_012['taskDetails']}
    Create New Mail    ${TC_E2E_012['emailData']}
    Verify Email Sent Successfully
    Verify Sent Email    ${TC_E2E_012['emailVerify']}
    Open uploaded SOV File   
    Verify datas are matching for the uploaded SOV file    ${TC_E2E_003['SOVFile']}
    ${length}    Get Length    ${TC_E2E_003['dropdownOptions']}
    Verify Properties datas for the given dropdown options    ${length}
    Verify Claims Data From Loss Run File
    # Verify Policies Data From Loss Run File
    Verify Analysis Data From Loss Run File    ${TC_E2E_012['CardName']}    ${TC_E2E_012['expectedAnalysisData']}    ${TC_E2E_012['expectedTableData']}
    # Verify Schema by downloading the json file
    Verify WorkFlow History    ${TC_E2E_012['expectedWorkFlowHistory']}
    Save Submission And verify popup
    Verify Submission updated in the Current Stage    ${TC_E2E_012['stageNo']}
    Verify WorkFlow Options Advance Stage and Reject

TC_E2E_013
    [Tags]    E2E-Reject
    [Documentation]    End to End Testing for New Submission - (Under Review stage + Child submission)  Reject and Reactivate Submission"
    Create User If the User is not present    ${NewUser}
    Select Impersonate option from the actions    ${NewUser['email']}    ${NewUser['search_user']}
    Verify My Assignments Tab is displayed as a default tab
    Click All submissions option
    Select Submission using submission id    ${submission_id_reject}    @{TC_E2E_013['SubmissionColumnNames']}
    Verify Submission page is displayed
    Advance Stage    ${TC_E2E_013['stageNo']}    
    Verify Stage is updated in the submission    ${TC_E2E_013['stage']}
    Click Edit Submission
    Click and verify Clearance tab
    Create Child Submission    ${TC_E2E_013['productName']}
    Wait For Processing Stage    ${TC_E2E_013['stageNo']}
    ${newSubmissionID}    Get New Submission ID After Child Submission
    Set Suite Variable    ${new_submission_id_reject}   ${newSubmissionID}  
    Navigate To All Submissions page from submissions 
    Select Submission using submission id    ${submission_id_reject}    @{TC_E2E_013['SubmissionColumnNames']}
    Wait For Processing Stage    ${TC_E2E_013['stageNo']}
    Verify Summary Menu is displayed
    Switch To Summary Tab    ${TC_E2E_013['SummaryHeader']}
    Verify Premium Amount    
    Verify Summary Table Data    ${TC_E2E_013['SummaryTableHeader']}    ${TC_E2E_013['SummaryTableData']}
    Click Answers Tab
    Click Edit Submission
    Verify Answers Lists    ${TC_E2E_013['expectedQuestion']}
    Verify Risk360 Card Pages Navigation    ${TC_E2E_013['Risk360_Card_Names']}    ${TC_E2E_013['Risk360_Card_Pages_Names']}
    Create New Task    ${TC_E2E_013['taskdata']}
    Verify the created task details    ${TC_E2E_013['taskDetails']}
    Create New Mail    ${TC_E2E_013['emailData']}
    Verify Email Sent Successfully
    Verify Sent Email    ${TC_E2E_013['emailVerify']}
    Upload SOV and Loss Run Documents    @{TC_E2E_013['FileName']}
    Wait for Upload to Complete for SOV and Loss Run    ${TC_E2E_013['stageNo']}
    Open uploaded SOV File   
    Verify datas are matching for the uploaded SOV file    ${TC_E2E_003['SOVFile']}
    ${length}    Get Length    ${TC_E2E_003['dropdownOptions']}
    Verify Properties datas for the given dropdown options    ${length}
    Verify Claims Data From Loss Run File
    # Verify Policies Data From Loss Run File
    Verify Analysis Data From Loss Run File    ${TC_E2E_013['CardName']}    ${TC_E2E_013['expectedAnalysisData']}    ${TC_E2E_013['expectedTableData']}
    # Verify Schema by downloading the json file
    Verify WorkFlow History    ${TC_E2E_013['expectedWorkFlowHistory']}
    Reject Submission and Verify the Tag name    ${TC_E2E_002['FailureReasons']}    ${TC_E2E_002['FailureDetails']}    ${TC_E2E_002['Action']}
    Reactive the Rejected Submission
    Save Submission And verify popup
    Verify Submission updated in the Current Stage    ${TC_E2E_013['stageNo']}
    Verify WorkFlow Options Advance Stage and Reject

TC_E2E_014
    [Tags]    E2E-Email_Verification
    [Documentation]    End to End Testing for New Submission - (Under Review stage + Child submission)  with Email Verifications"
    Create User If the User is not present    ${NewUser}
    Select Impersonate option from the actions    ${NewUser['email']}    ${NewUser['search_user']}
    Verify My Assignments Tab is displayed as a default tab
    Click All submissions option
    Select Submission using submission id    ${submission_id_email}    @{TC_E2E_014['SubmissionColumnNames']}
    Verify Submission page is displayed
    Advance Stage    ${TC_E2E_014['stageNo']}    
    Verify Stage is updated in the submission    ${TC_E2E_014['stage']}
    Click Edit Submission
    Click and verify Clearance tab
    Create Child Submission    ${TC_E2E_014['productName']}
    Wait For Processing Stage    ${TC_E2E_014['stageNo']}
    ${newSubmissionID}    Get New Submission ID After Child Submission
    Set Suite Variable    ${new_submission_id_email}   ${newSubmissionID}  
    Navigate To All Submissions page from submissions 
    Select Submission using submission id    ${submission_id_email}    @{TC_E2E_014['SubmissionColumnNames']}
    Wait For Processing Stage    ${TC_E2E_014['stageNo']}
    Verify Summary Menu is displayed
    Switch To Summary Tab    ${TC_E2E_014['SummaryHeader']}
    Verify Premium Amount    
    Verify Summary Table Data    ${TC_E2E_014['SummaryTableHeader']}    ${TC_E2E_014['SummaryTableData']}
    Click Answers Tab
    Click Edit Submission
    Verify Answers Lists    ${TC_E2E_011['expectedQuestion']}
    Verify Risk360 Card Pages Navigation    ${TC_E2E_011['Risk360_Card_Names']}    ${TC_E2E_014['Risk360_Card_Pages_Names']}
    Create New Task    ${TC_E2E_014['taskdata']}
    Verify the created task details    ${TC_E2E_014['taskDetails']}
    Create New Mail For Upload 40 MB File    ${TC_E2E_014['emailData_Upload_40_MB_File']}
    Verify Email Sent Successfully
    Verify Sent Email Data    ${TC_E2E_014['emailVerifyFor40Mb']}    Upload with <40mb file
    Create New Mail For Upload Multiple Files    ${TC_E2E_014['emailData_Upload_Multiple_Files']}
    Verify Email Sent Successfully
    Verify Sent Email Data    ${TC_E2E_014['emailVerifyForMultipleFiles']}    Upload with mulitiple file types
    Create New Mail For Upload Multiple Submission Assets    ${TC_E2E_014['emailData_Upload_Multiple_Submission_Assets']}
    Verify Email Sent Successfully
    Verify Sent Email Data    ${TC_E2E_014['emailVerifyMultipleAssets']}    Upload with muliple assets
    Upload SOV and Loss Run Documents    @{TC_E2E_014['FileName']}
    Wait for Upload to Complete for SOV and Loss Run    ${TC_E2E_014['stageNo']}
    Open uploaded SOV File   
    Verify datas are matching for the uploaded SOV file    ${TC_E2E_003['SOVFile']}
    ${length}    Get Length    ${TC_E2E_003['dropdownOptions']}
    Verify Properties datas for the given dropdown options    ${length}
    Verify Claims Data From Loss Run File
    # Verify Policies Data From Loss Run File
    Verify Analysis Data From Loss Run File    ${TC_E2E_014['CardName']}    ${TC_E2E_014['expectedAnalysisData']}    ${TC_E2E_014['expectedTableData']}
    # Verify Schema by downloading the json file
    Verify WorkFlow History    ${TC_E2E_011['expectedWorkFlowHistory']}
    Save Submission And verify popup
    Verify Submission updated in the Current Stage    ${TC_E2E_014['stageNo']}
    Verify WorkFlow Options Advance Stage and Reject

TC_E2E_015
    [Tags]       E2E-Referral
    [Documentation]    End to End Testing for New Submission - (Under Review stage + Child submission)  with Referral"
    ${submission}    Run Pre-requiste Steps for Stage 1 & 2 
    Advance Stage    ${TC_E2E_015['stageNo']}    
    Verify Stage is updated in the submission    ${TC_E2E_015['stage']}
    Click Edit Submission
    Click and verify Clearance tab
    Create Child Submission    ${TC_E2E_015['productName']}
    Wait For Processing Stage    ${TC_E2E_015['stageNo']}
    Navigate To All Submissions page from submissions 
    Select Submission using submission id    ${submission}    @{TC_E2E_015['SubmissionColumnNames']}
    Wait For Processing Stage    ${TC_E2E_015['stageNo']}
    Verify Summary Menu is displayed
    Switch To Summary Tab    ${TC_E2E_015['SummaryHeader']}
    Verify Premium Amount   
    Verify Summary Table Data    ${TC_E2E_015['SummaryTableHeader']}    ${TC_E2E_015['SummaryTableData']}
    Click Answers Tab
    Click Edit Submission
    Verify Answers Lists    ${TC_E2E_015['expectedQuestion']}
    Verify Risk360 Card Pages Navigation    ${TC_E2E_015['Risk360_Card_Names']}    ${TC_E2E_015['Risk360_Card_Pages_Names']}
    Create New Task    ${TC_E2E_015['taskdata']}
    Verify the created task details    ${TC_E2E_015['taskDetails']}
    Create New Mail    ${TC_E2E_015['emailData']}
    Verify Email Sent Successfully
    Verify Sent Email    ${TC_E2E_015['emailVerify']}
    Upload SOV and Loss Run Documents    @{TC_E2E_015['FileName']}
    Wait for Upload to Complete for SOV and Loss Run    ${TC_E2E_015['stageNo']}
    Open uploaded SOV File   
    Verify datas are matching for the uploaded SOV file    ${TC_E2E_003['SOVFile']}
    ${length}    Get Length    ${TC_E2E_003['dropdownOptions']}
    Verify Properties datas for the given dropdown options    ${length}
    Verify Claims Data From Loss Run File
    # Verify Policies Data From Loss Run File
    Verify Analysis Data From Loss Run File    ${TC_E2E_015['CardName']}    ${TC_E2E_015['expectedAnalysisData']}    ${TC_E2E_015['expectedTableData']}
    # Verify Schema by downloading the json file
    Verify WorkFlow History    ${TC_E2E_015['expectedWorkFlowHistory']}
    Save Submission And verify popup
    Verify Submission updated in the Current Stage    ${TC_E2E_015['stageNo']}
    Verify WorkFlow Options Advance Stage and Reject
    Verify Referral Button 
    Create New Refer Submission    ${TC_E2E_015['Refer']}
    Verify the Refer Submission data    ${TC_E2E_015['Refer']['expectedText']}    
    Verify Referral Pending

TC_E2E_016
    [Tags]    E2E-Lost Submission   
    [Documentation]    End to End Testing for New Submission - (Under Review stage + Child submission)  with Lost"
    ${submission}    Run Pre-requiste Steps for Stage 1 & 2 
    Advance Stage    ${TC_E2E_016['stageNo']}    
    Verify Stage is updated in the submission    ${TC_E2E_016['stage']}
    Click Edit Submission
    Click and verify Clearance tab
    Create Child Submission    ${TC_E2E_016['productName']}
    Wait For Processing Stage    ${TC_E2E_016['stageNo']}
    Navigate To All Submissions page from submissions 
    Select Submission using submission id    ${submission}    @{TC_E2E_016['SubmissionColumnNames']}
    Wait For Processing Stage    ${TC_E2E_016['stageNo']}
    Verify Summary Menu is displayed
    Switch To Summary Tab    ${TC_E2E_016['SummaryHeader']}
    Verify Premium Amount
    Verify Summary Table Data    ${TC_E2E_016['SummaryTableHeader']}    ${TC_E2E_016['SummaryTableData']}
    Click Answers Tab
    Click Edit Submission
    Verify Answers Lists    ${TC_E2E_016['expectedQuestion']}
    Verify Risk360 Card Pages Navigation    ${TC_E2E_016['Risk360_Card_Names']}    ${TC_E2E_016['Risk360_Card_Pages_Names']}
    Create New Task    ${TC_E2E_016['taskdata']}
    Verify the created task details    ${TC_E2E_016['taskDetails']}
    Create New Mail    ${TC_E2E_016['emailData']}
    Verify Email Sent Successfully
    Verify Sent Email    ${TC_E2E_016['emailVerify']}
    Upload SOV and Loss Run Documents    @{TC_E2E_016['FileName']}
    Wait for Upload to Complete for SOV and Loss Run    ${TC_E2E_016['stageNo']}
    Open uploaded SOV File   
    Verify datas are matching for the uploaded SOV file    ${TC_E2E_003['SOVFile']}
    ${length}    Get Length    ${TC_E2E_003['dropdownOptions']}
    Verify Properties datas for the given dropdown options    ${length}
    Verify Claims Data From Loss Run File
    # Verify Policies Data From Loss Run File
    Verify Analysis Data From Loss Run File    ${TC_E2E_016['CardName']}    ${TC_E2E_016['expectedAnalysisData']}    ${TC_E2E_016['expectedTableData']}
    # Verify Schema by downloading the json file
    Verify WorkFlow History    ${TC_E2E_016['expectedWorkFlowHistory']}
    Save Submission And verify popup
    Verify Submission updated in the Current Stage    ${TC_E2E_016['stageNo']}
    Verify WorkFlow Options Advance Stage and Reject
    Lost Submission    ${TC_E2E_016['lost']}
    Verify lost Tagname
    Reactive the Rejected Submission

TC_E2E_017
    [Tags]    E2E- Without Sov    
    [Documentation]    End to End Testing for New Submission - (Quoted Stage)  with SOV and LR upload"
    Create User If the User is not present    ${NewUser}
    Select Impersonate option from the actions    ${NewUser['email']}    ${NewUser['search_user']}
    Verify My Assignments Tab is displayed as a default tab
    Click All submissions option
    Select Submission using submission id    ${submission_id_1}    @{TC_E2E_017['SubmissionColumnNames']}
    Verify Submission page is displayed
    Advance Stage    ${TC_E2E_017['stageNo']}
    Verify Stage is updated in the submission    ${TC_E2E_017['stage']}
    Click Edit Submission
    Verify Summary Menu is displayed
    Switch To Summary Tab    ${TC_E2E_017['SummaryHeader']}
    Verify Policy Information In Summary Tab    ${TC_E2E_017['PolicyInfo']}   
    Verify Summary Table Data    ${TC_E2E_017['SummaryTableHeader']}    ${TC_E2E_017['SummaryTableData']}
    Click Answers Tab
    Verify Answers Lists    ${TC_E2E_017['expectedQuestion']}
    Verify Risk360 Card Pages Navigation    ${TC_E2E_017['Risk360_Card_Names']}    ${TC_E2E_017['Risk360_Card_Pages_Names']}
    Create New Task    ${TC_E2E_017['taskdata']}
    Verify the created task details    ${TC_E2E_017['taskDetails']}
    Create New Mail    ${TC_E2E_017['emailData']}
    Verify Email Sent Successfully
    Verify Sent Email    ${TC_E2E_017['emailVerify']}
    Upload SOV and Loss Run Documents    @{TC_E2E_017['FileName']}
    Wait for Upload to Complete for SOV and Loss Run    ${TC_E2E_017['stageNo']}
    Open uploaded SOV File   
    Verify datas are matching for the uploaded SOV file    ${TC_E2E_003['SOVFile']}
    ${length}    Get Length    ${TC_E2E_003['dropdownOptions']}
    Verify Properties datas for the given dropdown options    ${length}
    Verify Claims Data From Loss Run File
    # Verify Policies Data From Loss Run File
    Verify Analysis Data From Loss Run File    ${TC_E2E_017['CardName']}    ${TC_E2E_017['expectedAnalysisData']}    ${TC_E2E_017['expectedTableData']}
    # Verify Schema by downloading the json file
    Verify WorkFlow History    ${TC_E2E_017['expectedWorkFlowHistory']}
    Save Submission And verify popup
    Verify Submission updated in the Current Stage    ${TC_E2E_017['stageNo']}

TC_E2E_018
    [Tags]    E2E-With Sov    
    [Documentation]    End to End Testing for New Submission - (Quoted stage)  with SOV and LR upload"
    Create User If the User is not present    ${NewUser}
    Select Impersonate option from the actions    ${NewUser['email']}    ${NewUser['search_user']}
    Verify My Assignments Tab is displayed as a default tab
    Click All submissions option
    Select Submission using submission id    ${submission_id_1}    @{TC_E2E_018['SubmissionColumnNames']}
    Verify Submission page is displayed
    Advance Stage    ${TC_E2E_018['stageNo']}
    Verify Stage is updated in the submission    ${TC_E2E_018['stage']}
    Click Edit Submission
    Verify Summary Menu is displayed
    Switch To Summary Tab    ${TC_E2E_018['SummaryHeader']}
    Verify Policy Information In Summary Tab    ${TC_E2E_018['PolicyInfo']}   
    Verify Summary Table Data    ${TC_E2E_018['SummaryTableHeader']}    ${TC_E2E_018['SummaryTableData']}
    Click Answers Tab
    Verify Answers Lists    ${TC_E2E_018['expectedQuestion']}
    Verify Risk360 Card Pages Navigation    ${TC_E2E_018['Risk360_Card_Names']}    ${TC_E2E_018['Risk360_Card_Pages_Names']}
    Create New Task    ${TC_E2E_018['taskdata']}
    Verify the created task details    ${TC_E2E_018['taskDetails']}
    Create New Mail    ${TC_E2E_018['emailData']}
    Verify Email Sent Successfully
    Verify Sent Email    ${TC_E2E_018['emailVerify']}
    Open uploaded SOV File   
    Verify datas are matching for the uploaded SOV file    ${TC_E2E_003['SOVFile']}
    ${length}    Get Length    ${TC_E2E_003['dropdownOptions']}
    Verify Properties datas for the given dropdown options    ${length}
    Verify Claims Data From Loss Run File
    # Verify Policies Data From Loss Run File
    Verify Analysis Data From Loss Run File    ${TC_E2E_018['CardName']}    ${TC_E2E_018['expectedAnalysisData']}    ${TC_E2E_018['expectedTableData']}
    # Verify Schema by downloading the json file
    Verify WorkFlow History    ${TC_E2E_018['expectedWorkFlowHistory']}
    Save Submission And verify popup
    Verify Submission updated in the Current Stage    ${TC_E2E_018['stageNo']}

TC_E2E_019
    [Tags]    E2E-Email_Verification   
    [Documentation]    End to End Testing for New Submission - (Quoted stage)  Email Verifications"
    Create User If the User is not present    ${NewUser}
    Select Impersonate option from the actions    ${NewUser['email']}    ${NewUser['search_user']}
    Verify My Assignments Tab is displayed as a default tab
    Click All submissions option
    Select Submission using submission id    ${submission_id_email}    @{TC_E2E_019['SubmissionColumnNames']}
    Verify Submission page is displayed
    Advance Stage    ${TC_E2E_019['stageNo']}
    Verify Stage is updated in the submission    ${TC_E2E_019['stage']}
    Click Edit Submission
    Verify Summary Menu is displayed
    Switch To Summary Tab    ${TC_E2E_019['SummaryHeader']}
    Verify Policy Information In Summary Tab    ${TC_E2E_019['PolicyInfo']}   
    Verify Summary Table Data    ${TC_E2E_019['SummaryTableHeader']}    ${TC_E2E_019['SummaryTableData']}
    Click Answers Tab
    Verify Answers Lists    ${TC_E2E_019['expectedQuestion']}
    Verify Risk360 Card Pages Navigation    ${TC_E2E_019['Risk360_Card_Names']}    ${TC_E2E_019['Risk360_Card_Pages_Names']}
    Create New Task    ${TC_E2E_019['taskdata']}
    Verify the created task details    ${TC_E2E_019['taskDetails']}
      Create New Mail For Upload 40 MB File    ${TC_E2E_019['emailData_Upload_40_MB_File']}
    Verify Email Sent Successfully
    Verify Sent Email Data    ${TC_E2E_019['emailVerifyFor40Mb']}    Upload with <40mb file
    Create New Mail For Upload Multiple Files    ${TC_E2E_019['emailData_Upload_Multiple_Files']}
    Verify Email Sent Successfully
    Verify Sent Email Data    ${TC_E2E_019['emailVerifyForMultipleFiles']}    Upload with mulitiple file types
    Create New Mail For Upload Multiple Submission Assets    ${TC_E2E_019['emailData_Upload_Multiple_Submission_Assets']}
    Verify Email Sent Successfully
    Verify Sent Email Data    ${TC_E2E_019['emailVerifyMultipleAssets']}    Upload with muliple assets
    Upload SOV and Loss Run Documents    @{TC_E2E_019['FileName']}
    Wait for Upload to Complete for SOV and Loss Run    ${TC_E2E_019['stageNo']}
    Open uploaded SOV File   
    Verify datas are matching for the uploaded SOV file    ${TC_E2E_003['SOVFile']}
    ${length}    Get Length    ${TC_E2E_003['dropdownOptions']}
    Verify Properties datas for the given dropdown options    ${length}
    Verify Claims Data From Loss Run File
    # Verify Policies Data From Loss Run File
    Verify Analysis Data From Loss Run File    ${TC_E2E_019['CardName']}    ${TC_E2E_019['expectedAnalysisData']}    ${TC_E2E_019['expectedTableData']}
    # Verify Schema by downloading the json file
    Verify WorkFlow History    ${TC_E2E_019['expectedWorkFlowHistory']}
    Save Submission And verify popup
    Verify Submission updated in the Current Stage    ${TC_E2E_019['stageNo']}

TC_E2E_020  
    [Tags]    E2E-Referral
    [Documentation]    End to End Testing for New Submission - (Quoted stage)  with Referral Submission"
    ${submission_id}    Run Pre-requiste for Step 1 2 & 3
    Advance Stage    ${TC_E2E_020['stageNo']}
    Verify Stage is updated in the submission    ${TC_E2E_020['stage']}
    Verify Summary Menu is displayed
    Switch To Summary Tab    ${TC_E2E_020['SummaryHeader']}
    Verify Policy Information In Summary Tab    ${TC_E2E_020['PolicyInfo']}   
    Verify Summary Table Data    ${TC_E2E_020['SummaryTableHeader']}    ${TC_E2E_020['SummaryTableData']}
    Click Answers Tab
    Click Edit Submission
    Verify Answers Lists    ${TC_E2E_020['expectedQuestion']}
    Verify Risk360 Card Pages Navigation    ${TC_E2E_020['Risk360_Card_Names']}    ${TC_E2E_020['Risk360_Card_Pages_Names']}
    Create New Task    ${TC_E2E_020['taskdata']}
    Verify the created task details    ${TC_E2E_020['taskDetails']}
    Create New Mail    ${TC_E2E_020['emailData']}
    Verify Email Sent Successfully
    Verify Sent Email    ${TC_E2E_020['emailVerify']}
    Upload SOV and Loss Run Documents    @{TC_E2E_020['FileName']}
    Wait for Upload to Complete for SOV and Loss Run    ${TC_E2E_020['stageNo']}
    Open uploaded SOV File   
    Verify datas are matching for the uploaded SOV file    ${TC_E2E_003['SOVFile']}
    ${length}    Get Length    ${TC_E2E_003['dropdownOptions']}
    Verify Properties datas for the given dropdown options    ${length}
    Verify Claims Data From Loss Run File
    # Verify Policies Data From Loss Run File
    Verify Analysis Data From Loss Run File    ${TC_E2E_020['CardName']}    ${TC_E2E_020['expectedAnalysisData']}    ${TC_E2E_020['expectedTableData']}
    # Verify Schema by downloading the json file
    Verify WorkFlow History    ${TC_E2E_020['expectedWorkFlowHistory']}
    Save Submission And verify popup
    Verify Submission updated in the Current Stage    ${TC_E2E_020['stageNo']}
    Verify Referral Button 
    Create New Refer Submission    ${TC_E2E_020['Refer']}
    Verify the Refer Submission data    ${TC_E2E_020['Refer']['expectedText']}    
    Verify Referral Pending

TC_E2E_021  
    [Tags]    E2E-Lost Submission
    [Documentation]    End to End Testing for New Submission - (Quoted stage)  with Lost Submission"
    ${submission_id}    Run Pre-requiste for Step 1 2 & 3
    Advance Stage    ${TC_E2E_021['stageNo']}
    Verify Stage is updated in the submission    ${TC_E2E_021['stage']}
    Verify Summary Menu is displayed
    Switch To Summary Tab    ${TC_E2E_021['SummaryHeader']}
    Verify Policy Information In Summary Tab    ${TC_E2E_021['PolicyInfo']}   
    Verify Summary Table Data    ${TC_E2E_021['SummaryTableHeader']}    ${TC_E2E_021['SummaryTableData']}
    Click Answers Tab
    Click Edit Submission
    Verify Answers Lists    ${TC_E2E_021['expectedQuestion']}
    Verify Risk360 Card Pages Navigation    ${TC_E2E_021['Risk360_Card_Names']}    ${TC_E2E_021['Risk360_Card_Pages_Names']}
    Create New Task    ${TC_E2E_021['taskdata']}
    Verify the created task details    ${TC_E2E_021['taskDetails']}
    Create New Mail    ${TC_E2E_021['emailData']}
    Verify Email Sent Successfully
    Verify Sent Email    ${TC_E2E_021['emailVerify']}
    Upload SOV and Loss Run Documents    @{TC_E2E_021['FileName']}
    Wait for Upload to Complete for SOV and Loss Run    ${TC_E2E_021['stageNo']}
    Open uploaded SOV File   
    Verify datas are matching for the uploaded SOV file    ${TC_E2E_003['SOVFile']}
    ${length}    Get Length    ${TC_E2E_003['dropdownOptions']}
    Verify Properties datas for the given dropdown options    ${length}
    Verify Claims Data From Loss Run File
    # Verify Policies Data From Loss Run File
    Verify Analysis Data From Loss Run File    ${TC_E2E_021['CardName']}    ${TC_E2E_021['expectedAnalysisData']}    ${TC_E2E_021['expectedTableData']}
    # Verify Schema by downloading the json file
    Verify WorkFlow History    ${TC_E2E_021['expectedWorkFlowHistory']}
    Save Submission And verify popup
    Verify Submission updated in the Current Stage    ${TC_E2E_021['stageNo']}
    Lost Submission    ${TC_E2E_021['lost']}
    Verify lost Tagname

TC_E2E_022  
    [Tags]    E2E-Not Taken
    [Documentation]    End to End Testing for New Submission - (Quoted stage)  with Not Taken"
    ${submission_id}    Run Pre-requiste for Step 1 2 & 3
    Advance Stage    ${TC_E2E_022['stageNo']}
    Verify Stage is updated in the submission    ${TC_E2E_022['stage']}
    Verify Summary Menu is displayed
    Switch To Summary Tab    ${TC_E2E_022['SummaryHeader']}
    Verify Policy Information In Summary Tab    ${TC_E2E_022['PolicyInfo']}   
    Verify Summary Table Data    ${TC_E2E_022['SummaryTableHeader']}    ${TC_E2E_022['SummaryTableData']}
    Click Answers Tab
    Click Edit Submission
    Verify Answers Lists    ${TC_E2E_022['expectedQuestion']}
    Verify Risk360 Card Pages Navigation    ${TC_E2E_022['Risk360_Card_Names']}    ${TC_E2E_022['Risk360_Card_Pages_Names']}
    Create New Task    ${TC_E2E_022['taskdata']}
    Verify the created task details    ${TC_E2E_022['taskDetails']}
    Create New Mail    ${TC_E2E_022['emailData']}
    Verify Email Sent Successfully
    Verify Sent Email    ${TC_E2E_022['emailVerify']}
    Upload SOV and Loss Run Documents    @{TC_E2E_022['FileName']}
    Wait for Upload to Complete for SOV and Loss Run    ${TC_E2E_022['stageNo']}
    Open uploaded SOV File   
    Verify datas are matching for the uploaded SOV file    ${TC_E2E_022['SOVFile']}
    ${length}    Get Length    ${TC_E2E_003['dropdownOptions']}
    Verify Properties datas for the given dropdown options    ${length}
    Verify Claims Data From Loss Run File
    # Verify Policies Data From Loss Run File
    Verify Analysis Data From Loss Run File    ${TC_E2E_022['CardName']}    ${TC_E2E_022['expectedAnalysisData']}    ${TC_E2E_022['expectedTableData']}
    # Verify Schema by downloading the json file
    Verify WorkFlow History    ${TC_E2E_022['expectedWorkFlowHistory']}
    Save Submission And verify popup
    Verify Submission updated in the Current Stage    ${TC_E2E_022['stageNo']}
    Not Taken and Verify the Tag name    ${TC_E2E_022['NotTakenReasons']}    ${TC_E2E_022['NotTakenDetails']}    ${TC_E2E_022['Action']}

*** Keywords ***
Run Pre-requiste Steps for Stage 1
    Create User If the User is not present    ${NewUser}
    Create User If the User is not present    ${ReferralUser}
    Select Impersonate option from the actions    ${NewUser['email']}    ${NewUser['search_user']}
    Verify My Assignments Tab is displayed as a default tab
    ${submission_id}    Create New Submission    ${TC_E2E_001['FileName']}    @{TC_E2E_001['SubmissionColumnNames']}
    Select Submission using submission id    ${submission_id}    @{TC_E2E_001['SubmissionColumnNames']}
    Verify Submission page is displayed
    Click Edit Submission
    Click and verify Clearance tab
    Click Insured Tab
    Fill the data for issue fields    ${TC_E2E_001['SicCode']}    ${TC_E2E_001['SicDescription']}    ${TC_E2E_001['NAICSCode']}
    Click Processing Tab
    Fill the data for issue fields in processing    ${TC_E2E_001['UnderwriterName']}    ${TC_E2E_001['UnderwriterEmail']}    ${TC_E2E_001['OperationsName']}        ${TC_E2E_001['OperationsEmail']}    ${TC_E2E_001['UnderwrittingOffice']}    ${TC_E2E_001['Channel']}
    Click Producer Tab
    Fill the data for issues field in Producer    ${TC_E2E_001['ProducerName']}      ${TC_E2E_001['ProducerEmail']}  
    Click Coverage Tab
    Fill the data for issues field in Coverage    ${TC_E2E_001['Covered']} 
    Click Finish Tab
    Verify and click the save and close button
    Save Submission And verify popup
    Verify Submission updated
    RETURN    ${submission_id}
Run Pre-requiste Steps for Stage 1 & 2
    Create User If the User is not present    ${NewUser}
    Create User If the User is not present    ${ReferralUser}
    Select Impersonate option from the actions    ${NewUser['email']}    ${NewUser['search_user']}
    Verify My Assignments Tab is displayed as a default tab
    ${submission_id}    Create New Submission    ${TC_E2E_001['FileName']}    @{TC_E2E_001['SubmissionColumnNames']}
    Select Submission using submission id    ${submission_id}    @{TC_E2E_001['SubmissionColumnNames']}
    Verify Submission page is displayed
    Click Edit Submission
    Click and verify Clearance tab
    Click Insured Tab
    Fill the data for issue fields    ${TC_E2E_001['SicCode']}    ${TC_E2E_001['SicDescription']}    ${TC_E2E_001['NAICSCode']}
    Click Processing Tab
    Fill the data for issue fields in processing    ${TC_E2E_001['UnderwriterName']}    ${TC_E2E_001['UnderwriterEmail']}    ${TC_E2E_001['OperationsName']}        ${TC_E2E_001['OperationsEmail']}    ${TC_E2E_001['UnderwrittingOffice']}    ${TC_E2E_001['Channel']}
    Click Producer Tab
    Fill the data for issues field in Producer    ${TC_E2E_001['ProducerName']}      ${TC_E2E_001['ProducerEmail']}  
    Click Coverage Tab
    Fill the data for issues field in Coverage    ${TC_E2E_001['Covered']} 
    Click Finish Tab
    Verify and click the save and close button
    Save Submission And verify popup
    Verify Submission updated
    Advance Stage 2
    Verify Stage is updated in the submission    ${TC_E2E_007['stage']}
    Click Edit Submission
    Save Submission And verify popup
    Verify Submission updated in Stage 2
    RETURN    ${submission_id}

Run Pre-requiste for Step 1 2 & 3
    ${submission_id}    Run Pre-requiste Steps for Stage 1 & 2
    Advance Stage    ${TC_E2E_011['stageNo']}    
    Verify Stage is updated in the submission    ${TC_E2E_011['stage']}
    Click Edit Submission
    Click and verify Clearance tab
    Create Child Submission    ${TC_E2E_011['productName']}
    Wait For Processing Stage    ${TC_E2E_011['stageNo']} 
    Navigate To All Submissions page from submissions 
    Select Submission using submission id    ${submission_id}    @{TC_E2E_011['SubmissionColumnNames']}
    Wait For Processing Stage    ${TC_E2E_011['stageNo']}
    Click Answers Tab
    Click Edit Submission
    Save Submission And verify popup
    Verify Submission updated in the Current Stage    ${TC_E2E_011['stageNo']}
    RETURN    ${submission_id}




