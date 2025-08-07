tableextension 50073 "HISShip-to Address" extends "Ship-to Address"
{
    fields
    {
        field(50000; "HISInstallation Site"; Boolean)
        {
            Caption = 'Installation Site';
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                MandatoryFieldsEmptyErrorLbl: Label 'Mandatory Fields are empty';
            begin
                if xRec."HISInstallation Site" = true then
                    exit;
                if (Rec.Address = '') or (Rec."Address 2" = '') or (Rec.City = '') or (Rec."Post Code" = '') or (Rec."Country/Region Code" = '') then
                    Error(MandatoryFieldsEmptyErrorLbl);
            end;
        }
    }
}