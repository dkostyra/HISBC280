tableextension 50413 HIStableextension50413 extends "OM - C/AL History Object"
{

    //Unsupported feature: Code Modification on "AssignedProjectsText(PROCEDURE 1)".

    //procedure AssignedProjectsText();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    SetAssignedProjects(TmpProject);
    if TmpProject.FindSet then
      repeat
        if StrLen(ExitValue + ', ' + TmpProject."No.") < 1024 then
          if ExitValue = '' then
            ExitValue := TmpProject."No."
          else
            ExitValue := ExitValue + ', ' + TmpProject."No.";
      until TmpProject.Next = 0;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    if "Added Date" <> 0D then  //DAKO++
      SetAssignedProjects(TmpProject);
    #2..9
    */
    //end;
}

