tableextension 50150 HIStableextension50150 extends KVSPSAPostedJobDocumentHeader
{
    // #1..54
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-12  stw     195          New Field 90000 "Job No. Filter" Code20
    //                         932          Insert new fields
    //                                       50000 "Purchaser Code" (Code10)
    //                                       50001 "Your order" (Text20)
    //                                       50002 "Order No." (Text20)
    //                                       50003 "Total gross weight" (Decimal)
    //                                       50004 "Shipping Contact" (Text50)
    //                         1053         Insert new field 152 "Job Description" (Text50) (in PSA Range!)
    //                         1593         Add Ship-To Contact No. from HIS
    fields
    {
        field(152; "HISJob Description"; Text[100])
        {
            CalcFormula = lookup(Job.Description where("No." = field("Job No.")));
            Caption = 'Job Description';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50000; "HISPurchaser Code"; Code[20])
        {
            Caption = 'Purchaser Code';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
            TableRelation = "Salesperson/Purchaser";
        }
        field(50001; "HISYour order"; Text[20])
        {
            Caption = 'Your order';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50002; "HISOrder No."; Text[20])
        {
            Caption = 'Order No.';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50003; "HISTotal Gross Weight"; Decimal)
        {
            CalcFormula = sum("KVSPSAPosted Job Document Line"."HISTotal Gross Weight" where("Document Type" = field("Document Type"),
                                                                                     "Document No." = field("No."),
                                                                                     Type = const(Item)));
            Caption = 'Total Gross Weight';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50004; "HISShipping Contact"; Text[100])
        {
            Caption = 'Shipping Contact';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50010; "HISShip-to Contact No."; Code[20])
        {
            Caption = 'Ship-to Contact No.';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
            TableRelation = Contact;
        }
        field(90000; "HISJob No. Filter"; Code[20])
        {
            CalcFormula = lookup(KVSPSAPostedJobDocumentHeader."Job No." where("Job No." = field("Job No.")));
            Caption = 'Job No. Filter';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}
