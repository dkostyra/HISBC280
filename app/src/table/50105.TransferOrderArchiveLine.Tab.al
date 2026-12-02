// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-08-26  DK      200188890   Umlagerungsauftragsarchiv
table 50105 HISTransferOrderArchiveLine
{
    Caption = 'Transfer Order Archive Line';
    DataClassification = CustomerContent;

    fields
    {
        // --- Archiv-Schlüsselfelder ---
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = HISTransferOrderArchiveHeader."No.";
        }
        field(2; "Version No."; Integer)
        {
            Caption = 'Version No.';
        }
        field(3; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        // --- Standard Transfer Line Felder ---
        field(10; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(11; Quantity; Decimal)
        {
            Caption = 'Quantity';
        }
        field(12; "Unit of Measure"; Text[50])
        {
            Caption = 'Unit of Measure';
        }
        field(13; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            TableRelation = "Item Unit of Measure".Code where("Item No." = field("Item No."));
        }
        field(14; "Qty. to Ship"; Decimal)
        {
            Caption = 'Qty. to Ship';
        }
        field(15; "Qty. Shipped"; Decimal)
        {
            Caption = 'Qty. Shipped';
        }
        field(16; "Qty. to Receive"; Decimal)
        {
            Caption = 'Qty. to Receive';
        }
        field(17; "Qty. Received"; Decimal)
        {
            Caption = 'Qty. Received';
        }
        field(18; "Transfer-from Code"; Code[10])
        {
            Caption = 'Transfer-from Code';
            TableRelation = Location;
        }
        field(19; "Transfer-to Code"; Code[10])
        {
            Caption = 'Transfer-to Code';
            TableRelation = Location;
        }
        field(20; "In-Transit Code"; Code[10])
        {
            Caption = 'In-Transit Code';
            TableRelation = Location;
        }
        field(21; "Shipment Date"; Date)
        {
            Caption = 'Shipment Date';
        }
        field(22; "Receipt Date"; Date)
        {
            Caption = 'Receipt Date';
        }
        field(23; Description; Text[100])
        {
            Caption = 'Description';
        }
        field(24; "Description 2"; Text[50])
        {
            Caption = 'Description 2';
        }
        field(25; "Shortcut Dimension 1 Code"; Code[20])
        {
            Caption = 'Shortcut Dimension 1 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
        }
        field(26; "Shortcut Dimension 2 Code"; Code[20])
        {
            Caption = 'Shortcut Dimension 2 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
        }
        field(27; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
        }
        field(28; "Qty. per Unit of Measure"; Decimal)
        {
            Caption = 'Qty. per Unit of Measure';
        }
        field(29; "Quantity (Base)"; Decimal)
        {
            Caption = 'Quantity (Base)';
        }
        field(30; "Qty. to Ship (Base)"; Decimal)
        {
            Caption = 'Qty. to Ship (Base)';
        }
        field(31; "Qty. Shipped (Base)"; Decimal)
        {
            Caption = 'Qty. Shipped (Base)';
        }
        field(32; "Qty. to Receive (Base)"; Decimal)
        {
            Caption = 'Qty. to Receive (Base)';
        }
        field(33; "Qty. Received (Base)"; Decimal)
        {
            Caption = 'Qty. Received (Base)';
        }
        field(34; "Shipping Agent Code"; Code[10])
        {
            Caption = 'Shipping Agent Code';
            TableRelation = "Shipping Agent";
        }
        field(35; "Shipping Agent Service Code"; Code[10])
        {
            Caption = 'Shipping Agent Service Code';
            TableRelation = "Shipping Agent Services".Code where("Shipping Agent Code" = field("Shipping Agent Code"));
        }
        field(36; "Shipping Time"; DateFormula)
        {
            Caption = 'Shipping Time';
        }
        // --- KVSPSA-Felder (aus KUMAVISION project) ---
        field(5025850; KVSPSAJobNo; Code[20])
        {
            Caption = 'Job No.';
            TableRelation = Job;
        }
        field(5025851; KVSPSAWorkPackageCode; Code[20])
        {
            Caption = 'Work Package Code';
        }
        field(5025852; KVSPSAPhaseCode; Code[20])
        {
            Caption = 'Phase Code';
        }
        field(5025853; KVSPSATaskCode; Code[20])
        {
            Caption = 'Task Code';
        }
        field(5025854; KVSPSAStepCode; Code[20])
        {
            Caption = 'Step Code';
        }
        field(5025855; KVSPSABudgetLineNo; Integer)
        {
            Caption = 'Budget Line No.';
        }
        // --- HIS-Erweiterungsfelder (aus TransferLine.TableExt.al) ---
        field(50000; "HISShip-to Customer No."; Code[20])
        {
            Caption = 'Ship-to Customer No.';
            TableRelation = Customer;
        }
        field(50001; "HISShip-to Address Code"; Code[20])
        {
            Caption = 'Ship-to Address Code';
            TableRelation = "Ship-to Address" where("Customer No." = field("HISShip-to Customer No."));
        }
        field(50002; "HISKVSPSATo-Do No."; Code[20])
        {
            Caption = 'To-Do No.';
        }
        field(50010; "HISPosition No."; Code[20])
        {
            Caption = 'Position No.';
        }
        field(50011; "HISError/Notice"; Text[250])
        {
            Caption = 'Error/Notice';
        }
    }

    keys
    {
        key(PK; "Document No.", "Version No.", "Line No.")
        {
            Clustered = true;
        }
        key(JobBudgetLine; KVSPSAJobNo, KVSPSABudgetLineNo, "Document No.")
        {
        }
    }
}
