pageextension 50296 HISpageextension50296 extends "CRK Create Setup Data"
{
    Caption = 'TE Create Setup Data';

    //Unsupported feature: Property Modification (ApplicationArea) on ""CRK Create Setup Data"(Page 5050271)".

    layout
    {
        modify(AcessrightsOpt)
        {
            Caption = 'Access Rights';
        }
        modify(ChartOfAccountCronus)
        {
            ToolTip = 'You can use this to specify whether some general ledger accounts and their posting and VAT posting groups from the standard CRONUS chart of accounts are entered in the document types.';
        }

        //Unsupported feature: Code Modification on "Choose(Control 54).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        UpdatePage;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        UpdatePage();
        */
        //end;

        //Unsupported feature: Property Deletion (ToolTipML) on "Choose(Control 54)".


        //Unsupported feature: Property Deletion (ToolTipML) on "SourceCodeSetupOpt(Control 7)".


        //Unsupported feature: Property Deletion (ToolTipML) on "StandardtextsOpt(Control 11)".


        //Unsupported feature: Property Deletion (ToolTipML) on "AcessrightsOpt(Control 2)".

        addafter(ChartOfAccountCronus)
        {
            field(HISCreateVoucherTypes; CreateVoucherTypes)
            {
                ApplicationArea = All;
                Caption = 'Create Voucher types';
                Enabled = NOT SelectionEnabled;
                ToolTip = 'Demo document types are created and entered in the setup-table and the demo employees.';
            }
        }
    }
    actions
    {
        modify("<Action1900000003>")
        {
            Visible = false;
        }
    }


    //Unsupported feature: Property Modification (Id) on "Choose(Variable 1113400036)".

    //var
    //>>>> ORIGINAL VALUE:
    //Choose : 1113400036;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Choose : 1000;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Id) on "SourceCodeSetupOpt(Variable 1113400035)".

    //var
    //>>>> ORIGINAL VALUE:
    //SourceCodeSetupOpt : 1113400035;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //SourceCodeSetupOpt : 1001;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Id) on "AcessrightsOpt(Variable 1113400034)".

    //var
    //>>>> ORIGINAL VALUE:
    //AcessrightsOpt : 1113400034;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //AcessrightsOpt : 1003;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Id) on "StandardtextsOpt(Variable 1113400033)".

    //var
    //>>>> ORIGINAL VALUE:
    //StandardtextsOpt : 1113400033;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //StandardtextsOpt : 1004;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Id) on "SetupMgt(Variable 1113400027)".

    //var
    //>>>> ORIGINAL VALUE:
    //SetupMgt : 1113400027;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //SetupMgt : 1113400001;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Id) on "SelectionEnabled(Variable 1113400010)".

    //var
    //>>>> ORIGINAL VALUE:
    //SelectionEnabled : 1113400010;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //SelectionEnabled : 1113400056;
    //Variable type has not been exported.

    var
        CreateVoucherTypes: Boolean;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        UpdatePage;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        UpdatePage();
        */
        //end;


        //Unsupported feature: Code Modification on "OnQueryClosePage".

        //trigger OnQueryClosePage(CloseAction: Action): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if CloseAction in [ACTION::OK,ACTION::LookupOK] then begin
          SetupMgt.SetOptions(false,Choose,SourceCodeSetupOpt,AcessrightsOpt,StandardtextsOpt,ChartOfAccountCronus);
          SetupMgt.Run;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if CloseAction in [ACTION::OK,ACTION::LookupOK] then begin
          SetupMgt.SetOptions(false,Choose,SourceCodeSetupOpt,AcessrightsOpt,StandardtextsOpt,ChartOfAccountCronus,CreateVoucherTypes);
          SetupMgt.Run;
        end;
        */
        //end;


        //Unsupported feature: Code Modification on "UpdatePage(PROCEDURE 5)".

        //procedure UpdatePage();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if Choose = Choose::Demodaten then begin
          SelectionEnabled := false;
          SourceCodeSetupOpt := SourceCodeSetupOpt::"Ändern und Hinzufügen";
          StandardtextsOpt := StandardtextsOpt::"Ändern und Hinzufügen";
          AcessrightsOpt := AcessrightsOpt::"Ändern und Hinzufügen";
          ChartOfAccountCronus := true;
        end else begin
          SelectionEnabled := true;
          SourceCodeSetupOpt := SourceCodeSetupOpt::"Hinzufügen";
          StandardtextsOpt := StandardtextsOpt::"Hinzufügen";
          AcessrightsOpt := AcessrightsOpt::"Hinzufügen";
          ChartOfAccountCronus := false;
        end;
        CurrPage.Update(false);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..6
          CreateVoucherTypes := true;
        #7..12
          CreateVoucherTypes := false;
        end;
        CurrPage.Update(false);
        */
        //end;
}

