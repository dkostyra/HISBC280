tableextension 50150 HISPostedJobDocumentHeader extends KVSPSAPostedJobDocumentHeader
{
    fields
    {
        field(50000; "HISPurchaser Code"; Code[20])
        {
            Caption = 'Purchaser Code';
            DataClassification = CustomerContent;
            Editable = false;
            TableRelation = "Salesperson/Purchaser";
        }
        field(50001; "HISYour order"; Text[20])
        {
            Caption = 'Your order';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50002; "HISOrder No."; Text[20])
        {
            Caption = 'Order No.';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50003; "HISTotal Gross Weight"; Decimal)
        {
            CalcFormula = sum("KVSPSAPosted Job Document Line"."HISTotal Gross Weight" where("Document Type" = field("Document Type"),
                                                                                     "Document No." = field("No."),
                                                                                     Type = const(Item)));
            Caption = 'Total Gross Weight';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50004; "HISShipping Contact"; Text[100])
        {
            Caption = 'Shipping Contact';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50010; "HISShip-to Contact No."; Code[20])
        {
            Caption = 'Ship-to Contact No.';
            DataClassification = CustomerContent;
            Editable = false;
            TableRelation = Contact;
        }
        field(50011; HISJobDescription; Text[100])
        {
            FieldClass = FlowField;
            Caption = 'Job Description';
            CalcFormula = lookup(Job.Description where("No." = field("Job No.")));
            Editable = false;
        }
    }
}
