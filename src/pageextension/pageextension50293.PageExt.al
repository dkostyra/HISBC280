pageextension 50293 HISpageextension50293 extends "CRK Posted Account"
{
    // #1..13
    // 
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GMBH
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-10  DAKO (mr 539)     ECM Bridge
    layout
    {
        addafter(CalcBalanced)
        {
            field(HISBarcode; Barcode)
            {
                Description = 'ECM';
            }
        }
        addafter(Posting)
        {
            part(QueryPart; HitlistByPart)
            {
                Caption = 'DMS-Documents';
                Description = 'ECM';
                Visible = false;
            }
        }
        addafter(Control1113400017)
        {
            part(FilePlan; FilePlan)
            {
                Caption = 'File Plan';
                Description = 'ECM';
                Visible = false;
            }
        }
    }

    var
        _ECMLoc_: Boolean;
        ECMManagementLoc: Codeunit "ECM Management";

    var
        _ECM_: Boolean;
        [InDataSet]
        FilePlanActive: Boolean;
        [InDataSet]
        QueryActive: Boolean;


        //Unsupported feature: Code Modification on "OnAfterGetRecord".

        //trigger OnAfterGetRecord()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if "Document-Type" = "Document-Type"::"Credit Memo" then begin
          CurrPage.Caption(CreditMemosText);
        end else begin
          CurrPage.Caption(AccountsText);
        end;

        ShowAllDocsEnabled := DocScanHook.PostedAccountHasDocuments(Rec);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..7
        // START ECM001.stw
        if FilePlanActive then
          CurrPage.FilePlan.PAGE.InitECMBridge(TableName,GetPosition(false),0,0,false,CurrPage.ObjectId);
        if QueryActive then
          CurrPage.QueryPart.PAGE.InitECMBridge(TableName,GetPosition(false), 0,CurrPage.ObjectId);
        // STOP ECM001.stw
        */
        //end;


        //Unsupported feature: Code Insertion on "OnNextRecord".

        //trigger OnNextRecord()
        //Parameters and return type have not been exported.
        //begin
        /*
        // START ECM001.stw
        Next(Steps);
        if FilePlanActive then begin
          CurrPage.FilePlan.PAGE.InitECMBridge(TableName,GetPosition(false),0,0,true,CurrPage.ObjectId);
          CurrPage.FilePlan.PAGE.ArchiveActionFileplan();
        end;
        if QueryActive then begin
          CurrPage.QueryPart.PAGE.InitECMBridge(TableName,GetPosition(false),0,CurrPage.ObjectId);
          CurrPage.QueryPart.PAGE.QueryAction();
        end;
        exit(Steps);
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
        //Returncode Warranty
        //1 no filter
        //2 Employee
        #4..22
        CalcFields("Employee Authorization");

        SetFieldVisibilities();
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..25

        // START ECM001.stw
        FilePlanActive := ECMManagementLoc.ECMActive(DATABASE::"CRK Posted Account",2);
        QueryActive := ECMManagementLoc.ECMActive(DATABASE::"CRK Posted Account",1);
        // STOP ECM001.stw
        */
        //end;
}

