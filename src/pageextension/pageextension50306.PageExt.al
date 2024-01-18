pageextension 50306 HISpageextension50306 extends "CRK List"
{

    //Unsupported feature: Property Insertion (RefreshOnActivate) on ""CRK List"(Page 5050291)".


    //Unsupported feature: Code Modification on "OnOpenPage".

    //trigger OnOpenPage()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    //Returncode Warranty
    //1 no filter
    //2 Employee
    // 3 Calculate warranty employee
    // 4 calculate warranty group

    FilterGroup(2);
    case TEEmployee.AuthorizationAccAndEntry(Employee2,"Account Group Filter") of
       2: SetRange("Employee-No.",Employee2);
       3: SetRange("Employee Authorization",true);
       4: SetRange("Account Group Authorization",true);
    end;
    if TEEmployee.Get(Employee2) then;
    TESetup.Get;
    if TESetup.Authorization <> TESetup.Authorization::"without limit" then begin
      TEEmployee.Get(Employee2);
      if TEEmployee."Subunit Filter" <> '' then
        SetRange("Sub Unit",TEEmployee."Subunit Filter");
    end;
    SetFilter("Account Group Filter","Account Group Filter");
    FilterGroup(0);

    CalcFields("Account Group Authorization");
    CalcFields("Employee Authorization");
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..6
    if TESetup.Get() then begin
      FilterGroup(2);
      case TEEmployee.AuthorizationAccAndEntry(Employee2,"Account Group Filter") of
         2: SetRange("Employee-No.",Employee2);
         3: SetRange("Employee Authorization",true);
         4: SetRange("Account Group Authorization",true);
      end;
      if TEEmployee.Get(Employee2) then;
      if TESetup.Authorization <> TESetup.Authorization::"without limit" then begin
        TEEmployee.Get(Employee2);
        if TEEmployee."Subunit Filter" <> '' then
          SetRange("Sub Unit",TEEmployee."Subunit Filter");
      end;
      SetFilter("Account Group Filter","Account Group Filter");
      FilterGroup(0);
    end;
    #22..24
    */
    //end;
}

