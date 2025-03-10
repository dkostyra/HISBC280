report 50114 "Set Distributed Amt. to Zero"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Set Distributed Amt. to Zero';
    // ToDo : Check if Object still needed
    // HIS.DAKO  2023-10-20  New Report

    /*

    Caption = 'Set Distributed Amt. to Zero';
    Permissions = TableData "Project Account Ledger Entry" = rm;
    ProcessingOnly = true;

    dataset
    {
        dataitem("Project Account Ledger Entry"; "Project Account Ledger Entry")
        {
            DataItemTableView = SORTING ("Document No.", "Posting Date") ORDER(Ascending) WHERE ("Distribute to Cost Account" = CONST (true));
            RequestFilterFields = "Posting Date";

            trigger OnAfterGetRecord()
            begin
                if ("Project Account Ledger Entry"."Distributed Amount Fix" <> 0) or
                   ("Project Account Ledger Entry"."Distributed Amount Var" <> 0)
                then begin
                    "Project Account Ledger Entry"."Distributed Amount Fix" := 0;
                    "Project Account Ledger Entry"."Distributed Amount Var" := 0;
                    "Project Account Ledger Entry".Modify;
                    i += 1;
                end;
            end;

            trigger OnPreDataItem()
            begin
                if not Confirm(txtConf, false, "Project Account Ledger Entry".Count,
                                             "Project Account Ledger Entry".FieldCaption("Distributed Amount Fix"),
                                             "Project Account Ledger Entry".FieldCaption("Distributed Amount Var")) then
                    CurrReport.Break;
            end;
        }
    }

    requestpage
    {
        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnPostReport()
    begin
        Message(txtResult, i);
    end;

    var
        txtConf: Label '%1 Records were found. Do You really want to set Field %2 and Field %3 to Zero (0) ?';
        i: Integer;
        txtResult: Label '%1 Records modified';
        */
}
