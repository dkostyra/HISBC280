query 50800 "HISPSP Lines posted (JLE)"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-19  stw     39           created

    Caption = 'PSP Lines posted (JLE)';

    elements
    {
        dataitem(PSA_Job_PSP_Line; "KVSPSAJobPSPLine")
        {
            DataItemTableFilter = Type = CONST("Work Package");
            filter(JobNoFilter; "Job No.")
            {
            }
            filter(OutlineAgreementPerfFilter; "Outline Agreement Performance")
            {
            }
            filter(JobBudgetNameFilter; "Job Budget Name")
            {
            }
            filter(VersionNoFilter; "Version No.")
            {
            }
            filter(LineNoFilter; "Line No.")
            {
            }
            column(Job_No; "Job No.")
            {
            }
            column(No; "No.")
            {
            }
            column(Phase_Code; "Phase Code")
            {
            }
            column(Task_Code; "Task Code")
            {
            }
            column(Step_Code; "Step Code")
            {
            }
            dataitem(Job_Ledger_Entry; "Job Ledger Entry")
            {
                DataItemLink = "Job No." = PSA_Job_PSP_Line."Job No.", "KVSPSAWork Package Code" = PSA_Job_PSP_Line."No.", "KVSPSAPhase Code" = PSA_Job_PSP_Line."Phase Code", "KVSPSATask Code" = PSA_Job_PSP_Line."Task Code", "KVSPSAStep Code" = PSA_Job_PSP_Line."Step Code";
                column(JLE_Count)
                {
                    ColumnFilter = JLE_Count = FILTER(<> 0);
                    Method = Count;
                }
            }
        }
    }
}

