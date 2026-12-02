// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-08-26  DK      200188890   Umlagerungsauftragsarchiv
table 50104 HISTransferOrderArchiveHeader
{
    Caption = 'Transfer Order Archive Header';
    DataClassification = CustomerContent;
    DrillDownPageId = HISTransferOrderArchiveList;
    LookupPageId = HISTransferOrderArchiveList;
    DataCaptionFields = "No.", "Version No.";

    fields
    {
        // --- Archiv-Schlüsselfelder ---
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
        }
        field(2; "Version No."; Integer)
        {
            Caption = 'Version No.';
        }
        field(3; "Archived Date"; DateTime)
        {
            Caption = 'Archived Date';
        }
        field(4; "Archived By"; Code[50])
        {
            Caption = 'Archived By';
            TableRelation = User."User Name";
            ValidateTableRelation = false;
        }
        // --- Standard Transfer Header Felder ---
        field(10; "Transfer-from Code"; Code[10])
        {
            Caption = 'Transfer-from Code';
            TableRelation = Location;
        }
        field(11; "Transfer-from Name"; Text[100])
        {
            Caption = 'Transfer-from Name';
        }
        field(12; "Transfer-from Name 2"; Text[50])
        {
            Caption = 'Transfer-from Name 2';
        }
        field(13; "Transfer-from Address"; Text[100])
        {
            Caption = 'Transfer-from Address';
        }
        field(14; "Transfer-from Address 2"; Text[50])
        {
            Caption = 'Transfer-from Address 2';
        }
        field(15; "Transfer-from City"; Text[30])
        {
            Caption = 'Transfer-from City';
        }
        field(16; "Transfer-from County"; Text[30])
        {
            Caption = 'Transfer-from County';
        }
        field(17; "Trsf.-from Country/Region Code"; Code[10])
        {
            Caption = 'Trsf.-from Country/Region Code';
            TableRelation = "Country/Region";
        }
        field(18; "Transfer-from Post Code"; Code[20])
        {
            Caption = 'Transfer-from Post Code';
        }
        field(19; "Transfer-from Contact"; Text[100])
        {
            Caption = 'Transfer-from Contact';
        }
        field(20; "Transfer-to Code"; Code[10])
        {
            Caption = 'Transfer-to Code';
            TableRelation = Location;
        }
        field(21; "Transfer-to Name"; Text[100])
        {
            Caption = 'Transfer-to Name';
        }
        field(22; "Transfer-to Name 2"; Text[50])
        {
            Caption = 'Transfer-to Name 2';
        }
        field(23; "Transfer-to Address"; Text[100])
        {
            Caption = 'Transfer-to Address';
        }
        field(24; "Transfer-to Address 2"; Text[50])
        {
            Caption = 'Transfer-to Address 2';
        }
        field(25; "Transfer-to City"; Text[30])
        {
            Caption = 'Transfer-to City';
        }
        field(26; "Transfer-to County"; Text[30])
        {
            Caption = 'Transfer-to County';
        }
        field(27; "Trsf.-to Country/Region Code"; Code[10])
        {
            Caption = 'Trsf.-to Country/Region Code';
            TableRelation = "Country/Region";
        }
        field(28; "Transfer-to Post Code"; Code[20])
        {
            Caption = 'Transfer-to Post Code';
        }
        field(29; "Transfer-to Contact"; Text[100])
        {
            Caption = 'Transfer-to Contact';
        }
        field(30; "In-Transit Code"; Code[10])
        {
            Caption = 'In-Transit Code';
            TableRelation = Location;
        }
        field(31; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
        }
        field(32; "Shipment Date"; Date)
        {
            Caption = 'Shipment Date';
        }
        field(33; "Receipt Date"; Date)
        {
            Caption = 'Receipt Date';
        }
        field(34; Status; Option)
        {
            OptionCaption = 'Open,Released';
            OptionMembers = Open,Released;
            Caption = 'Status';
        }
        field(35; "Shortcut Dimension 1 Code"; Code[20])
        {
            Caption = 'Shortcut Dimension 1 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
        }
        field(36; "Shortcut Dimension 2 Code"; Code[20])
        {
            Caption = 'Shortcut Dimension 2 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
        }
        field(37; "Shipping Agent Code"; Code[10])
        {
            Caption = 'Shipping Agent Code';
            TableRelation = "Shipping Agent";
        }
        field(38; "Shipping Agent Service Code"; Code[10])
        {
            Caption = 'Shipping Agent Service Code';
            TableRelation = "Shipping Agent Services".Code where("Shipping Agent Code" = field("Shipping Agent Code"));
        }
        field(39; "Shipping Time"; DateFormula)
        {
            Caption = 'Shipping Time';
        }
        field(40; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            TableRelation = "No. Series";
        }
        field(41; "Last Shipment No."; Code[20])
        {
            Caption = 'Last Shipment No.';
        }
        field(42; "Last Receipt No."; Code[20])
        {
            Caption = 'Last Receipt No.';
        }
        field(43; "Assigned User ID"; Code[50])
        {
            Caption = 'Assigned User ID';
            TableRelation = User."User Name";
            ValidateTableRelation = false;
        }
        // --- HIS-Erweiterungsfelder (aus TransferHeader.TableExt.al) ---
        field(50000; "HISShip-to Customer No."; Code[20])
        {
            Caption = 'Ship-to Customer No.';
            TableRelation = Customer;
        }
        field(50001; "HISShip-to Customer Address"; Code[20])
        {
            Caption = 'Ship-to Customer Address';
            TableRelation = "Ship-to Address".Code where("Customer No." = field("HISShip-to Customer No."));
        }
        field(50002; HISWorkStatus; Enum HISWorkStatus)
        {
            Caption = 'Work Status';
        }
        field(50010; "HISShipping Contact"; Text[100])
        {
            Caption = 'Shipping Contact';
        }
    }

    keys
    {
        key(PK; "No.", "Version No.")
        {
            Clustered = true;
        }
        key(ShortcutDim2; "Shortcut Dimension 2 Code")
        {
        }
    }
}
