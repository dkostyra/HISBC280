tableextension 50079 HIStableextension50079 extends Contact
{
    // #1..115
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-09  stw     519          New Field added  50000 Vendor No. Filter
    //                                      Call Job Creation without No. Series from here
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GMBH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS453  2022-07-05  DAKO   200075803     New Fields "Creation Date", "Created by"
    // 002 HIS468  2022-08-03  DAKO                 New Fields - "Blocked"
    //                                                         - "No. of Arch. Purch. Quotes"
    //                                                         - "No. of Awards"
    //                                                         - "Last Assignment Job No."
    //                                                         - "Last Assignment Job Name"
    //                                                         - "No. of Arch. Sales Quotes"
    //                                                         - "Audit Result"
    fields
    {
        field(50010; "HISCreation Date"; Date)
        {
            Caption = 'Creation Date';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50011; "HISCreated by"; Code[50])
        {
            Caption = 'Created by';
            DataClassification = EndUserIdentifiableInformation;
            Editable = false;
            TableRelation = User."User Name";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(50012; HISBlocked; Boolean)
        {
            Caption = 'Blocked';
            DataClassification = CustomerContent;
            Description = 'HIS468';
        }
        field(50013; "HISNo. of Arch. Purch. Quotes"; Integer)
        {
            CalcFormula = Count("Purchase Header Archive" WHERE("HISCompany Contact No." = FIELD("No."),
                                                                 "Version No." = CONST(1),
                                                                 "Document Type" = CONST(Quote)));
            Caption = 'No. of Arch. Purch. Quotes';
            Description = 'HIS468';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50014; "HISNo. of Awards"; Integer)
        {
            CalcFormula = Count("Purchase Header Archive" WHERE("HISCompany Contact No." = FIELD("No."),
                                                                 "Version No." = CONST(1),
                                                                 "Document Type" = CONST(Order)));
            Caption = 'No. of Awards';
            Description = 'HIS468';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50015; "HISLast Job No. Sales"; Code[20])
        {
            CalcFormula = Max(Job."No." WHERE("Sell-to Contact No." = FIELD("No.")));
            Caption = 'Last Job No. Sales';
            Description = 'HIS468';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50016; "HISLast Job Name Sales"; Text[100])
        {
            CalcFormula = Lookup(Job.Description WHERE("No." = FIELD("HISLast Job No. Sales")));
            Caption = 'Last Job Name Sales';
            Description = 'HIS468';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50017; "HISNo. of Arch. Sales Quotes"; Integer)
        {
            CalcFormula = Count("Sales Header Archive" WHERE("Document Type" = CONST(Quote),
                                                              "Version No." = CONST(1),
                                                              "HISCompany Contact No." = FIELD("No.")));
            Caption = 'No. of Arch. Sales Quotes';
            Description = 'HIS468';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50018; "HISAudit Result"; Decimal)
        {
            CalcFormula = Average("HISAudit Header".Rating WHERE("Audit Type" = CONST(Contact),
                                                               "Audit Reference" = FIELD("No."),
                                                               "Relevant to Assessment" = CONST(true),
                                                               Date = FIELD("Date Filter"),
                                                               Optional = CONST(false),
                                                               Status = CONST(Released)));
            Caption = 'Audit Result';
            Description = 'HIS468';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50019; "HISOptional Audit Result"; Decimal)
        {
            CalcFormula = Average("HISAudit Header".Rating WHERE("Audit Type" = CONST(Contact),
                                                               "Audit Reference" = FIELD("No."),
                                                               "Relevant to Assessment" = CONST(true),
                                                               Date = FIELD("Date Filter"),
                                                               Optional = CONST(true),
                                                               Status = CONST(Released)));
            Caption = 'Optional Audit Result';
            Description = 'HIS';
            FieldClass = FlowField;
        }
        field(50020; "HISLast Job Date Purchase"; Date)
        {
            CalcFormula = Max("Purch. Inv. Header"."Posting Date" WHERE("KVSPSAJob No." = FILTER(<> ''),
                                                                         "Buy-from Contact No." = FIELD("No.")));
            Caption = 'Last Job Purchase Date';
            Description = 'HIS468';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50021; "HISLast Date Purchase"; Date)
        {
            CalcFormula = Max("Purch. Inv. Header"."Posting Date" WHERE("Buy-from Contact No." = FIELD("No.")));
            FieldClass = FlowField;
        }
        field(50022; "HISLast opt. Audit No."; Integer)
        {
            CalcFormula = Max("HISAudit Header"."No." WHERE("Audit Type" = CONST(Contact),
                                                          "Audit Reference" = FIELD("No."),
                                                          "Relevant to Assessment" = CONST(true),
                                                          Date = FIELD("Date Filter"),
                                                          Optional = CONST(true),
                                                          Status = CONST(Released)));
            Caption = 'Last opt. Audit No.';
            Description = 'HIS';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50023; "HISLast opt. Audit Result"; Decimal)
        {
            CalcFormula = Lookup("HISAudit Header".Rating WHERE("No." = FIELD("HISLast opt. Audit No.")));
            Caption = 'Last opt. Audit Result';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50025; "HISLast Purchase Invoice No."; Code[20])
        {
            CalcFormula = Max("Purch. Inv. Header"."No." WHERE("KVSPSAJob No." = FILTER(<> ''),
                                                                "Buy-from Contact No." = FIELD("No.")));
            Caption = 'Last Purchase Invoice No.';
            Description = 'HIS468';
            Editable = false;
            FieldClass = FlowField;
        }
        field(90000; "HISVendor No. Filter"; Code[20])
        {
            CalcFormula = Lookup("Contact Business Relation"."No." WHERE("Contact No." = FIELD("No."),
                                                                          "Link to Table" = CONST(Vendor)));
            Caption = 'Vendor No. Filter';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
    }


    //Unsupported feature: Code Modification on "OnInsert".

    //trigger OnInsert()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    RMSetup.Get;

    if "No." = '' then begin
    #4..27

    TypeChange;
    SetLastDateTimeModified;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..30

    // HIS453.DAKO++
    "Created by" := UserId;
    "Creation Date" := Today;
    // HIS453.DAKO--
    */
    //end;

    local procedure _HIS_()
    begin
    end;

    local procedure GetLatestJobNoPurch(): Code[20]
    var
        PurchInvHeader: Record "Purch. Inv. Header";
    begin
        PurchInvHeader.SetCurrentKey("Posting Date");
        PurchInvHeader.SetRange("Buy-from Contact No.", "No.");
        PurchInvHeader.SetFilter("KVSPSAJob No.", '<>%1', '');
        if PurchInvHeader.FindLast then
            exit(PurchInvHeader."KVSPSAJob No.")
        else
            exit('');
    end;
}

