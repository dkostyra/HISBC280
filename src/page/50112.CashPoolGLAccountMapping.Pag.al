#pragma implicitwith disable
page 50112 "CashPool G/L Account Mapping"
{
    ApplicationArea = All;
    Caption = 'CashPool G/L Account Mapping';
    PageType = List;
    SourceTable = "HISG/L Account Mapping CshPool";

    layout
    {
        area(Content)
        {
            group(Control50006)
            {
                ShowCaption = false;
                field("Date Filter"; tDateFilter)
                {
                    Caption = 'Date Filter';
                }
            }
            repeater(Group)
            {
                field("G/L Account Request"; Rec."G/L Account Request") { }
                field("G/L Account Request Name"; Rec."G/L Account Request Name") { }
                field("G/L Account Liability"; Rec."G/L Account Liability") { }
                field("G/L Account Liability Name"; Rec."G/L Account Liability Name") { }
                field("Request Balance"; CalcRequestBalance())
                {
                    Caption = 'Request Balance';
                }
                field("Liability Balance"; CalcLiabilityBalance())
                {
                    Caption = 'Liability Balance';
                }
                field(Balance; CalcBalance())
                {
                    Caption = 'Balance';
                }
            }
        }
    }

    var
        tDateFilter: Text[30];

    local procedure CalcRequestBalance(): Decimal
    var
        GLAcc: Record "G/L Account";
    begin
        if GLAcc.Get(Rec."G/L Account Request") then begin
            if tDateFilter <> '' then
                GLAcc.SetFilter("Date Filter", tDateFilter);
            GLAcc.CalcFields("Balance at Date");
            exit(GLAcc."Balance at Date");
        end else
            exit(0);
    end;

    local procedure CalcLiabilityBalance(): Decimal
    var
        GLAcc: Record "G/L Account";
    begin
        if GLAcc.Get(Rec."G/L Account Liability") then begin
            if tDateFilter <> '' then
                GLAcc.SetFilter("Date Filter", tDateFilter);
            GLAcc.CalcFields("Balance at Date");
            exit(GLAcc."Balance at Date");
        end else
            exit(0);
    end;

    local procedure CalcBalance(): Decimal
    begin
        exit(CalcRequestBalance() + CalcLiabilityBalance());
    end;
}

#pragma implicitwith restore
