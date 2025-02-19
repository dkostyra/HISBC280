pageextension 50075 HISShipToAddressList extends "Ship-to Address List"
{

    trigger OnOpenPage()
    begin
#pragma warning disable AA0139        
        GlobalCustNo := Rec.GetFilter("Customer No.");
#pragma warning restore AA0139            
    end;

    trigger OnClosePage()
    var
        ShipToAddress: Record "Ship-to Address";
        CopyAdressQst: Label 'Ship-to Address does not exist for Customer %1. Do you want to copy this address?', Comment = '%1 = Customer No.';
    begin
        if GlobalCustNo = '' then
            exit;

        if Rec."Customer No." <> GlobalCustNo then
            if Confirm(CopyAdressQst, true, Rec."Customer No.", GlobalCustNo) then begin
                ShipToAddress.Init();
                ShipToAddress.TransferFields(Rec);
                ShipToAddress."Customer No." := GlobalCustNo;
                ShipToAddress.Code := CopyStr(StrSubstNo('%1%2', Rec.Code, GlobalCustNo), 1, 10);
                if ShipToAddress.Insert() then
                    Rec := ShipToAddress;
            end;
    end;

    var
        GlobalCustNo: Code[20];
}
