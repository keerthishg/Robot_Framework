*** Settings ***
Resource     ../../utils/common_keywords.robot
Variables     ../locators/documents_locators.py

*** Variables ***
${path}             ${CURDIR}/../../uploads/
${DownloadPath}     ${CURDIR}/../../downloads/
${testDataPath}     ${CURDIR}/../../testdata/
${ActualClaimsFileName}     ActualClaims.xlsx
${ExpectedClaimsFileName}     ExpectedClaims.xlsx
${ActualPoliciesFileName}     ActualPolicies.csv
${ExpectedPoliciesFileName}     ExpectedPolicies.csv
${ActualSchemaFileName}     ActualSchema.json
${ExpectedSchemaFileName}     ExpectedSchema.json

*** Keywords ***
Upload SOV and Loss Run Documents
    [Documentation]    Uploads multiple documents (like SOV and Loss Run) to the submission.
    ...
    ...    *Arguments:*
    ...    - `@{FileName}`: A list of file names to be uploaded from the `uploads` directory.
    [Arguments]    @{FileName}
    Switch to Documents
    FOR    ${file}    IN    @{FileName}
            ${AbsolutePath}=    Normalize Path    ${path}${file}
            Upload File By Selector    ${UploadFile}    ${AbsolutePath}
            Sleep    2s
    END
    Wait For Elements State    ${UploadButton}    visible
    Click    ${UploadButton}

Wait for Upload to Complete
    [Documentation]    Waits for the document upload and processing to complete.
    ...    It monitors several processing indicators to ensure all background tasks are finished.
    Wait For Elements State    ${processingStage2}    visible    timeout=30s
    Wait For Elements State    ${processingStage2}    hidden    timeout=600s
    Wait For Elements State    ${LossRunProcessing}    detached    timeout=600s
    Wait For Elements State   ${LossRunFile}    visible    timeout=120s

Verify Claims Data From Loss Run File
    [Documentation]    Downloads the claims data (as an Excel file) extracted from the Loss Run document and compares it with an expected data file.
    ...    It ignores certain columns that may contain dynamic data (like row IDs or coordinates).
    Switch To Documents
    Scroll To Element    ${LossRunFile}
    Get Element States    ${LossRunFile}    validate    enabled    'LossRunFile should be enabled.'
    Click    ${LossRunFile}
    Wait For Elements State    ${Claims}    visible
    Click    ${Claims}
    Wait For Elements State    ${DownloadDropdown}    visible
    Click    ${DownloadDropdown}
    Wait For Elements State    ${DownloadData}    visible
    ${promise}    Promise To Wait For Download    ${DownloadPath}${ActualClaimsFileName}
    Click    ${DownloadData}
    ${fileObject}    Wait For     ${promise}
    File Should Exist    ${fileObject}[saveAs]
    ${cols_to_ignore}=    Create List    row_id    x1    x2    y1    y2
    Compare Excel Files    ${testDataPath}${ExpectedClaimsFileName}    ${DownloadPath}${ActualClaimsFileName}    ignore_columns=${cols_to_ignore}

Verify Policies Data From Loss Run File
    [Documentation]    Downloads the policies data (as a CSV file) from the Loss Run document and compares it with an expected data file.
    Switch To Documents
    Scroll To Element    ${LossRunFile}
    Get Element States    ${LossRunFile}    validate    enabled    'LossRunFile should be enabled.'
    Click    ${LossRunFile}
    Wait For Elements State    ${Policies}    visible
    Click    ${Policies}
    Wait For Elements State    ${DownloadDropdown}    visible
    Click    ${DownloadDropdown}
    Wait For Elements State    ${DownloadData}    visible
    ${promise}    Promise To Wait For Download    ${DownloadPath}${ActualPoliciesFileName}
    Click    ${DownloadData}
    ${fileObject}    Wait For     ${promise}
    File Should Exist    ${fileObject}[saveAs]
    Compare Excel Files    ${testDataPath}${ExpectedPoliciesFileName}    ${DownloadPath}${ActualPoliciesFileName}

