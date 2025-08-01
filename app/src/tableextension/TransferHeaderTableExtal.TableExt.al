tableextension 50019 "HISTransferHeader.TableExt.al" extends "Transfer Header"
{
    fields
    {
        field(50000; "HISShip-to Customer No."; Code[20])
        {
            Caption = 'Ship-to Customer No.';
            DataClassification = CustomerContent;
            TableRelation = Customer;
            trigger OnValidate()
            var
                Customer: Record Customer;
            begin
                if Customer.Get("HISShip-to Customer No.") then begin
                    Rec."Transfer-to Name" := Customer.Name;
                    Rec."Transfer-to Name 2" := Customer."Name 2";
                    Rec."Transfer-to Address" := Customer.Address;
                    Rec."Transfer-to Address 2" := Customer."Address 2";
                    Rec."Transfer-to City" := Customer.City;
                    Rec."Transfer-to County" := Customer.County;
                    Rec."Transfer-to Post Code" := Customer."Post Code";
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
                ShipToAddress: Record "Ship-to Address";
            begin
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
                end;
            end;
        }
        field(50002; HISWorkStatus; Enum HISWorkStatus)
        {
            Caption = 'Work Status';
            DataClassification = CustomerContent;
        }
        modify("Transfer-to Code")
        {
            trigger OnAfterValidate()
            begin
                if rec."HISShip-to Customer No." <> '' then
                    rec.Validate("HISShip-to Customer No.");
                if rec."HISShip-to Customer Address" <> '' then
                    rec.Validate("HISShip-to Customer Address");
            end;
        }
    }
}
