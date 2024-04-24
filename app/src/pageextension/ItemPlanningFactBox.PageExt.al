pageextension 50156 "HISItem Planning FactBox" extends "Item Planning FactBox"
{
    layout
    {
        addafter("Dampener Quantity")
        {
            field(HISBinContent; BinContentTxt)
            {
                ApplicationArea = All;
                Caption = 'Bin Content';

            }
        }
    }

    var
        BinContentTxt: Text;

    trigger OnAfterGetRecord()
    begin
        BinContentTxt := GetBinContent();
    end;

    local procedure GetBinContent(): Text
    var
        BinContentLoc: Record "Bin Content";
    begin
        BinContentLoc.Reset();
        BinContentLoc.SetRange("Item No.", Rec."No.");
        BinContentLoc.SetFilter("Bin Code", '<>%1', '*WAGEN');
        BinContentLoc.SetAutoCalcFields(Quantity);
        if not BinContentLoc.FindFirst() then
            exit('');
        exit(StrSubstNo('%1 : %2', BinContentLoc."Bin Code", BinContentLoc.Quantity));
    end;
}
