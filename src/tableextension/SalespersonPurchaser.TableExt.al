tableextension 50002 HISSalespersonPurchaser extends "Salesperson/Purchaser"
{
    fields
    {
        field(50000; HISBlocked; Boolean)
        {
            Caption = 'Blocked', Locked = true;
            DataClassification = CustomerContent;
            Description = 'HIS';
            ObsoleteReason = 'Moved to standard field blocked.';
            ObsoleteState = Removed;
            ObsoleteTag = '23.0';
        }
        field(50001; "HISRelease Limit Code"; Code[10])
        {
            Caption = 'Release Limit Code';
            DataClassification = CustomerContent;
            Description = 'HIS402.dako';
            TableRelation = "HISRelease Limit".Code;

            trigger OnValidate()
            var
                rReleaseLimit: Record "HISRelease Limit";
                rRes: Record Resource;
                rUserSetup: Record "User Setup";
                HISUpdateFieldQst: Label 'Do you want to update Field %1 in Table %2? Current value is %3.';
            begin
                if rReleaseLimit.Get("HISRelease Limit Code") then begin
                    "HISRelease Limit Amount" := rReleaseLimit.Limit;
                    rUserSetup.SetRange("Salespers./Purch. Code", Code);
                    if rUserSetup.FindFirst() then
                        if rRes.Get(rUserSetup."KVSPSAResource No.") then
                            if rRes."HISRelease Limit Code" <> "HISRelease Limit Code" then
                                if Confirm(HISUpdateFieldQst, true,
                                    rRes.FieldCaption("HISRelease Limit Code"),
                                    rRes.TableCaption,
                                    rRes."HISRelease Limit Code") then begin
                                    rRes.Validate("HISRelease Limit Code", "HISRelease Limit Code");
                                    rRes.Modify();
                                end;
                end else
                    "HISRelease Limit Amount" := 0;
            end;
        }
        field(50002; "HISRelease Limit Amount"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Release Limit Amount';
            DataClassification = CustomerContent;
            Description = 'HIS402.dako';
        }
    }
}
