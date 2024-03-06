#pragma implicitwith disable
pageextension 50003 "HISSalespersons/Purchasers" extends "Salespersons/Purchasers"
{
    // #1..27
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS059  2020-02-06  DAKO    100050377    New Field E-Mail
    // 002 HIS064  2020-03-12  DAKO    #100045064   Filter on Field "Blocked"
    layout
    {
        //addafter("Signature Text Code")
        addafter("Phone No.")
        {
            field("HISE-Mail"; Rec."E-Mail")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field(HISBlocked; Rec.Blocked)
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
    }

    //Unsupported feature: Code Modification on "OnOpenPage".

    //trigger OnOpenPage()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    CRMIntegrationEnabled := CRMIntegrationManagement.IsCRMIntegrationEnabled;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    CRMIntegrationEnabled := CRMIntegrationManagement.IsCRMIntegrationEnabled;
    // HIS064.dako++
    SetRange(Blocked,false);
    // HIS064.dako--
    */
    //end;
}

#pragma implicitwith restore
