pageextension 50003 HISpageextension50003 extends "Salespersons/Purchasers"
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
        addafter("Signature Text Code")
        {
            field("HISE-Mail"; "E-Mail")
            {
                Description = 'HIS New';
            }
            field(HISBlocked; Blocked)
            {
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

