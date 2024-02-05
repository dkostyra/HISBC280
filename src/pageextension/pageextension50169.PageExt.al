#pragma implicitwith disable
pageextension 50169 HISpageextension50169 extends "Purchase Order Archives"
{
    // #1..11
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ECMModule
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-30  stw     1594         Implemented ECM Back Again
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GMBH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS275  2021-06-14  DAKO    200047823    New Field "Posting Description"
    // 002 HIS     2021-11-10  DAKO    (LUDU 774)   Added FilePlan
    layout
    {
        addafter("Due Date")
        {
            field("HISPosting Description"; Rec."Posting Description")
            {
                Description = 'HIS New';
                ApplicationArea = ALl;
            }
        }
        // ToDo : ECM File Plan Integration
        // addafter(Control1905767507)
        // {
        //     part(FilePlan; HISFilePlan)
        //     {
        //         Caption = 'File Plan';
        //         Description = 'ECM';
        //     }
        // }
    }

    var
        _ECMLoc_: Boolean;
    //ECMManagementLoc: Codeunit "HISECM Management";

    var
        _ECM_: Boolean;
        FilePlanActive: Boolean;


    //Unsupported feature: Code Insertion on "OnAfterGetCurrRecord".

    //trigger OnAfterGetCurrRecord()
    //begin
    /*
    // START ECM001.stw
    if FilePlanActive then begin
      CurrPage.FilePlan.PAGE.InitECMBridge(TableName,GetPosition(false),0,0,true,CurrPage.ObjectId);
      CurrPage.FilePlan.PAGE.ArchiveActionFileplan();
    end;
    // STOP ECM001.stw
    */
    //end;


    //Unsupported feature: Code Insertion (VariableCollection) on "OnOpenPage".

    //trigger (Variable: _ECMLoc_)()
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
    SetSecurityFilterOnRespCenter;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    SetSecurityFilterOnRespCenter;

    // START ECM001.stw
    FilePlanActive := ECMManagementLoc.ECMActive(DATABASE::"Purchase Header Archive",2);
    // STOP ECM001.stw
    */
    //end;
}

#pragma implicitwith restore

