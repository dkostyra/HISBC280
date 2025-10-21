tableextension 50019 "HISTransfer Header" extends "Transfer Header"
{
    fields
    {
        modify("Transfer-to Code")
        {
            trigger OnAfterValidate()
            begin
                if Rec."HISShip-to Customer No." <> '' then
                    Rec.Validate("HISShip-to Customer No.");
                if Rec."HISShip-to Customer Address" <> '' then
                    Rec.Validate("HISShip-to Customer Address");
            end;
        }
        field(50000; "HISShip-to Customer No."; Code[20])
        {
            Caption = 'Ship-to Customer No.';
            DataClassification = CustomerContent;
            TableRelation = Customer;
            trigger OnValidate()
            var
                Customer: Record Customer;
                Location: Record Location;
            begin
                if Customer.Get("HISShip-to Customer No.") then begin
                    Rec."Transfer-to Name" := Customer.Name;
                    Rec."Transfer-to Name 2" := Customer."Name 2";
                    Rec."Transfer-to Address" := Customer.Address;
                    Rec."Transfer-to Address 2" := Customer."Address 2";
                    Rec."Transfer-to City" := Customer.City;
                    Rec."Transfer-to County" := Customer.County;
                    Rec."Transfer-to Post Code" := Customer."Post Code";
                end else
                    if Location.Get("Transfer-to Code") then begin
                        Rec."Transfer-to Name" := Location.Name;
                        Rec."Transfer-to Name 2" := Location."Name 2";
                        Rec."Transfer-to Address" := Location.Address;
                        Rec."Transfer-to Address 2" := Location."Address 2";
                        Rec."Transfer-to City" := Location.City;
                        Rec."Transfer-to County" := Location.County;
                        Rec."Transfer-to Post Code" := Location."Post Code";
                    end;
            end;
        }
        field(50001; "HISShip-to Customer Address"; Code[20])
        {
            Caption = 'Ship-to Customer Address';
            DataClassification = CustomerContent;
            TableRelation = "Ship-to Address".Code where("Customer No." = field("HISShip-to Customer No."));
            trigger OnValidate()
            var
                Customer: Record Customer;
                Location: Record Location;
                ShipToAddress: Record "Ship-to Address";
            begin
                if ("HISShip-to Customer No." <> '') then begin
                    ShipToAddress.SetRange("Customer No.", "HISShip-to Customer No.");
                    ShipToAddress.SetRange(Code, "HISShip-to Customer Address");
                    if ShipToAddress.FindFirst() then begin
                        Rec."Transfer-to Name" := ShipToAddress.Name;
                        Rec."Transfer-to Name 2" := ShipToAddress."Name 2";
                        Rec."Transfer-to Address" := ShipToAddress.Address;
                        Rec."Transfer-to Address 2" := ShipToAddress."Address 2";
                        Rec."Transfer-to City" := ShipToAddress.City;
                        Rec."Transfer-to County" := ShipToAddress.County;
                        Rec."Transfer-to Post Code" := ShipToAddress."Post Code";
                    end else
                        if Customer.Get("HISShip-to Customer No.") then begin
                            Rec."Transfer-to Name" := Customer.Name;
                            Rec."Transfer-to Name 2" := Customer."Name 2";
                            Rec."Transfer-to Address" := Customer.Address;
                            Rec."Transfer-to Address 2" := Customer."Address 2";
                            Rec."Transfer-to City" := Customer.City;
                            Rec."Transfer-to County" := Customer.County;
                            Rec."Transfer-to Post Code" := Customer."Post Code";
                        end;
                end else
                    if Location.Get("Transfer-to Code") then begin
                        Rec."Transfer-to Name" := Location.Name;
                        Rec."Transfer-to Name 2" := Location."Name 2";
                        Rec."Transfer-to Address" := Location.Address;
                        Rec."Transfer-to Address 2" := Location."Address 2";
                        Rec."Transfer-to City" := Location.City;
                        Rec."Transfer-to County" := Location.County;
                        Rec."Transfer-to Post Code" := Location."Post Code";
                    end;
            end;
        }
        field(50002; HISWorkStatus; Enum HISWorkStatus)
        {
            Caption = 'Work Status';
            DataClassification = CustomerContent;
        }
        field(50010; "HISShipping Contact"; Text[100])
        {
            Caption = 'Shipping Contact ';
            DataClassification = CustomerContent;
        }
    }

    procedure NumberingPositionNoLines(TransferHead: Record "Transfer Header"; PosNumberingPar: Boolean)
    var
        SalesSetup: Record "Sales & Receivables Setup";
        TransferLine: Record "Transfer Line";
        WindowLoc: Dialog;
        //i: Integer;
        LineNoArrayLoc: Integer;
        PositionIntegerLoc: Integer;
        PositionStepLoc: Integer;
        DLG_SetPosNo: Label 'Position No. insert: #1##########.';
        Err_PosNegative: Label 'must not be negative';
        BeginTotalTextArrayLoc: Text;
        TitleArrayLoc: Text;
    begin
        PositionIntegerLoc := 0;

        Clear(BeginTotalTextArrayLoc);
        Clear(LineNoArrayLoc);
        Clear(TitleArrayLoc);
        TitleArrayLoc[1] := 1;

        if PosNumberingPar then begin
            SalesSetup.Get();

            SalesSetup.TestField(KVSKBAAutomPosNumberingByStep);
            if SalesSetup.KVSKBAAutomPosNumberingByStep < 0 then
                SalesSetup.FieldError(KVSKBAAutomPosNumberingByStep, Err_PosNegative);

            PositionStepLoc := SalesSetup.KVSKBAAutomPosNumberingByStep;
        end;

        if GuiAllowed and PosNumberingPar then
            WindowLoc.Open(DLG_SetPosNo);

        //i := 1;

        TransferLine.Reset();
        TransferLine.SetRange("Document No.", TransferHead."No.");
        if TransferLine.FindSet() then
            repeat
                if GuiAllowed and PosNumberingPar then
                    WindowLoc.Update(1, TransferLine."Item No.");

                if PosNumberingPar then begin
                    PositionIntegerLoc := PositionIntegerLoc + PositionStepLoc;

                    TransferLine.Validate("HISPosition No.", Format(PositionIntegerLoc));
                end;
                TransferLine.Modify(false);
            until TransferLine.Next() = 0;

        if GuiAllowed and PosNumberingPar then
            WindowLoc.Close();
    end;
}
