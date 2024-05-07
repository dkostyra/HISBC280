tableextension 50085 "HISPurchase Header Archive" extends "Purchase Header Archive"
{
    fields
    {
        field(50010; "HISaWF - Project No."; Code[20])
        {
            Caption = 'aWF - Project No.';
            DataClassification = CustomerContent;
            TableRelation = Job;
        }
        field(50011; "HISaWF - Responsibility Center"; Code[10])
        {
            Caption = 'aWF - Responsibility Center';
            DataClassification = CustomerContent;
            TableRelation = "Responsibility Center";
        }
        field(50012; "HISaWF Amount"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'aWF - Amount';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50013; "HISaWF Status Code"; Integer)
        {
            Caption = 'aWF Status Code';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50014; "HISaWF Status Name"; Text[30])
        {
            Caption = 'aWF Status Name';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50015; "HISaWF Work Package Code"; Code[20])
        {
            Caption = 'aWF Work Package Code';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50016; "HISaWF Part Project Leader"; Code[20])
        {
            Caption = 'aWF Part Project Leader';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50017; "HISaWF Archive"; Boolean)
        {
            Caption = 'aWF Archive';
            DataClassification = CustomerContent;
        }
        field(50020; "HISInvoice Deleted By"; Enum HISInvoiceDeletion)
        {
            Caption = 'Invoice Deleted By';
            DataClassification = CustomerContent;
        }
        field(50060; "HISShip-to Customer No."; Code[20])
        {
            Caption = 'Ship-to Customer No.';
            DataClassification = CustomerContent;
            TableRelation = Customer;
        }
        field(50061; HISShiptoCustomerAddressCode; Code[10])
        {
            Caption = 'Ship-to Customer Address Code';
            DataClassification = CustomerContent;
            TableRelation = "Ship-to Address".Code where("Customer No." = field("HISShip-to Customer No."));
        }
        field(50062; "HISShip-to Vendor No."; Code[20])
        {
            Caption = 'Ship-to Vendor No.';
            DataClassification = CustomerContent;
            TableRelation = Vendor;
        }
        field(50063; "HISShip-to Vendor Address Code"; Code[10])
        {
            Caption = 'Ship-to Vendor Address Code';
            DataClassification = CustomerContent;
            TableRelation = "Order Address".Code where("Vendor No." = field("HISShip-to Vendor No."));
        }
        field(50064; "HISCustomer Reference"; Code[30])
        {
            Caption = 'Customer Reference';
            DataClassification = CustomerContent;
            TableRelation = "HISCustomer Reference"."Customer Reference No.";
        }
        field(50065; "HISReceipt not later than"; Date)
        {
            Caption = 'Receipt not later than';
            DataClassification = CustomerContent;
        }
        field(50077; "HISAudit mandatory"; Boolean)
        {
            Caption = 'Audit mandatory';
            DataClassification = CustomerContent;
        }
        field(50078; "HISCompany Contact No."; Code[20])
        {
            Caption = 'Company Contact No.';
            DataClassification = CustomerContent;
        }
        field(50079; "HISBid Deadline"; Date)
        {
            Caption = 'Bid Deadline';
            DataClassification = CustomerContent;
        }
        field(50080; "HISVendor Quote No."; Text[30])
        {
            Caption = 'Vendor Quote No.';
            DataClassification = CustomerContent;
        }
        field(50100; "HISOrigin E-Mail Date"; DateTime)
        {
            Caption = 'Origin E-Mail Date';
            DataClassification = CustomerContent;
        }
        field(50101; "HISOrigin E-Mail Subject"; Text[50])
        {
            Caption = 'Origin E-Mail Subject';
            DataClassification = CustomerContent;
        }
        field(50105; "HISRemainingPmt Disc. Possible"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Remaining Pmt. Disc. Possible';
            DataClassification = CustomerContent;
        }
    }
}
