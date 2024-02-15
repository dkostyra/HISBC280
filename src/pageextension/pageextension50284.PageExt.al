#pragma implicitwith disable
pageextension 50284 HISpageextension50284 extends "CRK Voucher Type Card"
{
    layout
    {

        //Unsupported feature: Property Modification (Level) on ""Charge Quotient Job"(Control 1113400030)".


        //Unsupported feature: Property Modification (Level) on ""Chargable To Job"(Control 1113400026)".


        //Unsupported feature: Property Modification (Level) on ""Job Cost Method"(Control 5025852)".


        //Unsupported feature: Property Modification (Level) on ""Find Job Res. Price"(Control 5025853)".


        //Unsupported feature: Property Modification (Level) on ""Not Chargeable In Job"(Control 5025851)".


        //Unsupported feature: Property Modification (Level) on ""Job Item Price Calculation"(Control 1113400024)".


        //Unsupported feature: Property Modification (Level) on ""Job Item"(Control 1113400054)".


        //Unsupported feature: Property Modification (Level) on ""Job Item Variant Code"(Control 1113400025)".


        //Unsupported feature: Property Modification (Level) on ""Job Resource"(Control 1113400015)".


        //Unsupported feature: Property Modification (Name) on ""Maximum Amount"(Control 1113400034)".


        //Unsupported feature: Property Modification (SourceExpr) on ""Maximum Amount"(Control 1113400034)".


        //Unsupported feature: Property Modification (Name) on "Key(Control 1113400032)".


        //Unsupported feature: Property Modification (SourceExpr) on "Key(Control 1113400032)".


        //Unsupported feature: Property Modification (ImplicitType) on "Key(Control 1113400032)".


        //Unsupported feature: Property Modification (Name) on ""Hour Calculation"(Control 1113400028)".


        //Unsupported feature: Property Modification (SourceExpr) on ""Hour Calculation"(Control 1113400028)".


        //Unsupported feature: Property Modification (Name) on ""Rounding Factor Hours"(Control 1113400020)".


        //Unsupported feature: Property Modification (SourceExpr) on ""Rounding Factor Hours"(Control 1113400020)".

        // modify("Job No./Customer")
        // {
        //     Visible = false;
        // }
        // modify("Task Code")
        // {
        //     Visible = false;
        // }
        // modify("Phase Code")
        // {
        //     Visible = false;
        // }
        // modify("Work Package Code")
        // {
        //     Visible = false;
        // }
        // modify("Additional Voucher Type")
        // {
        //     Visible = false;
        // }
        // modify("Additional VT. Calculation")
        // {
        //     Visible = false;
        // }
        // modify("Maximal Quantity")
        // {
        //     Visible = false;
        // }

        //Unsupported feature: Property Deletion (Editable) on ""Maximum Amount"(Control 1113400034)".

        // modify(Split)
        // {
        //     Visible = false;
        // }

        //Unsupported feature: Code Insertion on "Split(Control 1113400032)".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //begin
        /*
        CheckRates();
        */
        //end;

        //Unsupported feature: Property Deletion (Editable) on "Key(Control 1113400032)".

        addafter(Blocked)
        {
            field(HISShowAtDocumentEntry; Rec.ShowAtDocumentEntry)
            {
                ApplicationArea = All;
                ToolTip = 'This tick can be used to determine whether or not this document type is displayed in the selection when entering the document type.';
            }
        }
        addafter("Amount To Charge")
        {
            field("HISAdditional Voucher Type"; Rec."Additional Voucher Type")
            {
                ApplicationArea = All;
                Importance = Promoted;
            }
            field("HISAdditional VT. Calculation"; Rec."Additional VT. Calculation")
            {
                ApplicationArea = All;

                trigger OnValidate()
                begin
                    CheckRates();
                end;
            }
        }
        addafter("Maximum Amount")
        {
            field("HISMaximum Amount"; Rec."Maximum Amount")
            {
                ApplicationArea = All;
                //Editable = "Maximum AmountEditable";
            }
        }
        addafter("Key")
        {
            field(HISKey; Rec."Key")
            {
                ApplicationArea = All;
                //Editable = KeyEditable;
            }
        }
        addafter("Hour Calculation")
        {
            group(HISJob)
            {
                Caption = 'Job';
            }

            field("HISJob No./Customer"; Rec."Job No./Customer")
            {
                ApplicationArea = All;
            }
            field("HISJob Task"; Rec."Job Task")
            {
                ApplicationArea = All;
            }

            field("HISWork Package Code"; Rec."KVSPSATC Work Package Code")
            {
                ApplicationArea = KVSPSABasic;
            }
        }
        //     moveafter("Amount To Charge"; "Maximum Amount")
        //     moveafter(Split; "Rounding Factor Hours")
        //     moveafter("Hour Calculation"; "Hour Calculation")
        //     moveafter("Rounding Factor Hours"; "Chargable To Job")
        // }
    }

#pragma implicitwith restore
}
