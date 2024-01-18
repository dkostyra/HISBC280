tableextension 50226 HIStableextension50226 extends "Issued P.Ord. Conf. Rem. Hdr."
{

    //Unsupported feature: Code Modification on "OnDelete".

    //trigger OnDelete()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    TestField("No. Printed");
    LockTable;
    IssuePurchOrdConfRem.DeleteIssuedPOrdConfRemLines(Rec);

    PurchOrdConfRemCommentLine.Reset;
    PurchOrdConfRemCommentLine.SetRange("Document Type", PurchOrdConfRemCommentLine."Document Type"::"Issued P.Ord. Conf. Rem.");
    PurchOrdConfRemCommentLine.SetRange("No.", "No.");
    PurchOrdConfRemCommentLine.DeleteAll;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    // HIS.DAKO++
    if "No. Printed" = 0 then
      if not Confirm(txtNoPrinted,false,"No.") then
        TestField("No. Printed");
    // HIS.DAKO--
    #2..8
    */
    //end;

    var
        txtNoPrinted: Label 'The Document was not printed. Do you want to delete %1 anyway?';
}

