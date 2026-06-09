pageextension 50235 "HISCDC Doc. Hea Fields ListPar" extends "CDC Doc. Header Fields ListPar"
{
    layout
    {
        modify(Description)
        {
            Editable = CanEditField;
        }
        modify(Value)
        {
            Editable = CanEditField;
        }
        modify("XML Path")
        {
            Editable = CanEditField;
        }

    }
    trigger OnAfterGetRecord()
    var
        CDCDocument: Record "CDC Document";
    begin
        PurchPayablesSetup.Get();
        if not PurchPayablesSetup."HISDC Document User Lock" then
            exit;

        CanEditField := false;

        if CDCDocument.Get(Rec."Document No.") then
            CanEditField :=
                (CDCDocument."HISProcessed by UserID" = '') or
                (CDCDocument."HISProcessed by UserID" = UserId);
    end;

    var
        CanEditField: Boolean;
        PurchPayablesSetup: Record "Purchases & Payables Setup";
}
