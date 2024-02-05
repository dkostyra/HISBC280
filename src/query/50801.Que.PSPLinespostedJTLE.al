query 50801 "HISPSP Lines posted (JTLE)"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-19  stw     39           created

    Caption = 'PSP Lines posted (JTLE)';

    elements
    {
        dataitem(PSA_Job_PSP_Line; "KVSPSAJobPSPLine")
        {
            DataItemTableFilter = Type = CONST("Work Package");
            filter(JobNoFilter; "Job No.")
            {
            }
            filter(OutlineAgreementPerfFilter; "HISOutlineAgreementPerformance")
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
            dataitem(Job_Time_Ledger_Entry; KVSPSAJobTimeLedgerEntry)
            {
                DataItemLink = "Job No." = PSA_Job_PSP_Line."Job No.", "Work Package Code" = PSA_Job_PSP_Line."No.", "Phase Code" = PSA_Job_PSP_Line."Phase Code", "Task Code" = PSA_Job_PSP_Line."Task Code", "Step Code" = PSA_Job_PSP_Line."Step Code";
                column(JTLE_Count)
                {
                    ColumnFilter = JTLE_Count = FILTER(<> 0);
                    Method = Count;
                }
            }
        }
    }
}

