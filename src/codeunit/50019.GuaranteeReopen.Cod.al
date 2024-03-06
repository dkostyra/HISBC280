#pragma implicitwith disable
codeunit 50019 "HISGuarantee - Reopen"
{
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 000 2022-02-01  TEN   1622        Guarantee Statements: Object created

    Permissions = tabledata "CDC Purch. Doc. Match" = rimd;
    TableNo = "CDC Document";

    trigger OnRun()
    begin
        case Rec.Status of
            Rec.Status::Open:
                Error(Text004, Rec.TableCaption);

            Rec.Status::Rejected:
                if not Confirm(StrSubstNo(Text003), true) then
                    Error('');
        end;

        Rec.DeleteComments(-1);

        Rec."Match Status" := Rec."Match Status"::Unmatched;
        Rec.Validate(Status, Rec.Status::Open);
        Rec.Validate(OK, false);
        Rec.Modify(true);
    end;

    var
        Text003: Label 'Do you want to reopen the document?';
        Text004: Label '%1 is already open.';
}

#pragma implicitwith restore
