pageextension 50436 HISpageextension50436 extends "TP.Planning/T"
{

    //Unsupported feature: Property Modification (PageType) on ""TP.Planning/T"(Page 5056405)".

    layout
    {
        modify(GcAbsDay1)
        {
            ApplicationArea = All;
        }
        modify(GcAbsDay2)
        {
            ApplicationArea = All;
        }
        modify(GcAbsDay3)
        {
            ApplicationArea = All;
        }
        modify(GcAbsDay4)
        {
            ApplicationArea = All;
        }
        modify(GcSpecDay)
        {
            ApplicationArea = All;
        }
        modify(GcCalHoli)
        {
            ApplicationArea = All;
        }
        modify(GcCalHoliIndiv)
        {
            ApplicationArea = All;
        }
        modify(GcCalSpec1)
        {
            ApplicationArea = All;
        }
        modify(GcOrgGroup)
        {
            ApplicationArea = All;
        }
        modify("GcmCASEDea[1]")
        {
            ApplicationArea = All;
        }
        modify("GcmCASEDea[2]")
        {
            ApplicationArea = All;
        }
        modify("GcmCASEDea[3]")
        {
            ApplicationArea = All;
        }
        modify("GcmCASEDea[4]")
        {
            ApplicationArea = All;
        }
        modify(GbCASEPlanProcActiv)
        {
            ApplicationArea = All;
        }
        modify(GcDObjPlanned)
        {
            ApplicationArea = All;
        }
        modify(GcAlternative)
        {
            ApplicationArea = All;
        }
        modify(GcDObjProcessed)
        {
            ApplicationArea = All;
        }
        modify(GcGridTar)
        {
            ApplicationArea = All;
        }
        modify(GcGridSpec)
        {
            ApplicationArea = All;
        }
        modify(GcGridSupple)
        {
            ApplicationArea = All;
        }
        modify(GbFlexTime)
        {
            ApplicationArea = All;
        }
        modify(GbAutoDea)
        {
            ApplicationArea = All;
        }
        modify("GimRelCome[1]")
        {
            ApplicationArea = All;
        }
        modify("GimRelCome[2]")
        {
            ApplicationArea = All;
        }
        modify("GimRelLeave[1]")
        {
            ApplicationArea = All;
        }
        modify("GimRelLeave[2]")
        {
            ApplicationArea = All;
        }

        //Unsupported feature: Code Insertion on "GcAbsDay1(Control 6)".

        //trigger OnLookup(var Text: Text): Boolean
        //begin
        /*
        GrTimeAcc.Reset;
        GrTimeAcc.SetRange(GrTimeAcc."Class (General)",GrTimeAcc."Class (General)"::"Absent Day");
        if GbAbsDayInsertTM then begin
          GrTimeAcc.SetRange(GrTimeAcc."Time Manager: insert allowed",true);
        end;
        if UpperCase(UserId) <> '' then begin
          GrUserLine.Reset;
          GrUserLine.SetRange(GrUserLine."User No.",UpperCase(UserId));
          if GrUserLine.Find('-') then begin
            if GrUserLine."Filter Time Accounts" <> '' then begin
              GrTimeAcc.SetFilter(GrTimeAcc."No.",GrUserLine."Filter Time Accounts");
            end;
          end;
        end;
        if PAGE.RunModal(5056321,GrTimeAcc) = ACTION::LookupOK then begin
          GcAbsDay1 := GrTimeAcc."No.";
        end;

        GcAbsDay2 := GcAbsDay1;
        */
        //end;


        //Unsupported feature: Code Insertion (VariableCollection) on "GcAbsDay1(Control 6).OnValidate".

        //trigger (Variable: LbFound)()
        //Parameters and return type have not been exported.
        //begin
        /*
        */
        //end;


        //Unsupported feature: Code Modification on "GcAbsDay1(Control 6).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GbDEATimeAccTM then begin
          if GrTimeAcc.Get(GcAbsDay1) then begin
            if not GrTimeAcc."Time Manager: insert allowed" then begin
              GcAbsDay1 := '';
              Error(TgError001);
            end;
          end;
        end;
        if GcAbsDay1 <> '' then begin
          GcAbsDay2 := GcAbsDay1;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if GbAbsDayInsertTM then begin
          if not GbAbsDayDeleteTM then begin
            if (GcAbsDayOld1 <> '') and (GcAbsDay1 <> GcAbsDayOld1) then begin
              GcAbsDay1 := GcAbsDayOld1;
              Error(TgError002);
            end;
            if GcAbsDay1 <> '' then begin
              if GrTimeAcc.Get(GcAbsDay1) then begin
                if not GrTimeAcc."Time Manager: insert allowed" then begin
                  GcAbsDay1 := GcAbsDayOld1;
                  Error(TgError001);
                end;
              end;
            end;
          end else begin
            if (GcAbsDayOld1 <> '') and (GcAbsDay1 <> GcAbsDayOld1) then begin
              if GrTimeAcc.Get(GcAbsDayOld1) then begin
                if not GrTimeAcc."Time Manager: delete allowed" then begin
                  GcAbsDay1 := GcAbsDayOld1;
                  Error(TgError002);
                end;
              end;
            end;
            if GcAbsDay1 <> '' then begin
              if GrTimeAcc.Get(GcAbsDay1) then begin
                if not GrTimeAcc."Time Manager: insert allowed" then begin
                  GcAbsDay1 := GcAbsDayOld1;
                  Error(TgError001);
                end;
              end;
            end;
          end;
        end else begin
          if GbAbsDayDeleteTM then begin
            if (GcAbsDayOld1 <> '') and (GcAbsDay1 <> GcAbsDayOld1) then begin
              if GrTimeAcc.Get(GcAbsDayOld1) then begin
                if not GrTimeAcc."Time Manager: delete allowed" then begin
                  GcAbsDay1 := GcAbsDayOld1;
                  Error(TgError002);
                end;
              end;
        #6..9
          if UpperCase(UserId) <> '' then begin
            GrTimeAcc.Reset;
            GrTimeAcc.SetRange(GrTimeAcc."Class (General)",GrTimeAcc."Class (General)"::"Absent Day");

            GrUserLine.Reset;
            GrUserLine.SetRange(GrUserLine."User No.",UpperCase(UserId));
            if GrUserLine.Find('-') then begin
              if GrUserLine."Filter Time Accounts" <> '' then begin
                GrTimeAcc.SetFilter(GrTimeAcc."No.",GrUserLine."Filter Time Accounts");
              end;
            end;
            LbFound := false;
            if GrTimeAcc.Find('-') then begin
              repeat
                if GrTimeAcc."No." = GcAbsDay1 then begin
                  LbFound := true;
                end;
              until (GrTimeAcc.Next = 0) or (LbFound);
            end;
            if not LbFound then begin
        #4..8

        if GcAbsDay1 <> GcAbsDayOld1 then begin
          GcAbsDay2 := GcAbsDay1;
        end;
        */
        //end;

        //Unsupported feature: Property Deletion (TableRelation) on "GcAbsDay1(Control 6)".



        //Unsupported feature: Code Insertion on "GcAbsDay2(Control 7)".

        //trigger OnLookup(var Text: Text): Boolean
        //begin
        /*
        GrTimeAcc.Reset;
        GrTimeAcc.SetRange(GrTimeAcc."Class (General)",GrTimeAcc."Class (General)"::"Absent Day");
        if GbAbsDayInsertTM then begin
          GrTimeAcc.SetRange(GrTimeAcc."Time Manager: insert allowed",true);
        end;
        if UpperCase(UserId) <> '' then begin
          GrUserLine.Reset;
          GrUserLine.SetRange(GrUserLine."User No.",UpperCase(UserId));
          if GrUserLine.Find('-') then begin
            if GrUserLine."Filter Time Accounts" <> '' then begin
              GrTimeAcc.SetFilter(GrTimeAcc."No.",GrUserLine."Filter Time Accounts");
            end;
          end;
        end;
        if PAGE.RunModal(5056321,GrTimeAcc) = ACTION::LookupOK then begin
          GcAbsDay2 := GrTimeAcc."No.";
        end;
        */
        //end;


        //Unsupported feature: Code Insertion (VariableCollection) on "GcAbsDay2(Control 7).OnValidate".

        //trigger (Variable: LbFound)()
        //Parameters and return type have not been exported.
        //begin
        /*
        */
        //end;


        //Unsupported feature: Code Modification on "GcAbsDay2(Control 7).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GbDEATimeAccTM then begin
          if GrTimeAcc.Get(GcAbsDay2) then begin
            if not GrTimeAcc."Time Manager: insert allowed" then begin
              GcAbsDay2 := '';
              Error(TgError001);
            end;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if GbAbsDayInsertTM then begin
          if not GbAbsDayDeleteTM then begin
            if (GcAbsDayOld2 <> '') and (GcAbsDay2 <> GcAbsDayOld2) then begin
              GcAbsDay2 := GcAbsDayOld2;
              Error(TgError002);
            end;
            if GcAbsDay2 <> '' then begin
              if GrTimeAcc.Get(GcAbsDay2) then begin
                if not GrTimeAcc."Time Manager: insert allowed" then begin
                  GcAbsDay2 := GcAbsDayOld2;
                  Error(TgError001);
                end;
              end;
            end;
          end else begin
            if (GcAbsDayOld2 <> '') and (GcAbsDay2 <> GcAbsDayOld2) then begin
              if GrTimeAcc.Get(GcAbsDayOld2) then begin
                if not GrTimeAcc."Time Manager: delete allowed" then begin
                  GcAbsDay2 := GcAbsDayOld2;
                  Error(TgError002);
                end;
              end;
            end;
            if GcAbsDay2 <> '' then begin
              if GrTimeAcc.Get(GcAbsDay2) then begin
                if not GrTimeAcc."Time Manager: insert allowed" then begin
                  GcAbsDay2 := GcAbsDayOld2;
                  Error(TgError001);
                end;
              end;
            end;
          end;
        end else begin
          if GbAbsDayDeleteTM then begin
            if (GcAbsDayOld2 <> '') and (GcAbsDay2 <> GcAbsDayOld2) then begin
              if GrTimeAcc.Get(GcAbsDayOld2) then begin
                if not GrTimeAcc."Time Manager: delete allowed" then begin
                  GcAbsDay2 := GcAbsDayOld2;
                  Error(TgError002);
                end;
              end;
        #6..8
        if GcAbsDay2 <> '' then begin
          if UpperCase(UserId) <> '' then begin
            GrTimeAcc.Reset;
            GrTimeAcc.SetRange(GrTimeAcc."Class (General)",GrTimeAcc."Class (General)"::"Absent Day");

            GrUserLine.Reset;
            GrUserLine.SetRange(GrUserLine."User No.",UpperCase(UserId));
            if GrUserLine.Find('-') then begin
              if GrUserLine."Filter Time Accounts" <> '' then begin
                GrTimeAcc.SetFilter(GrTimeAcc."No.",GrUserLine."Filter Time Accounts");
              end;
            end;
            LbFound := false;
            if GrTimeAcc.Find('-') then begin
              repeat
                if GrTimeAcc."No." = GcAbsDay2 then begin
                  LbFound := true;
                end;
              until (GrTimeAcc.Next = 0) or (LbFound);
            end;
            if not LbFound then begin
        #4..8
        */
        //end;

        //Unsupported feature: Property Deletion (TableRelation) on "GcAbsDay2(Control 7)".



        //Unsupported feature: Code Insertion on "GcAbsDay3(Control 35)".

        //trigger OnLookup(var Text: Text): Boolean
        //begin
        /*
        GrTimeAcc.Reset;
        GrTimeAcc.SetRange(GrTimeAcc."Class (General)",GrTimeAcc."Class (General)"::"Absent Day");
        if GbAbsDayInsertTM then begin
          GrTimeAcc.SetRange(GrTimeAcc."Time Manager: insert allowed",true);
        end;
        if UpperCase(UserId) <> '' then begin
          GrUserLine.Reset;
          GrUserLine.SetRange(GrUserLine."User No.",UpperCase(UserId));
          if GrUserLine.Find('-') then begin
            if GrUserLine."Filter Time Accounts" <> '' then begin
              GrTimeAcc.SetFilter(GrTimeAcc."No.",GrUserLine."Filter Time Accounts");
            end;
          end;
        end;
        if PAGE.RunModal(5056321,GrTimeAcc) = ACTION::LookupOK then begin
          GcAbsDay3 := GrTimeAcc."No.";
        end;

        GcAbsDay4 := GcAbsDay3;
        */
        //end;


        //Unsupported feature: Code Insertion (VariableCollection) on "GcAbsDay3(Control 35).OnValidate".

        //trigger (Variable: LbFound)()
        //Parameters and return type have not been exported.
        //begin
        /*
        */
        //end;


        //Unsupported feature: Code Modification on "GcAbsDay3(Control 35).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GbDEATimeAccTM then begin
          if GrTimeAcc.Get(GcAbsDay3) then begin
            if not GrTimeAcc."Time Manager: insert allowed" then begin
              GcAbsDay3 := '';
              Error(TgError001);
            end;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if GbAbsDayInsertTM then begin
          if not GbAbsDayDeleteTM then begin
            if (GcAbsDayOld3 <> '') and (GcAbsDay3 <> GcAbsDayOld3) then begin
              GcAbsDay3 := GcAbsDayOld3;
              Error(TgError002);
            end;
            if GcAbsDay3 <> '' then begin
              if GrTimeAcc.Get(GcAbsDay3) then begin
                if not GrTimeAcc."Time Manager: insert allowed" then begin
                  GcAbsDay3 := GcAbsDayOld3;
                  Error(TgError001);
                end;
              end;
            end;
          end else begin
            if (GcAbsDayOld3 <> '') and (GcAbsDay3 <> GcAbsDayOld3) then begin
              if GrTimeAcc.Get(GcAbsDayOld3) then begin
                if not GrTimeAcc."Time Manager: delete allowed" then begin
                  GcAbsDay3 := GcAbsDayOld3;
                  Error(TgError002);
                end;
              end;
            end;
            if GcAbsDay3 <> '' then begin
              if GrTimeAcc.Get(GcAbsDay3) then begin
                if not GrTimeAcc."Time Manager: insert allowed" then begin
                  GcAbsDay3 := GcAbsDayOld3;
                  Error(TgError001);
                end;
              end;
            end;
          end;
        end else begin
          if GbAbsDayDeleteTM then begin
            if (GcAbsDayOld3 <> '') and (GcAbsDay3 <> GcAbsDayOld3) then begin
              if GrTimeAcc.Get(GcAbsDayOld3) then begin
                if not GrTimeAcc."Time Manager: delete allowed" then begin
                  GcAbsDay3 := GcAbsDayOld3;
                  Error(TgError002);
                end;
              end;
        #6..8
        if GcAbsDay3 <> '' then begin
          if UpperCase(UserId) <> '' then begin
            GrTimeAcc.Reset;
            GrTimeAcc.SetRange(GrTimeAcc."Class (General)",GrTimeAcc."Class (General)"::"Absent Day");

            GrUserLine.Reset;
            GrUserLine.SetRange(GrUserLine."User No.",UpperCase(UserId));
            if GrUserLine.Find('-') then begin
              if GrUserLine."Filter Time Accounts" <> '' then begin
                GrTimeAcc.SetFilter(GrTimeAcc."No.",GrUserLine."Filter Time Accounts");
              end;
            end;
            LbFound := false;
            if GrTimeAcc.Find('-') then begin
              repeat
                if GrTimeAcc."No." = GcAbsDay3 then begin
                  LbFound := true;
                end;
              until (GrTimeAcc.Next = 0) or (LbFound);
            end;
            if not LbFound then begin
        #4..8

        GcAbsDay4 := GcAbsDay3;
        */
        //end;

        //Unsupported feature: Property Deletion (TableRelation) on "GcAbsDay3(Control 35)".



        //Unsupported feature: Code Insertion on "GcAbsDay4(Control 36)".

        //trigger OnLookup(var Text: Text): Boolean
        //begin
        /*
        GrTimeAcc.Reset;
        GrTimeAcc.SetRange(GrTimeAcc."Class (General)",GrTimeAcc."Class (General)"::"Absent Day");
        if GbAbsDayInsertTM then begin
          GrTimeAcc.SetRange(GrTimeAcc."Time Manager: insert allowed",true);
        end;
        if UpperCase(UserId) <> '' then begin
          GrUserLine.Reset;
          GrUserLine.SetRange(GrUserLine."User No.",UpperCase(UserId));
          if GrUserLine.Find('-') then begin
            if GrUserLine."Filter Time Accounts" <> '' then begin
              GrTimeAcc.SetFilter(GrTimeAcc."No.",GrUserLine."Filter Time Accounts");
            end;
          end;
        end;
        if PAGE.RunModal(5056321,GrTimeAcc) = ACTION::LookupOK then begin
          GcAbsDay4 := GrTimeAcc."No.";
        end;
        */
        //end;


        //Unsupported feature: Code Insertion (VariableCollection) on "GcAbsDay4(Control 36).OnValidate".

        //trigger (Variable: LbFound)()
        //Parameters and return type have not been exported.
        //begin
        /*
        */
        //end;


        //Unsupported feature: Code Modification on "GcAbsDay4(Control 36).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GbDEATimeAccTM then begin
          if GrTimeAcc.Get(GcAbsDay4) then begin
            if not GrTimeAcc."Time Manager: insert allowed" then begin
              GcAbsDay4 := '';
              Error(TgError001);
            end;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if GbAbsDayInsertTM then begin
          if not GbAbsDayDeleteTM then begin
            if (GcAbsDayOld4 <> '') and (GcAbsDay4 <> GcAbsDayOld4) then begin
              GcAbsDay4 := GcAbsDayOld4;
              Error(TgError002);
            end;
            if GcAbsDay4 <> '' then begin
              if GrTimeAcc.Get(GcAbsDay4) then begin
                if not GrTimeAcc."Time Manager: insert allowed" then begin
                  GcAbsDay4 := GcAbsDayOld4;
                  Error(TgError001);
                end;
              end;
            end;
          end else begin
            if (GcAbsDayOld4 <> '') and (GcAbsDay4 <> GcAbsDayOld4) then begin
              if GrTimeAcc.Get(GcAbsDayOld4) then begin
                if not GrTimeAcc."Time Manager: delete allowed" then begin
                  GcAbsDay4 := GcAbsDayOld4;
                  Error(TgError002);
                end;
              end;
            end;
            if GcAbsDay4 <> '' then begin
              if GrTimeAcc.Get(GcAbsDay4) then begin
                if not GrTimeAcc."Time Manager: insert allowed" then begin
                  GcAbsDay4 := GcAbsDayOld4;
                  Error(TgError001);
                end;
              end;
            end;
          end;
        end else begin
          if GbAbsDayDeleteTM then begin
            if (GcAbsDayOld4 <> '') and (GcAbsDay4 <> GcAbsDayOld4) then begin
              if GrTimeAcc.Get(GcAbsDayOld4) then begin
                if not GrTimeAcc."Time Manager: delete allowed" then begin
                  GcAbsDay4 := GcAbsDayOld4;
                  Error(TgError002);
                end;
              end;
        #6..8
        if GcAbsDay4 <> '' then begin
          if UpperCase(UserId) <> '' then begin
            GrTimeAcc.Reset;
            GrTimeAcc.SetRange(GrTimeAcc."Class (General)",GrTimeAcc."Class (General)"::"Absent Day");

            GrUserLine.Reset;
            GrUserLine.SetRange(GrUserLine."User No.",UpperCase(UserId));
            if GrUserLine.Find('-') then begin
              if GrUserLine."Filter Time Accounts" <> '' then begin
                GrTimeAcc.SetFilter(GrTimeAcc."No.",GrUserLine."Filter Time Accounts");
              end;
            end;
            LbFound := false;
            if GrTimeAcc.Find('-') then begin
              repeat
                if GrTimeAcc."No." = GcAbsDay4 then begin
                  LbFound := true;
                end;
              until (GrTimeAcc.Next = 0) or (LbFound);
            end;
            if not LbFound then begin
        #4..8
        */
        //end;

        //Unsupported feature: Property Deletion (TableRelation) on "GcAbsDay4(Control 36)".

    }

    var
        LbFound: Boolean;

    var
        LbFound: Boolean;

    var
        LbFound: Boolean;

    var
        LbFound: Boolean;


        //Unsupported feature: Property Modification (Subtype) on "GrUserLine(Variable 1113500000)".

        //var
        //>>>> ORIGINAL VALUE:
        //GrUserLine : "User Line/T";
        //Variable type has not been exported.
        //>>>> MODIFIED VALUE:
        //GrUserLine : "User Line Vol.1/T";
        //Variable type has not been exported.

    var
        GuStdServices: Codeunit "StandardServices/T";

    var
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;

    var
        GcAbsDayOld1: Code[10];
        GcAbsDayOld2: Code[10];
        GcAbsDayOld3: Code[10];
        GcAbsDayOld4: Code[10];

    var
        GbAbsDayInsertTM: Boolean;
        GbAbsDayDeleteTM: Boolean;

    var
        TgError002: Label 'Deleting this time account is blocked for this user!';


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if UpperCase(UserId) <> '' then begin
          GrUserLine.Reset;
          GrUserLine.SetRange(GrUserLine."User No.",UpperCase(UserId));
          if GrUserLine.Find('-') then begin
            GbDEATimeAccTM := GrUserLine."EP/Abs.Day Insert Time Manager";
          end;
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

        #1..4
            GbAbsDayInsertTM := GrUserLine."EP/Abs.Day Insert Time Manager";
            GbAbsDayDeleteTM := GrUserLine."EP/Abs.Day Delete Time Manager";
          end;
        end;
        */
        //end;

        //Unsupported feature: Parameter Insertion (Parameter: PcAbsDay1) (ParameterCollection) on "Def(PROCEDURE 1)".


        //Unsupported feature: Parameter Insertion (Parameter: PcAbsDay2) (ParameterCollection) on "Def(PROCEDURE 1)".


        //Unsupported feature: Parameter Insertion (Parameter: PcAbsDay3) (ParameterCollection) on "Def(PROCEDURE 1)".


        //Unsupported feature: Parameter Insertion (Parameter: PcAbsDay4) (ParameterCollection) on "Def(PROCEDURE 1)".



        //Unsupported feature: Code Modification on "Def(PROCEDURE 1)".

        //procedure Def();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GcDObjPlanned := PcDObjPlanned;
        GcAlternative := PcAlternative;
        GcDObjProcessed := PcDObjProcessed;
        GcAbsDay1 := PcAbsDay1;
        GcAbsDay2 := PcAbsDay2;
        GcAbsDay3 := PcAbsDay3;
        GcAbsDay4 := PcAbsDay4;
        GcSpecDay := PcSpecDay;
        GcGridTar := PcGridTar;
        GcGridSpec := PcGridSpec;
        #11..20
          GimRelCome[LiI] := PimRelCome[LiI];
          GimRelLeave[LiI] := PimRelLeave[LiI];
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..7
        GcAbsDayOld1 := PcAbsDay1;
        GcAbsDayOld2 := PcAbsDay2;
        GcAbsDayOld3 := PcAbsDay3;
        GcAbsDayOld4 := PcAbsDay4;
        #8..23
        */
        //end;

        //Unsupported feature: Deletion (ParameterCollection) on "Def(PROCEDURE 1).PcAbsDay1(Parameter 1113500003)".


        //Unsupported feature: Deletion (ParameterCollection) on "Def(PROCEDURE 1).PcAbsDay2(Parameter 1113500004)".


        //Unsupported feature: Deletion (ParameterCollection) on "Def(PROCEDURE 1).PcAbsDay3(Parameter 1113500005)".


        //Unsupported feature: Deletion (ParameterCollection) on "Def(PROCEDURE 1).PcAbsDay4(Parameter 1113500006)".

}

