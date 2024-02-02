report 50070 "HISCreate BudgetViewLines"
{
    // HIS?

    Caption = 'Create BudgetViewLines';
    ProcessingOnly = true;
    UseRequestPage = false;

    dataset
    {
        dataitem("PSA Job Budget Line"; "KVSPSA Job Budget Line")
        {

            trigger OnAfterGetRecord()
            var
                BudgetSalesView: Record "HISHLG Sales Budget view";
            begin
                if not BudgetSalesView.Get("PSA Job Budget Line"."Job No.", "Job Budget Name", "Version No.", "PSP Line No.", "Line No.") then begin
                    BudgetSalesView.Init;
                    BudgetSalesView."Job No." := "PSA Job Budget Line"."Job No.";
                    BudgetSalesView."Job Budget Name" := "PSA Job Budget Line"."Job Budget Name";
                    BudgetSalesView."Version No." := "PSA Job Budget Line"."Version No.";
                    BudgetSalesView."PSP Line No." := "PSA Job Budget Line"."PSP Line No.";
                    BudgetSalesView."Line No." := "PSA Job Budget Line"."Line No.";
                    BudgetSalesView.Insert(false);
                end;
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
}

