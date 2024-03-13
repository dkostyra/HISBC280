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
                ReleaseLimit: Record "HISRelease Limit";
                Resource: Record Resource;
                UserSetup: Record "User Setup";
                UpdateFieldQst: Label 'Do you want to update Field %1 in Table %2? Current value is %3.';
            begin
                if ReleaseLimit.Get("HISRelease Limit Code") then begin
                    "HISRelease Limit Amount" := ReleaseLimit.Limit;
                    UserSetup.SetRange("Salespers./Purch. Code", Code);
                    if UserSetup.FindFirst() then
                        if Resource.Get(UserSetup."KVSPSAResource No.") then
                            if Resource."HISRelease Limit Code" <> "HISRelease Limit Code" then
                                if Confirm(UpdateFieldQst, true,
                                    Resource.FieldCaption("HISRelease Limit Code"),
                                    Resource.TableCaption,
                                    Resource."HISRelease Limit Code") then begin
                                    Resource.Validate("HISRelease Limit Code", "HISRelease Limit Code");
                                    Resource.Modify();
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
        }
    }
}
