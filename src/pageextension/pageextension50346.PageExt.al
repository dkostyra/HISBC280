pageextension 50346 HISpageextension50346 extends "Journal/T"
{
    layout
    {
        modify("Employee No.")
        {
            ApplicationArea = All;
        }
        modify("JO/Name")
        {
            ApplicationArea = All;
        }
        modify(FT1)
        {
            ApplicationArea = All;
        }
        modify(FT2)
        {
            ApplicationArea = All;
        }
        modify(FT3)
        {
            ApplicationArea = All;
        }
        modify(FT4)
        {
            ApplicationArea = All;
        }
        modify(FT5)
        {
            ApplicationArea = All;
        }
        modify(FT6)
        {
            ApplicationArea = All;
        }
        modify(ZP1)
        {
            ApplicationArea = All;
        }
        modify(ZP2)
        {
            ApplicationArea = All;
        }
        modify(ZP3)
        {
            ApplicationArea = All;
        }
        modify(ZP4)
        {
            ApplicationArea = All;
        }

        //Unsupported feature: Code Modification on ""Employee No."(Control 2).OnLookup".

        //trigger "(Control 2)()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GuStdServices.TvMultiUserCheck then begin
          LiCount := 0;
          GvEmployee.Reset;
          if GvEmployee.Find('-') then begin
            repeat
              GvEmployee.DeleteAll;
            until GvEmployee.Next = 0;
          end;
          GrEmployee1.Reset;
          GrEmployee1.SetRange(GrEmployee1."All Modules Inactive",false);
        #11..45
            end;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..4
            GvEmployee.DeleteAll;
        #8..48
        */
        //end;
    }
    actions
    {
        modify(Action21)
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action22>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("&Delete")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }


        //Unsupported feature: Code Modification on ""&Delete"(Action 23).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if Confirm(TgText002,false) then begin
          Rec.Reset;
          if Rec.Find('-') then begin
            repeat
              if (Rec."JO/From Date" <> 0D) or
        #6..25
          Rec.SetFilter(Rec."JO/User No.",'<>%1','');
          FilterGroup(0);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if Confirm(TgText002,false) then begin
          Rec.Reset;
          Rec.SetRange(Rec."JO/User No.",UpperCase(UserId));
        #3..28
        */
        //end;
    }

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
        GrSetup.Get('1');
        GrSetup2.Get('1');

        #4..41
        FilterGroup(4);
        Rec.SetFilter(Rec."JO/User No.",'<>%1','');
        FilterGroup(0);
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

        #1..44
        */
        //end;


        //Unsupported feature: Code Modification on "Post(PROCEDURE 1113500001)".

        //procedure Post();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        case GiFormID of
          5056400:
            begin
              GwWindowMain.Open(TgField001 + TgField002);
              Rec.Reset;
              if Rec.Find('-') then begin
                repeat
                  if (Rec."JO/From Date" <> 0D) or
        #9..42
                        GrTimeEntry.SetRange(GrTimeEntry."Current Date",Rec."JO/Current Date");
                        GrTimeEntry.SetRange(GrTimeEntry."Time Account No.",Rec."JO/Time Account No.");
                        if GrTimeEntry.Find('-') then begin
                          repeat
                            GrTimeEntry.DeleteAll;
                          until GrTimeEntry.Next = 0;
                        end;
                        GrTimeEntry.Init;
                        GrTimeEntry."Employee No." := Rec."Employee No.";
        #52..124
              GwWindowMain.Close();
              if Confirm(TgText003,false) then begin
                Rec.Reset;
                if Rec.Find('-') then begin
                  repeat
                    if (Rec."JO/From Date" <> 0D) or
        #131..155
            begin
              GwWindowMain.Open(TgField001 + TgField002);
              Rec.Reset;
              if Rec.Find('-') then begin
                repeat
                  if (Rec."JO/From Date" <> 0D) or
        #162..217
              GwWindowMain.Close();
              if Confirm(TgText003,false) then begin
                Rec.Reset;
                if Rec.Find('-') then begin
                  repeat
                    if (Rec."JO/From Date" <> 0D) or
        #224..245
              FilterGroup(0);
            end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..5
              Rec.SetRange(Rec."JO/User No.",UpperCase(UserId));
        #6..45
                          GrTimeEntry.DeleteAll;
        #49..127
                Rec.SetRange(Rec."JO/User No.",UpperCase(UserId));
        #128..158
              Rec.SetRange(Rec."JO/User No.",UpperCase(UserId));
        #159..220
                Rec.SetRange(Rec."JO/User No.",UpperCase(UserId));
        #221..248
        */
        //end;
}