Verify Analysis Data From Loss Run File
    [Documentation]    Verifies the data displayed in the 'Analysis' section for a Loss Run file.
    ...    It compares both the summary card data and the data in the main table with expected values.
    ...
    ...    *Arguments:*
    ...    - `@{CardName}`: A list of labels for the summary cards to verify.
    ...    - `@{expectedCardData}`: A list of expected string values for the summary cards.
    ...    - `@{expectedTableData}`: A list of expected string values for the data in the analysis table.
    [Arguments]    ${CardName}    ${expectedCardData}    ${expectedTableData}
    Wait For Elements State    ${Analysis}    visible
    ${actualAnalysisData}    Create List    
    Click    ${Analysis}
    FOR    ${data}    IN    @{CardName}
        ${locator}    Catenate    SEPARATOR=    ${CardDatas1}    ${data}    ${CardDatas2}
        Wait For Elements State    ${locator}    visible
        ${actualData}    Get Text    ${locator}
        ${trimData}    Strip String    ${actualData}
        Append To List    ${actualAnalysisData}    ${trimData}
    END
    Should Be Equal    ${actualAnalysisData}    ${expectedCardData}
    ${tableData}    Get Elements    ${AnalysisTableData}
    ${tableDatas}    Create List
    FOR    ${data_value}    IN    @{tableData}
        ${text}    Get Text    ${data_value}
        ${trimmedData}    Strip String    ${text}
        Append To List     ${tableDatas}    ${trimmedData}
    END
    Should Be Equal    ${tableDatas}    ${expectedTableData}

Verify Schema by downloading the json file
    [Documentation]    Downloads the submission schema as a JSON file and compares it with an expected schema file.
    ...    This is used to validate the data structure of the submission.
    Switch To Documents
    Scroll To Element    ${DownloadSchema}
    Get Element States    ${DownloadSchema}    validate    enabled    'DownloadSchema should be enabled.'
    Click    ${DownloadSchema}
    ${promise}    Promise To Wait For Download    ${DownloadPath}${ActualSchemaFileName}
    Click    ${DownloadSchema}
    ${fileObject}    Wait For     ${promise}
    File Should Exist    ${fileObject}[saveAs]
    Compare Json Files    ${testDataPath}${ExpectedSchemaFileName}    ${DownloadPath}${ActualSchemaFileName}

Verify WorkFlow History
    [Documentation]    Verifies that the workflow history log contains a set of expected events or entries.
    ...    It reads the entire history table and checks for the presence of each expected value. It skips date validation.
    ...
    ...    *Arguments:*
    ...    - `@{expectedList}`: A list of strings that are expected to be found in the workflow history table.
    [Arguments]    ${expectedList}
    Switch to Documents
    Click    ${WorkFLow_History}
    Sleep    3s
    ${tableRows}    Get Element Count   //tbody//tr
    Log    ${tableRows}
    @{actualText}    Create List  
    FOR    ${index}    IN RANGE    1    ${tableRows + 1} 
        ${td}    Get Elements     //tbody//tr[${index}]//td[not(ul)]
        ${row_items_count}    Get Length    ${td}
        FOR    ${td_index}    IN RANGE    ${row_items_count}
            ${text}    Get Text    ${td}[${td_index}]
            ${trimValue}    Strip String    ${text}
            # First column (index 0) in each row is a date
            IF    ${td_index} == 0
                Log    >${trimValue}<
                ${is_valid_date}    Run Keyword And Return Status    Should Match Regexp    ${trimValue}    ^[A-Za-z]{3}, [A-Za-z]{3} \\d{1,2} \\d{4}, \\d{2}:\\d{2}:\\d{2} [A-Z]{3}(?:[+-]\\d{1,2}:\\d{2})?$
            ELSE
                Append To List    ${actualText}    ${trimValue}
            END
        END
    END
    Log    ${actualText}
    Log    ${expectedList}
    FOR    ${expected_value}    IN    @{expectedList}
        Log    ${expected_value}
        List Should Contain Value    ${actualText}    ${expected_value}    msg=Workflow history data mismatch - Missing expected value: ${expected_value}
    END

Wait for Upload to Complete for SOV and Loss Run
    [Documentation]    Waits for the document upload and processing to complete.
    ...    It monitors several processing indicators to ensure all background tasks are finished.
    [Arguments]    ${stageNo}
    ${stage}    Catenate    SEPARATOR=    ${processingStage}    ${stageNo}    ')]
    Wait For Elements State    ${stage}    visible    timeout=30s
    Wait For Elements State    ${stage}    hidden    timeout=600s
    Wait For Elements State    ${LossRunProcessing}    detached    timeout=600s
    Wait For Elements State   ${LossRunFile}    visible    timeout=120s