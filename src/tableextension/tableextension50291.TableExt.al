tableextension 50291 HIStableextension50291 extends "CRK Cue"
{

    //Unsupported feature: Code Modification on "CountTEAccount(PROCEDURE 1113400002)".

    //procedure CountTEAccount();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    case TEEmployee.AuthorizationAccAndEntry(Employee,TEAccount."Account Group Filter") of
         2: TEAccount.SetRange("Employee-No.",Employee);
         3: TEAccount.SetRange("Employee Authorization",true);
         4: TEAccount.SetRange("Account Group Authorization",true);
    end;

    TESetup.Get;
    if TESetup.Authorization <> TESetup.Authorization::"without limit" then begin
      TEEmployee.Get(Employee);
      if TEEmployee."Subunit Filter" <> '' then
    #11..18
    end else
      TEAccount.SetFilter("Account Group Filter",TEAccount."Account Group Filter");
    NoAccount := TEAccount.Count;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    if not TESetup.Get() then
      exit;

    #1..6
    #8..21
    */
    //end;


    //Unsupported feature: Code Modification on "CountTEAccountFinishEntry(PROCEDURE 1113400003)".

    //procedure CountTEAccountFinishEntry();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    case TEEmployee.AuthorizationAccAndEntry(Employee,TEAccount."Account Group Filter") of
         2: TEAccount.SetRange("Employee-No.",Employee);
         3: TEAccount.SetRange("Employee Authorization",true);
         4: TEAccount.SetRange("Account Group Authorization",true);
    end;
    TESetup.Get;
    if TESetup.Authorization <> TESetup.Authorization::"without limit" then begin
      TEEmployee.Get(Employee);
      if TEEmployee."Subunit Filter" <> '' then begin
    #10..21
    end;
    TEAccount.SetFilter(TEAccount."Account State",'%1|%2',TEAccount."Account State"::"Finish Entry",TEAccount."Account State"::"Factual Proofed");
    NoAccount := TEAccount.Count;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    if not TESetup.Get() then
      exit;

    #1..5

    #7..24
    */
    //end;


    //Unsupported feature: Code Modification on "CountTEAccountPosted(PROCEDURE 1113400005)".

    //procedure CountTEAccountPosted();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    case TEEmployee.AuthorizationAccAndEntry(Employee,TEAccount."Account Group Filter") of
         2: TEAccount.SetRange("Employee-No.",Employee);
         3: TEAccount.SetRange("Employee Authorization",true);
         4: TEAccount.SetRange("Account Group Authorization",true);
    end;
    TESetup.Get;
    if (TEEmployee."Account Group" = '') and (TEEmployee."Permission Group" <> '') then begin
      PermissionGroup.Get(TEEmployee."Permission Group");
      if PermissionGroup."Viewing Right" then begin
    #10..14
      TEAccount.SetFilter("Account Group Filter",TEAccount."Account Group Filter");
    end;
    NoAccount := TEAccount.Count;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    if not TESetup.Get() then
      exit;

    #1..5

    #7..17
    */
    //end;
}

