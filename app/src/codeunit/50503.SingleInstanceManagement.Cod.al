codeunit 50503 HISSingleInstanceManagement
{
    SingleInstance = true;

    var
        AllowUserJobStatusBudgetChange, GlobalSanctionStatusIsPending, GlobalTransferHeaderExists : Boolean;
        GLobalAscending: Boolean;
        GlobalCustFromGAEBQuote: Boolean;
        GlobalGeneralProductPostingGroup: Code[20];
        JobNoSeries: Code[20];
        AllowUserJobStatusBudgetChangeOn: DateTime;
        GlobalDescriptionChoice: Enum HISDescriptionChoice;

    var
        TempCDCPurchaseLineRelationship: Record "CDC Purchase Line Relationship" temporary;

    internal procedure ClearCDCRelations()
    begin
        TempCDCPurchaseLineRelationship.Reset();
        TempCDCPurchaseLineRelationship.DeleteAll();
    end;

    internal procedure GetAllowUserJobStatusBudgetChange(): Boolean
    begin
        if AllowUserJobStatusBudgetChangeOn <> 0DT then
            if (CurrentDateTime - AllowUserJobStatusBudgetChangeOn) < 2000 then
                exit(AllowUserJobStatusBudgetChange);
        exit(false);
    end;

    internal procedure GetAscending(): Boolean
    begin
        exit(GLobalAscending);
    end;

    internal procedure GetCustFromGAEBQuote(): Boolean
    begin
        exit(GlobalCustFromGAEBQuote);
    end;

    internal procedure GetDecision(): Enum HISDescriptionChoice
    begin
        exit(GlobalDescriptionChoice);
    end;

    internal procedure GetGeneralProductPostingGroupFromJobJournal(): Code[20]
    begin
        exit(GlobalGeneralProductPostingGroup);
    end;

    internal procedure GetJobNoSeries(): Code[20]
    begin
        exit(JobNoSeries);
    end;

    internal procedure GetSanctionCheckSTatusPending(): Boolean;
    begin
        exit(GlobalSanctionStatusIsPending);
    end;

    internal procedure GetTransferHeaderExists(): Boolean
    begin
        exit(GlobalTransferHeaderExists);
    end;

    internal procedure ResetAllowUserJobStatusBudgetChange()
    begin
        AllowUserJobStatusBudgetChange := false;
        AllowUserJobStatusBudgetChangeOn := 0DT;
    end;

    internal procedure RestoreCDCRelation(var TempPurchLine: Record "Purchase Line"; var PurchLine: Record "Purchase Line")
    var
        CDCPurchaseLineRelationship: Record "CDC Purchase Line Relationship";
    begin
        if TempCDCPurchaseLineRelationship.Get(TempPurchLine."Document Type", TempPurchLine."Document No.", TempPurchLine."Line No.") then begin
            CDCPurchaseLineRelationship := TempCDCPurchaseLineRelationship;
#pragma warning disable AL0603
            CDCPurchaseLineRelationship."Document Type" := PurchLine."Document Type";
#pragma warning restore AL0603
            CDCPurchaseLineRelationship."Document No." := PurchLine."Document No.";
            CDCPurchaseLineRelationship."Document Line No." := PurchLine."Line No.";
            CDCPurchaseLineRelationship.Insert();
        end;
    end;

    internal procedure SaveCDCRelation(var PurchaseLine: Record "Purchase Line")
    var
        CDCPurchaseLineRelationship: Record "CDC Purchase Line Relationship";
    begin
        if CDCPurchaseLineRelationship.Get(PurchaseLine."Document Type", PurchaseLine."Document No.", PurchaseLine."Line No.") then begin
            TempCDCPurchaseLineRelationship := CDCPurchaseLineRelationship;
            TempCDCPurchaseLineRelationship.Insert();
        end;
    end;

    internal procedure SetAllowUserJobStatusBudgetChange()
    begin
        AllowUserJobStatusBudgetChange := true;
        AllowUserJobStatusBudgetChangeOn := CurrentDateTime;
    end;

    internal procedure SetAscending(Ascending: Boolean)
    begin
        GLobalAscending := Ascending;
    end;

    internal procedure SetCustFromGAEBQuote(CustFromGAEBQuote: Boolean)
    begin
        GlobalCustFromGAEBQuote := CustFromGAEBQuote;
    end;

    internal procedure SetDecision(NewDescriptionChoice: Enum HISDescriptionChoice)
    begin
        GlobalDescriptionChoice := NewDescriptionChoice;
    end;

    internal procedure SetGeneralProductPostingGroupFromJobJournal(GeneralProductPostingGroup: Code[20])
    begin
        GlobalGeneralProductPostingGroup := GeneralProductPostingGroup;
    end;

    internal procedure SetJobNoSeries(JobNoSeriesToSet: Code[20])
    begin
        JobNoSeries := JobNoSeriesToSet;
    end;

    internal procedure SetSanctionCheckSTatusPending(NewStatusIsPending: Boolean)
    begin
        GlobalSanctionStatusIsPending := NewStatusIsPending;
    end;

    internal procedure SetTransferHeaderExists(TransferHeaderExists: Boolean)
    begin
        GlobalTransferHeaderExists := TransferHeaderExists;
    end;
}
