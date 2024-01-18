pageextension 50627 HISpageextension50627 extends "aWF - To-do Grp. X. View Subf"
{
    // #1..21
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-23  stw     645          New Field: Todo."Employee Name"
    //                                      Code added in OnAfterGetRecord
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS194  2021-03-01  DAKO    200044074    Check User Setup on Delete
    layout
    {
        addafter("Todo.""Employee Code""")
        {
            field("Todo.""Employee Name"""; Todo."Employee Name")
            {
                Caption = 'Employee Name';
                Description = 'KVS New';
                DrillDown = false;
                Editable = false;
            }
        }
    }

    var
        TextDelErr: Label 'You have no permission to delete this record. Please contact your Administrator.';


        //Unsupported feature: Code Modification on "OnAfterGetRecord".

        //trigger OnAfterGetRecord()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if "Temp Level" = 0 then begin
          "Temp Level" := 1;
          exit;
        #4..14
          ActiveStyleExpr := false;
        end;
        DescriptionIndent := "Temp Level" - 1;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..17

        // START KVS001.stw
        if Todo."Employee Code" <> '' then begin
          Todo.CalcFields("Employee Name");
        end;
        // STOP KVS001.stw
        */
        //end;


        //Unsupported feature: Code Insertion on "OnDeleteRecord".

        //trigger OnDeleteRecord(): Boolean
        //var
        //_HISLoc_: Boolean;
        //UserSetupLoc: Record "User Setup";
        //begin
        /*
        // HIS197.DAKO++
        if UserSetupLoc.Get(UserId) then
          if not UserSetupLoc."Allow aWF To-Do deletion" then
            Error(TextDelErr);
        // HIS197.DAKO--
        */
        //end;
}

