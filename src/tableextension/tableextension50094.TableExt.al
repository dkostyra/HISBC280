tableextension 50094 HIStableextension50094 extends "Nonstock Item"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSTECHNIK GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS263  2021-05-18  DAKO    200050702    New Fields
    //                                             - "Description 2"
    //                                             - "Vendor Name"
    //                                             - "GTIN"
    //                                             - "Obsolete"
    //                                             - "Import Date"
    //                                             - "Treated"
    //                                             New Key Created DateTime,"Treated"
    fields
    {
        field(50000; "HISDescription 2"; Text[50])
        {
            Caption = 'Description 2';
            DataClassification = CustomerContent;
            Description = 'HIS';
        }
        field(50001; "HISVendor Name"; Text[100])
        {
            CalcFormula = Lookup(Vendor.Name WHERE("No." = FIELD("Vendor No.")));
            Caption = 'Vendor Name';
            Description = 'HIS';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50002; HISGTIN; Text[20])
        {
            Caption = 'GTIN';
            DataClassification = CustomerContent;
            Description = 'HIS';
        }
        field(50003; HISObsolete; Boolean)
        {
            Caption = 'Obsolete';
            DataClassification = CustomerContent;
            Description = 'HIS';
        }
        field(50004; HISTreated; Boolean)
        {
            Caption = 'Treated';
            DataClassification = CustomerContent;
            Description = 'HIS';
        }
        field(50010; "HISCreation DateTime"; DateTime)
        {
            Caption = 'Creation DateTime';
            DataClassification = CustomerContent;
            Description = 'HIS';
            Editable = false;
        }
        field(50020; "HISQty. per Unit of Measure"; Decimal)
        {
            Caption = 'Qty. per Unit of Measure';
            DataClassification = CustomerContent;
            Description = 'HIS';
        }
    }
    // keys
    // {
    //     key(Key1; "Creation DateTime", Treated)
    //     {
    //     }
    // }
}

