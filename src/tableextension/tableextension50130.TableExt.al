tableextension 50130 HIStableextension50130 extends "KVSPSAJob Account"
{
    // #1..31
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-10-26  stw     1593         Fixes for BC14 (UserID Length)
    //                         74           new field: 50000 "Amt. Rcd. Not Inv. (LCY)"
    //                         153          Extend Status with Lost
    fields
    {
        // modify("Creation UserID")
        // {

        //     //Unsupported feature: Property Modification (Data type) on ""Creation UserID"(Field 72)".

        //     TableRelation = User."User Name";

        //     //Unsupported feature: Property Insertion (ValidateTableRelation) on ""Creation UserID"(Field 72)".


        //     //Unsupported feature: Property Insertion (TestTableRelation) on ""Creation UserID"(Field 72)".


        //     //Unsupported feature: Property Insertion (DataClassification) on ""Creation UserID"(Field 72)".

        //     Description = 'KVS: Fix length, TableRelations, Dataclassification';
        // }
        // modify("Job Status Filter")
        // {
        //     OptionCaption = 'Planning,Quote,Open,Completed,,,,,Lost';

        //     //Unsupported feature: Property Modification (OptionString) on ""Job Status Filter"(Field 75)".

        //     Description = 'KVS Extend Status with Lost';
        // }
        // modify("Last UserID Modified")
        // {

        //     //Unsupported feature: Property Modification (Data type) on ""Last UserID Modified"(Field 76)".

        //     TableRelation = User."User Name";

        //     //Unsupported feature: Property Insertion (ValidateTableRelation) on ""Last UserID Modified"(Field 76)".


        //     //Unsupported feature: Property Insertion (TestTableRelation) on ""Last UserID Modified"(Field 76)".


        //     //Unsupported feature: Property Insertion (DataClassification) on ""Last UserID Modified"(Field 76)".

        //     Description = 'KVS: Fix length, TableRelations, Dataclassification';
        // }
        field(50000; "HISAmt. Rcd. Not Inv. (LCY)"; Decimal)
        {
            CalcFormula = Sum("Purchase Line"."A. Rcd. Not Inv. Ex. VAT (LCY)" WHERE("Document Type" = CONST(Order),
                                                                                      "KVSPSAJob Account No." = FIELD("No."),
                                                                                      "KVSPSAJob Account No." = FIELD(FILTER(Totaling)),
                                                                                      "Job No." = FIELD("Job Filter"),
                                                                                      "Shortcut Dimension 1 Code" = FIELD("Global Dimension 1 Filter"),
                                                                                      "Shortcut Dimension 2 Code" = FIELD("Global Dimension 2 Filter"),
                                                                                      "Planned Receipt Date" = FIELD("Date Filter")));
            Caption = 'Amount Received Not Invoiced (LCY)';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}

