pageextension 50440 HISpageextension50440 extends "TP.Evaluate/T"
{

    //Unsupported feature: Property Modification (PageType) on ""TP.Evaluate/T"(Page 5056409)".

    layout
    {
        modify("GcmTABew[1]")
        {
            ApplicationArea = All;
        }
        modify("GnmValBew[1]")
        {
            ApplicationArea = All;
        }
        modify("GcmOrdBew[1]")
        {
            ApplicationArea = All;
        }
        modify("GcmTaskBew[1]")
        {
            ApplicationArea = All;
        }
        modify("GcmDim1Bew[1]")
        {
            ApplicationArea = All;
        }
        modify("GcmDim2Bew[1]")
        {
            ApplicationArea = All;
        }
        modify("GcmDim3Bew[1]")
        {
            ApplicationArea = All;
        }
        modify("GcmDim4Bew[1]")
        {
            ApplicationArea = All;
        }
        modify("GbmSicBew[1]")
        {
            ApplicationArea = All;
        }
        modify("GcmTABew[2]")
        {
            ApplicationArea = All;
        }
        modify("GnmValBew[2]")
        {
            ApplicationArea = All;
        }
        modify("GcmOrdBew[2]")
        {
            ApplicationArea = All;
        }
        modify("GcmTaskBew[2]")
        {
            ApplicationArea = All;
        }
        modify("GcmDim1Bew[2]")
        {
            ApplicationArea = All;
        }
        modify("GcmDim2Bew[2]")
        {
            ApplicationArea = All;
        }
        modify("GcmDim3Bew[2]")
        {
            ApplicationArea = All;
        }
        modify("GcmDim4Bew[2]")
        {
            ApplicationArea = All;
        }
        modify("GbmSicBew[2]")
        {
            ApplicationArea = All;
        }
        modify("GcmTABew[3]")
        {
            ApplicationArea = All;
        }
        modify("GnmValBew[3]")
        {
            ApplicationArea = All;
        }
        modify("GcmOrdBew[3]")
        {
            ApplicationArea = All;
        }
        modify("GcmTaskBew[3]")
        {
            ApplicationArea = All;
        }
        modify("GcmDim1Bew[3]")
        {
            ApplicationArea = All;
        }
        modify("GcmDim2Bew[3]")
        {
            ApplicationArea = All;
        }
        modify("GcmDim3Bew[3]")
        {
            ApplicationArea = All;
        }
        modify("GcmDim4Bew[3]")
        {
            ApplicationArea = All;
        }
        modify("GbmSicBew[3]")
        {
            ApplicationArea = All;
        }
        modify("GcmTABew[4]")
        {
            ApplicationArea = All;
        }
        modify("GnmValBew[4]")
        {
            ApplicationArea = All;
        }
        modify("GcmOrdBew[4]")
        {
            ApplicationArea = All;
        }
        modify("GcmTaskBew[4]")
        {
            ApplicationArea = All;
        }
        modify("GcmDim1Bew[4]")
        {
            ApplicationArea = All;
        }
        modify("GcmDim2Bew[4]")
        {
            ApplicationArea = All;
        }
        modify("GcmDim3Bew[4]")
        {
            ApplicationArea = All;
        }
        modify("GcmDim4Bew[4]")
        {
            ApplicationArea = All;
        }
        modify("GbmSicBew[4]")
        {
            ApplicationArea = All;
        }
    }
    var
        GuStdServices: Codeunit "StandardServices/T";

    var
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GrSetup2.Get('1');
        GtFDCTitle11 := TgField001 + ' 1';
        GtFDCTitle21 := TgField002 + ' 1';
        #4..94
        if GrSetup2."TP/Default Text Dim.4" <> '' then begin
          GtFDCTitle64 := GrSetup2."TP/Default Text Dim.4" + ' 4';
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        GuStdServices.TvUserPermissionCheckPage(CurrPage.ObjectId(false),GoPermissionType);
        if GoPermissionType = GoPermissionType::read then begin
          CurrPage.Editable(false);
          GbPermissionEnabled := false;
        end else begin
          GbPermissionEnabled := true;
        end;

        #1..97
        */
        //end;
}

