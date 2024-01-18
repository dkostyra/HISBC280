pageextension 50642 HISpageextension50642 extends "CDC Purch. Invoice Match"
{
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 001 2022-02-16  PSC   HOER46-5    Global added: PurchReceiptLinesVisible
    //                                   Visibility "PurchReceiptLinesVisible" added to PagePart PurchReceiptLines
    //                                   Code added
    layout
    {
        modify(ReceiptLines)
        {
            Visible = PurchReceiptLinesVisible;
            Enabled = PurchReceiptLinesVisible;
        }
    }

    var
        _KVSLoc_: Boolean;
        CDCDocumentCategoryLoc: Record "CDC Document Category";

    var
        _KVSV_: Boolean;
        [InDataSet]
        PurchReceiptLinesVisible: Boolean;


        //Unsupported feature: Code Insertion (VariableCollection) on "OnOpenPage".

        //trigger (Variable: _KVSLoc_)()
        //Parameters and return type have not been exported.
        //begin
        /*
        */
        //end;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        FilterGroup := 2;
        SetRecFilter;
        FilterGroup := 0;
        #4..73

        CurrPage.DocumentLines.PAGE.SetDocument(Rec);
        CurrPage.DocumentLines.PAGE.UpdatePage;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..76

        // Start KVS001.psc
        PurchReceiptLinesVisible := not (CDCDocumentCategoryLoc.Get("Document Category Code") and (CDCDocumentCategoryLoc."Document Type" = CDCDocumentCategoryLoc."Document Type"::"Order Confirmation"));
        // Stop KVS001.psc
        */
        //end;
}

