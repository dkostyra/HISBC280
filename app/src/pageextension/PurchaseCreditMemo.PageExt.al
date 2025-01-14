pageextension 50029 HISPurchaseCreditMemo extends "Purchase Credit Memo"
{
    layout
    {
        addafter(Status)
        {
            field("HISFinish Entry"; Rec.HISFinishEntry)
            {
                ApplicationArea = All;
            }
        }
        addafter("Posting Date")
        {
            field("OPP Invoice Entrance Date"; Rec."OPP Invoice Entrance Date")
            {
                ApplicationArea = All;

            }
        }
        addafter(PurchLines)
        {
            group(HISWorkflow)
            {
                Caption = 'Workflow';
                field("HISaWF - Project No."; Rec."HISaWF - Project No.")
                {
                    ApplicationArea = All;
                }
                field("HISaWF - Responsibility Center"; Rec."HISaWF - Responsibility Center")
                {
                    ApplicationArea = All;
                }
                field("HISaWF Amount"; Rec."HISaWF Amount")
                {
                    ApplicationArea = All;
                }
                field("HISaWF Status Code"; Rec."HISaWF Status Code")
                {
                    ApplicationArea = All;
                }
                field("HISaWF Status Name"; Rec."HISaWF Status Name")
                {
                    ApplicationArea = All;
                }
                field("HISaWF Work Package Code"; Rec."HISaWF Work Package Code")
                {
                    ApplicationArea = All;
                }
                field("HISaWF Part Project Leader"; Rec."HISaWF Part Project Leader")
                {
                    ApplicationArea = All;
                }
            }
        }
        addafter(Application)
        {
            part(HISTodoGrpExpandedViewSubf; "aWF - To-do Grp. X. View Subf")
            {
                ApplicationArea = All;
                Caption = 'Workflow Tasks';
                Enabled = GlobalToDoGrpEnabled;
                SubPageView = where("Show Record" = const(true));
                Visible = GlobalToDoGrpEnabled;
            }
        }
        addafter(WorkflowStatus)
        {
            part(HISWorkflowNotes; "aWF Puchase Comments FactBox")
            {
                ApplicationArea = All;
                Caption = 'Workflow Notes';
            }
        }
    }

    trigger OnOpenPage()
    var
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
        VendorFilter: Codeunit HISVendorFilter;
    begin
        VendorFilter.SetVendorFilter(Rec);
        PurchasesPayablesSetup.Get();
        GlobalToDoGrpEnabled := PurchasesPayablesSetup."HISShow Workflows Invoice";
    end;

    trigger OnAfterGetRecord()
    begin
        LoadExpandedView();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        CurrPage.HISWorkflowNotes.Page.Loadrec(Rec);
        CurrPage.HISWorkflowNotes.Page.Update(false);
    end;

    var
        GlobalToDoGrpEnabled: Boolean;
        GlobalLastEntryNo: Integer;

    local procedure LoadExpandedView()
    var
        AWFAssignedtoRecordIDRel: Record "aWF - Assigned to RecordID Rel";
        PurchaseHeaderRecordRef: RecordRef;
        EntryNo, TableID : Integer;
    begin
        if not GlobalToDoGrpEnabled then
            exit;

        TableID := 0;
        EntryNo := 0;
        PurchaseHeaderRecordRef.GetTable(Rec);
        if AWFAssignedtoRecordIDRel.Get(PurchaseHeaderRecordRef.Number, PurchaseHeaderRecordRef.RecordId) then begin
            TableID := AWFAssignedtoRecordIDRel."Table ID";
            EntryNo := AWFAssignedtoRecordIDRel."Entry No.";
        end;
        PurchaseHeaderRecordRef.Close();
        if (EntryNo <> 0) or
            (GlobalLastEntryNo <> EntryNo)
        then begin
            CurrPage.HISTodoGrpExpandedViewSubf.Page.LoadRec(EntryNo, TableID, true, false);
            GlobalLastEntryNo := EntryNo;
        end;
        CurrPage.HISTodoGrpExpandedViewSubf.Page.DummyOnTimer();
    end;
}
