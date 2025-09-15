tableextension 50109 HISCRKPartAccount extends "CRK Part Account"
{
    fields
    {
        modify("Arrival Date")
        {
            trigger OnAfterValidate()
            var
                CRKAccountLoc: Record "CRK Part Account";
                CRKPostedPartAccountLoc: Record "CRK Posted Part Account";
                SAPInterfaceSetupLoc: Record "HISSAP Interface Setup";
                JobPostingApprovalMgt: Codeunit HISJobPostingApprovalMgt;
            begin
                if not Rec.IsTemporary and
                   (Rec."Job No./Customer" <> '') and
                   (Rec."Arrival Date" <> 0D)
                then
                    JobPostingApprovalMgt.IsJobPostingAllowed(Rec."Job No./Customer", Rec."Arrival Date");

                SAPInterfaceSetupLoc.Get();
                if not SAPInterfaceSetupLoc."SAP Interface active" or Rec.IsTemporary then
                    exit;

                CRKAccountLoc.SetRange("Employee No.", Rec."Employee No.");
                CRKAccountLoc.SetFilter("Account No.", '<>%1', Rec."Account No.");
                if CRKAccountLoc.FindSet(false) then
                    repeat
                        if (CRKAccountLoc."Departure Date" <= Rec."Arrival Date") and
                           (CRKAccountLoc."Arrival Date" >= Rec."Arrival Date")
                        then
                            Error(C_CRKPeriodError, CRKAccountLoc."Account No.");
                    until CRKAccountLoc.Next() = 0;
                CRKPostedPartAccountLoc.SetRange("Employee No.", Rec."Employee No.");
                CRKPostedPartAccountLoc.SetRange("Account State", CRKPostedPartAccountLoc."Account State"::Posted);
                CRKPostedPartAccountLoc.SetFilter("Account No.", '<>%1', CRKPostedPartAccountLoc."Account No.");
                if CRKPostedPartAccountLoc.FindSet(false) then
                    repeat
                        if (CRKPostedPartAccountLoc."Arrival Date" >= Rec."Departure Date") and
                           (CRKPostedPartAccountLoc."Departure Date" <= Rec."Departure Date")
                        then
                            Error(C_CRKPeriodError, CRKPostedPartAccountLoc."Account No.");
                    until CRKPostedPartAccountLoc.Next() = 0;
            end;
        }
        modify("Departure Date")
        {
            trigger OnAfterValidate()
            var
                CRKAccountLoc: Record "CRK Part Account";
                CRKPostedPartAccountLoc: Record "CRK Posted Part Account";
                SAPInterfaceSetupLoc: Record "HISSAP Interface Setup";
                JobPostingApprovalMgt: Codeunit HISJobPostingApprovalMgt;
            begin
                if not Rec.IsTemporary and
                   (Rec."Job No./Customer" <> '') and
                   (Rec."Departure Date" <> 0D)
                then
                    JobPostingApprovalMgt.IsJobPostingAllowed(Rec."Job No./Customer", Rec."Departure Date");

                SAPInterfaceSetupLoc.Get();
                if not SAPInterfaceSetupLoc."SAP Interface active" or Rec.IsTemporary then
                    exit;

                CRKAccountLoc.SetRange("Employee No.", Rec."Employee No.");
                CRKAccountLoc.SetFilter("Account No.", '<>%1', Rec."Account No.");
                if CRKAccountLoc.FindSet(false) then
                    repeat
                        if (CRKAccountLoc."Arrival Date" >= Rec."Departure Date") and
                           (CRKAccountLoc."Departure Date" <= Rec."Departure Date")
                        then
                            Error(C_CRKPeriodError, CRKAccountLoc."Account No.");
                    until CRKAccountLoc.Next() = 0;
                CRKPostedPartAccountLoc.SetRange("Employee No.", Rec."Employee No.");
                CRKPostedPartAccountLoc.SetRange("Account State", CRKPostedPartAccountLoc."Account State"::Posted);
                CRKPostedPartAccountLoc.SetFilter("Account No.", '<>%1', CRKPostedPartAccountLoc."Account No.");
                if CRKPostedPartAccountLoc.FindSet(false) then
                    repeat
                        if (CRKPostedPartAccountLoc."Arrival Date" >= Rec."Departure Date") and
                           (CRKPostedPartAccountLoc."Departure Date" <= Rec."Departure Date")
                        then
                            Error(C_CRKPeriodError, CRKPostedPartAccountLoc."Account No.");
                    until CRKPostedPartAccountLoc.Next() = 0;
            end;
        }
        modify("Job No./Customer")
        {
            trigger OnAfterValidate()
            var
                JobPostingApprovalMgt: Codeunit HISJobPostingApprovalMgt;
            begin
                Rec.Validate("Shortcut Dimension 1 Code");
                Rec.Validate("Shortcut Dimension 2 Code");

                if Rec.IsTemporary or
                   (Rec."Job No./Customer" = '')
                then
                    exit;

                if Rec."Departure Date" <> 0D then
                    JobPostingApprovalMgt.IsJobPostingAllowed(Rec."Job No./Customer", Rec."Departure Date");
                if Rec."Arrival Date" <> 0D then
                    JobPostingApprovalMgt.IsJobPostingAllowed(Rec."Job No./Customer", Rec."Arrival Date");
            end;
        }
    }
    var
        C_CRKPeriodError: Label 'A Travel already exists within the period in TE-Account %1.';
}