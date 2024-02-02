#pragma implicitwith disable
pageextension 50075 HISpageextension50075 extends "Ship-to Address List"
{

    var
        _HISV_: Boolean;
        CustFilter: Code[20];
        HIS_CopyAdressQst: Label 'Ship-to Address does not exist for Customer %2. Do you want to copy this Address?';


    //Unsupported feature: Code Insertion on "OnClosePage".

    //trigger OnClosePage()
    //begin
    /*
    // DAKO ++
    HISOnClosePage;
    // DAKO --
    */
    //end;


    //Unsupported feature: Code Insertion on "OnOpenPage".

    //trigger OnOpenPage()
    //begin
    /*
    // DAKO ++
    HISOnOpenPage;
    // DAKO --
    */
    //end;

    local procedure _HISF_()
    begin
    end;

    local procedure HISOnOpenPage()
    begin
        // DAKO ++
        CustFilter := Rec.GetFilter("Customer No.");
        // DAKO --
    end;

    local procedure HISOnClosePage()
    var
        ShiptoAddressLoc: Record "Ship-to Address";
    begin
        // DAKO ++
        if CustFilter = '' then
            exit;

        if Rec."Customer No." <> CustFilter then begin
            if Confirm(HIS_CopyAdressQst, true, Rec."Customer No.", CustFilter) then begin
                ShiptoAddressLoc.Init;
                ShiptoAddressLoc.TransferFields(Rec);
                ShiptoAddressLoc."Customer No." := CustFilter;
                ShiptoAddressLoc.Code := CopyStr(StrSubstNo('%1%2', Rec.Code, CustFilter), 1, 10);
                if ShiptoAddressLoc.Insert then
                    Rec := ShiptoAddressLoc;
            end;
        end;
        // DAKO --
    end;
}

#pragma implicitwith restore

