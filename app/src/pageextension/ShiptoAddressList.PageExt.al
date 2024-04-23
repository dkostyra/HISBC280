pageextension 50075 "HISShip-to Address List" extends "Ship-to Address List"
{
    var
        CustFilter: Code[20];
        HIS_CopyAdressQst: Label 'Ship-to Address does not exist for Customer %2. Do you want to copy this Address?';

    trigger OnClosePage()
    var
        ShiptoAddressLoc: Record "Ship-to Address";
    begin
        if CustFilter = '' then
            exit;

        if Rec."Customer No." <> CustFilter then
            if Confirm(HIS_CopyAdressQst, true, Rec."Customer No.", CustFilter) then begin
                ShiptoAddressLoc.Init();
                ShiptoAddressLoc.TransferFields(Rec);
                ShiptoAddressLoc."Customer No." := CustFilter;
                ShiptoAddressLoc.Code := CopyStr(StrSubstNo('%1%2', Rec.Code, CustFilter), 1, 10);
                if ShiptoAddressLoc.Insert() then
                    Rec := ShiptoAddressLoc;
            end;
    end;

    trigger OnOpenPage()
    begin
        CustFilter := Rec.GetFilter("Customer No.");
    end;
}

