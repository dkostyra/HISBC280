tableextension 50002 HIStableextension50002 extends "Salesperson/Purchaser"
{
    // #1..21
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS064  2020-03-12  DAKO    100045064    New Field "Blocked"
    // 002 Merge               DAKO                 SETCURRENTKEY new Key
    // 003 HIS402  2022-03-01  DAKO    200068443    New Fields "HISRelease Limit Code", "HISRelease Limit Amount"
    fields
    {

        field(50000; HISBlocked; Boolean)
        {
            Caption = 'Blocked', locked = true;
            DataClassification = CustomerContent;
            Description = 'HIS';
            ObsoleteState = Removed;
            ObsoleteReason = 'Moved to standard field blocked.';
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
                // HIS091.dako++
                if rReleaseLimit.Get("HISRelease Limit Code") then begin
                    "HISRelease Limit Amount" := rReleaseLimit.Limit;
                    // HIS402.DAKO++
                    rUserSetup.SetRange("Salespers./Purch. Code", Code);
                    if rUserSetup.FindFirst then
                        if rRes.Get(rUserSetup."KVSPSAResource No.") then
                            if rRes."HISRelease Limit Code" <> "HISRelease Limit Code" then
                                if Confirm(HISUpdateFieldQst, true,
                                    rRes.FieldCaption("HISRelease Limit Code"),
                                    rRes.TableCaption,
                                    rRes."HISRelease Limit Code") then begin
                                    rRes.Validate("HISRelease Limit Code", "HISRelease Limit Code");
                                    rRes.Modify;
                                end;
                end else
                    "HISRelease Limit Amount" := 0;
                // HIS091.dako--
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

