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
            CalcFormula = count("Purchase Header Archive" where("HISCompany Contact No." = field("No."),
                                                                 "Version No." = const(1),
                                                                 "Document Type" = const(Quote)));
            Caption = 'No. of Arch. Purch. Quotes';
            Description = 'HIS468';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50014; "HISNo. of Awards"; Integer)
        {
            CalcFormula = count("Purchase Header Archive" where("HISCompany Contact No." = field("No."),
                                                                 "Version No." = const(1),
                                                                 "Document Type" = const(Order)));
            Caption = 'No. of Awards';
            Description = 'HIS468';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50015; "HISLast Job No. Sales"; Code[20])
        {
            CalcFormula = max(Job."No." where("Sell-to Contact No." = field("No.")));
            Caption = 'Last Job No. Sales';
            Description = 'HIS468';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50016; "HISLast Job Name Sales"; Text[100])
        {
            CalcFormula = lookup(Job.Description where("No." = field("HISLast Job No. Sales")));
            Caption = 'Last Job Name Sales';
            Description = 'HIS468';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50017; "HISNo. of Arch. Sales Quotes"; Integer)
        {
            CalcFormula = count("Sales Header Archive" where("Document Type" = const(Quote),
                                                              "Version No." = const(1),
                                                              "HISCompany Contact No." = field("No.")));
            Caption = 'No. of Arch. Sales Quotes';
            Description = 'HIS468';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50018; "HISAudit Result"; Decimal)
        {
            CalcFormula = average("HISAudit Header".Rating where("Audit Type" = const(Contact),
                                                               "Audit Reference" = field("No."),
                                                               "Relevant to Assessment" = const(true),
                                                               Date = field("Date Filter"),
                                                               Optional = const(false),
                                                               Status = const(Released)));
            Caption = 'Audit Result';
            Description = 'HIS468';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50019; "HISOptional Audit Result"; Decimal)
        {
            CalcFormula = average("HISAudit Header".Rating where("Audit Type" = const(Contact),
                                                               "Audit Reference" = field("No."),
                                                               "Relevant to Assessment" = const(true),
                                                               Date = field("Date Filter"),
                                                               Optional = const(true),
                                                               Status = const(Released)));
            Caption = 'Optional Audit Result';
            Description = 'HIS';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50020; "HISLast Job Date Purchase"; Date)
        {
            CalcFormula = max("Purch. Inv. Header"."Posting Date" where("KVSPSAJob No." = filter(<> ''),
                                                                         "Buy-from Contact No." = field("No.")));
            Caption = 'Last Job Purchase Date';
            Description = 'HIS468';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50021; "HISLast Date Purchase"; Date)
        {
            CalcFormula = max("Purch. Inv. Header"."Posting Date" where("Buy-from Contact No." = field("No.")));
            Caption = 'HISLast Date Purchase';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50022; "HISLast opt. Audit No."; Integer)
        {
            CalcFormula = max("HISAudit Header"."No." where("Audit Type" = const(Contact),
                                                          "Audit Reference" = field("No."),
                                                          "Relevant to Assessment" = const(true),
                                                          Date = field("Date Filter"),
                                                          Optional = const(true),
                                                          Status = const(Released)));
            Caption = 'Last opt. Audit No.';
            Description = 'HIS';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50023; "HISLast opt. Audit Result"; Decimal)
        {
            CalcFormula = lookup("HISAudit Header".Rating where("No." = field("HISLast opt. Audit No.")));
            Caption = 'Last opt. Audit Result';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50025; "HISLast Purchase Invoice No."; Code[20])
        {
            CalcFormula = max("Purch. Inv. Header"."No." where("KVSPSAJob No." = filter(<> ''),
                                                                "Buy-from Contact No." = field("No.")));
            Caption = 'Last Purchase Invoice No.';
            Description = 'HIS468';
            Editable = false;
            FieldClass = FlowField;
        }
        field(90000; "HISVendor No. Filter"; Code[20])
        {
            CalcFormula = lookup("Contact Business Relation"."No." where("Contact No." = field("No."),
                                                                          "Link to Table" = const(Vendor)));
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
        if PurchInvHeader.FindLast() then
            exit(PurchInvHeader."KVSPSAJob No.")
        else
            exit('');
    end;
}
