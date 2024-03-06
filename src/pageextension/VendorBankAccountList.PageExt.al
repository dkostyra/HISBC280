#pragma implicitwith disable
pageextension 50083 "HISVendor Bank Account List" extends "Vendor Bank Account List"
{
    // #1..8
    //
    // HIS.DAKO  2022-12-07  Vendor Security Filter removed

    //Unsupported feature: Code Insertion on "OnOpenPage".

    trigger OnOpenPage()
    begin

        Rec.FilterGroup(2);
        Rec.SetRange("Vendor No.");
        Rec.FilterGroup(0);
        Rec.SetRange("Vendor No.", Rec.GetFilter("Vendor No."));
    end;
}

#pragma implicitwith restore
