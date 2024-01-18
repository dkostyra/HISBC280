pageextension 50479 HISpageextension50479 extends "CompGoalPotStructTreeCard/TM"
{
    layout
    {
        modify(StructureNo1)
        {
            ApplicationArea = All;
        }
        modify(Structure1Description)
        {
            ApplicationArea = All;
        }
        modify(Structure1Description2)
        {
            ApplicationArea = All;
        }
        modify(StructureNo2)
        {
            ApplicationArea = All;
        }
        modify(Structure2Description)
        {
            ApplicationArea = All;
        }
        modify(Structure2Description2)
        {
            ApplicationArea = All;
        }
        modify(StructureNo3)
        {
            ApplicationArea = All;
        }
        modify(Structure3Description)
        {
            ApplicationArea = All;
        }
        modify(Structure3Description2)
        {
            ApplicationArea = All;
        }
        modify(StructureNo4)
        {
            ApplicationArea = All;
        }
        modify(Structure4Description)
        {
            ApplicationArea = All;
        }
        modify(Structure4Description2)
        {
            ApplicationArea = All;
        }
        modify(StructureNo5)
        {
            ApplicationArea = All;
        }
        modify(Structure5Description)
        {
            ApplicationArea = All;
        }
        modify(Structure5Description2)
        {
            ApplicationArea = All;
        }
        modify(StructureNo6)
        {
            ApplicationArea = All;
        }
        modify(Structure6Description)
        {
            ApplicationArea = All;
        }
        modify(Structure6Description2)
        {
            ApplicationArea = All;
        }
        modify(StructureNo7)
        {
            ApplicationArea = All;
        }
        modify(Structure7Description)
        {
            ApplicationArea = All;
        }
        modify(Structure7Description2)
        {
            ApplicationArea = All;
        }
        modify(StructureNo8)
        {
            ApplicationArea = All;
        }
        modify(Structure8Description)
        {
            ApplicationArea = All;
        }
        modify(Structure8Description2)
        {
            ApplicationArea = All;
        }
        modify(CompGoalPotType)
        {
            ApplicationArea = All;
        }
        modify(Description)
        {
            ApplicationArea = All;
        }
        modify(Description2)
        {
            ApplicationArea = All;
        }
        modify(RecordDateModify)
        {
            ApplicationArea = All;
        }
        modify(RecordTimeModify)
        {
            ApplicationArea = All;
        }
        modify(RecordUserNoModify)
        {
            ApplicationArea = All;
        }
    }
    actions
    {
        modify("<Action20>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }

        //Unsupported feature: Code Modification on ""<Action20>"(Action 1113500005).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GiRecordCounter := 0;
        GcUserID := UpperCase(UserId);
        if GcUserID = '' then
          GcUserID := '4711';

        GrVarRec.Reset;
        if GrVarRec.Find('-') then begin
          repeat
            GrVarRec.DeleteAll;
          until GrVarRec.Next = 0;
        end;

        GrCGPAssTemp.Reset;
        #14..40
        end else begin
          Message(TgText001);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..7
          GrVarRec.DeleteAll;
        #11..43
        */
        //end;
    }

    var
        GuStdServices: Codeunit "StandardServices/T";

    var
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;

    var
        TgError999: Label 'Modifying not allowed for this user';


        //Unsupported feature: Code Insertion on "OnDeleteRecord".

        //trigger OnDeleteRecord(): Boolean
        //begin
        /*
        if GoPermissionType = GoPermissionType::read then begin
          Error(TgError999);
        end;
        */
        //end;


        //Unsupported feature: Code Insertion on "OnModifyRecord".

        //trigger OnModifyRecord(): Boolean
        //begin
        /*
        if GoPermissionType = GoPermissionType::read then begin
          Error(TgError999);
        end;
        */
        //end;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GuApplServices.TMUserAccessCheck('P5056708');

        GrSetupTM.Get('1');

        #5..169
          GbStructureLevelDescr2_7 := false;
          GbStructureLevelDescr2_8 := false;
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
        #2..172
        */
        //end;
}

