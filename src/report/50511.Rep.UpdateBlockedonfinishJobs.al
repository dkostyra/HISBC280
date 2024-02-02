report 50511 "Update Blocked on finish. Jobs"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-18  stw     540          Created

    Caption = 'Update Blocked on finish. Jobs';
    ProcessingOnly = true;

    dataset
    {
        dataitem(Job; Job)
        {
            DataItemTableView = SORTING("No.") WHERE("HISFinal Invoice Created" = CONST(true), "KVSPSAClosing Invoice created" = CONST(false));

            trigger OnAfterGetRecord()
            begin
                if (Today > "HISPostings Allowed Until") and
                   ("KVSPSABlocked (User)" <> "KVSPSABlocked (User)"::All)
                then begin
                    if not (true in [PurchLinesExist("No."), TravelAccountExist("No.")]) then begin
                        "KVSPSABlocked (User)" := "KVSPSABlocked (User)"::All;
                        Modify(false);
                    end;
                end;
            end;

            trigger OnPreDataItem()
            begin
                SetFilter("HISPostings Allowed Until", '<>%1', 0D);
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

    local procedure PurchLinesExist(JobNoPar: Code[20]): Boolean
    var
        PurchaseLineLoc: Record "Purchase Line";
    begin
        PurchaseLineLoc.Reset;
        PurchaseLineLoc.SetRange("Job No.", JobNoPar);
        PurchaseLineLoc.SetRange("Document Type", PurchaseLineLoc."Document Type"::Order);
        PurchaseLineLoc.SetFilter("Outstanding Quantity", '<>0');
        exit(not PurchaseLineLoc.IsEmpty);
    end;

    local procedure TravelAccountExist(JobNoPar: Code[20]): Boolean
    var
        CRKAccountLoc: Record "CRK Account";
    begin
        CRKAccountLoc.Reset;
        CRKAccountLoc.SetRange("Job No./ Customer", JobNoPar);
        CRKAccountLoc.SetRange("Account State", CRKAccountLoc."Account State"::Entry, CRKAccountLoc."Account State"::"Finish Entry");
        exit(not CRKAccountLoc.IsEmpty);
    end;
}

