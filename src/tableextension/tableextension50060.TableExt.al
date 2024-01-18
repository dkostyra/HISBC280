tableextension 50060 HIStableextension50060 extends "Assembly Header"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-09  stw     920          Insert new fields
    //                                       50000 "Total Cost Amount" (Decimal)
    //                                       50001 "Total Weight" (Decimal)
    // 
    // Hörmann: InitSparePartQuantity, Extend OnDelete
    fields
    {


        //Unsupported feature: Code Modification on "Quantity(Field 40).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        CheckIsNotAsmToOrder;
        TestStatusOpen;

        #4..15
        AssemblyHeaderReserve.VerifyQuantity(Rec,xRec);

        ClearCurrentFieldNum(FieldNo(Quantity));
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..18
        // HIS.DAKO++
        if CurrFieldNo = FieldNo(Quantity) then
          InitSparePartQuantity;
        // HIS.DAKO--
        */
        //end;


        //Unsupported feature: Code Modification on ""Quantity to Assemble"(Field 46).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        SetCurrentFieldNum(FieldNo("Quantity to Assemble"));
        RoundQty("Quantity to Assemble");
        if "Quantity to Assemble" > "Remaining Quantity" then
        #4..9
        Validate("Quantity to Assemble (Base)",CalcBaseQty("Quantity to Assemble"));
        AssemblyLineMgt.UpdateAssemblyLines(Rec,xRec,FieldNo("Quantity to Assemble"),false,CurrFieldNo,CurrentFieldNum);
        ClearCurrentFieldNum(FieldNo("Quantity to Assemble"));
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..12

        // HIS.DAKO++
        if CurrFieldNo = FieldNo("Quantity to Assemble") then
          InitSparePartQuantity;
        // HIS.DAKO--
        */
        //end;
        field(50000; "HISTotal Cost Amount"; Decimal)
        {
            AutoFormatType = 1;
            CalcFormula = Sum ("Assembly Line"."Cost Amount" WHERE ("Document Type" = FIELD ("Document Type"),
                                                                   "Document No." = FIELD ("No.")));
            Caption = 'Total Cost Amount';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50001; "HISTotal Weight"; Decimal)
        {
            CalcFormula = Sum ("Assembly Line"."Total Weight" WHERE ("Document Type" = FIELD ("Document Type"),
                                                                    "Document No." = FIELD ("No.")));
            Caption = 'Total Weight';
            DecimalPlaces = 0 : 5;
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
    }


    //Unsupported feature: Code Insertion (VariableCollection) on "OnDelete".

    //trigger (Variable: _HIS_)()
    //Parameters and return type have not been exported.
    //begin
    /*
    */
    //end;


    //Unsupported feature: Code Modification on "OnDelete".

    //trigger OnDelete()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    CheckIsNotAsmToOrder;

    AssemblyHeaderReserve.DeleteLine(Rec);
    CalcFields("Reserved Qty. (Base)");
    TestField("Reserved Qty. (Base)",0);

    DeleteAssemblyLines;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..7
    // HIS.DAKO++
    AssSparePart.SetRange("No.","No.");
    AssSparePart.DeleteAll;
    // HIS.DAKO--
    */
    //end;

    local procedure InitSparePartQuantity()
    var
        AssemblySparePart: Record "Assembly Spare Part";
    begin
        // HIS.DAKO++
        AssemblySparePart.SetRange("No.", "No.");
        AssemblySparePart.SetRange(Type, AssemblySparePart.Type::"Spare Part");
        if AssemblySparePart.FindSet(true, false) then
            repeat
                AssemblySparePart."Total Quantity" := "Quantity to Assemble (Base)" * AssemblySparePart.Quantity;
                AssemblySparePart.Modify;
            until AssemblySparePart.Next = 0;
        // HIS.DAKO--
    end;

    var
        _HIS_: Boolean;
        AssSparePart: Record "Assembly Spare Part";
}

