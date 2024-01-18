pageextension 50620 HISpageextension50620 extends "aWF - To-do List"
{
    // #1..47
    // 
    // HIS.DAKO OnDeleteRecord check User Setup

    var
        C_HIS_NoDeletionErr: Label 'It is not possible to delete To-Do''s in this page. Please contact your Administrator.';


        //Unsupported feature: Code Insertion on "OnDeleteRecord".

        //trigger OnDeleteRecord(): Boolean
        //var
        //_HISLoc_: Integer;
        //UserSetupLoc: Record "User Setup";
        //begin
        /*
        // HIS194.DAKO++
        UserSetupLoc.Get(UserId);
        if not UserSetupLoc."Allow aWF To-Do deletion" then
          Error(C_HIS_NoDeletionErr);
        // HIS194.DAKO--
        */
        //end;
}

