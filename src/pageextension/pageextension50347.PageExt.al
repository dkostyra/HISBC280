pageextension 50347 HISpageextension50347 extends "Employee List Info 1/T"
{
    layout
    {
        modify(GID1)
        {
            ApplicationArea = All;
        }
        modify(GID2)
        {
            ApplicationArea = All;
        }
        modify(GID3)
        {
            ApplicationArea = All;
        }
        modify(GIDPLANCONT)
        {
            ApplicationArea = All;
        }
        modify(GID4)
        {
            ApplicationArea = All;
        }
        modify(GID5)
        {
            ApplicationArea = All;
        }
        modify(GID6)
        {
            ApplicationArea = All;
        }
        modify(GID7)
        {
            ApplicationArea = All;
        }
        modify(GID8)
        {
            ApplicationArea = All;
        }
        modify(GID9)
        {
            ApplicationArea = All;
        }
        modify(GID10)
        {
            ApplicationArea = All;
        }
        modify(GID11)
        {
            ApplicationArea = All;
        }
        modify(GID12)
        {
            ApplicationArea = All;
        }
        modify(GID13)
        {
            ApplicationArea = All;
        }
        modify(GID14)
        {
            ApplicationArea = All;
        }
        modify(GID15)
        {
            ApplicationArea = All;
        }
        modify(GID16)
        {
            ApplicationArea = All;
        }
        modify(GID17)
        {
            ApplicationArea = All;
        }
        modify(GID18)
        {
            ApplicationArea = All;
        }
        modify(GID19)
        {
            ApplicationArea = All;
        }
        modify(GID20)
        {
            ApplicationArea = All;
        }
        modify(GID21)
        {
            ApplicationArea = All;
        }
        modify(GID22)
        {
            ApplicationArea = All;
        }
        modify(GID23)
        {
            ApplicationArea = All;
        }
        modify(GID37)
        {
            ApplicationArea = All;
        }
        modify(GID38)
        {
            ApplicationArea = All;
        }
        modify(GID24)
        {
            ApplicationArea = All;
        }
        modify(GID25)
        {
            ApplicationArea = All;
        }
        modify(GID26)
        {
            Caption = 'Std. Vac. Entitlem. Days';
            ApplicationArea = All;
        }
        modify(GID27)
        {
            ApplicationArea = All;
        }
        modify(GID28)
        {
            ApplicationArea = All;
        }
        modify(GID29)
        {
            ApplicationArea = All;
        }
        modify(GID30)
        {
            ApplicationArea = All;
        }
        modify(GID31)
        {
            ApplicationArea = All;
        }
        modify(GID32)
        {
            ApplicationArea = All;
        }
        modify(GID33)
        {
            ApplicationArea = All;
        }
        modify(GID34)
        {
            ApplicationArea = All;
        }
        modify(GID35)
        {
            ApplicationArea = All;
        }
        modify(GID36)
        {
            ApplicationArea = All;
        }
    }

    //Unsupported feature: Property Modification (Subtype) on "GrUserLine(Variable 1113500001)".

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


        //Unsupported feature: Code Insertion on "OnFindRecord".

        //trigger OnFindRecord()
        //Parameters and return type have not been exported.
        //begin
        /*
        if Find(Which) then begin
          repeat
            if ChrisDidIt then begin
              exit(true);
            end;
          until Next = 0;
        end else begin
          if Find('-') then begin
            repeat
              if ChrisDidIt then begin
                exit(true);
              end;
            until Next = 0;
          end;
        end;
        exit(false);
        */
        //end;


        //Unsupported feature: Code Insertion on "OnNextRecord".

        //trigger OnNextRecord()
        //Parameters and return type have not been exported.
        //var
        //LiResultSteps: Integer;
        //begin
        /*
        repeat
          LiResultSteps := Next(Steps);
        until (LiResultSteps = 0) or (ChrisDidIt);
        exit(LiResultSteps);
        */
        //end;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GrSetup2.Get('1');
        GbEmplOverReduced := false;

        Reset;
        FilterGroup(4);
        if UpperCase(UserId) <> '' then begin
          GtDynFilter := '';
          GrUserLine.Reset;
          GrUserLine.SetRange(GrUserLine."User No.",UpperCase(UserId));
          if GrUserLine.Find('-') then begin
            if GrUserLine."EM/Minimized Employee List" then begin
              GbEmplOverReduced := GrUserLine."EM/Minimized Employee List";
            end;
            GtDynFilter := '';
            if (GrUserLine."Org-Value from 1" <> '') and (GrUserLine."Org-Value to 1" <> '') then begin
              if GrUserLine."Org-Form NOT 1" then begin
                GtDynFilter := '<' + GrUserLine."Org-Value from 1" + '|' + '>' + GrUserLine."Org-Value to 1";
              end else begin
                GtDynFilter := GrUserLine."Org-Value from 1" + '..' + GrUserLine."Org-Value to 1";
              end;
            end else begin
              if GrUserLine."Org-Group No. 1" <> '' then begin
                GrOrgGrLine.Reset;
                GrOrgGrLine.SetRange(GrOrgGrLine."Organization Group No.",GrUserLine."Org-Group No. 1");
                if GrOrgGrLine.Find('-') then begin
                  repeat
                    if GrOrgGrLine."Organization Value" <> '' then begin
                      if GrUserLine."Org-Form NOT 1" then begin
                        if StrLen(GtDynFilter + '|' + GrOrgGrLine."Organization Value") <= 1024 then begin
                          if GtDynFilter = '' then begin
                            GtDynFilter := '<>' + GrOrgGrLine."Organization Value";
                          end else begin
                            GtDynFilter := GtDynFilter + '&<>' + GrOrgGrLine."Organization Value";
                          end;
                        end;
                      end else begin
                        if StrLen(GtDynFilter + '|' + GrOrgGrLine."Organization Value") <= 1024 then begin
                          if GtDynFilter = '' then begin
                            GtDynFilter := GrOrgGrLine."Organization Value";
                          end else begin
                            GtDynFilter := GtDynFilter + '|' + GrOrgGrLine."Organization Value";
                          end;
                        end;
                      end;
                    end;
                  until GrOrgGrLine.Next = 0;
                end;
              end;
            end;
            if GtDynFilter <> '' then begin
              case GrUserLine."Org-Form 1" of
                GrUserLine."Org-Form 1"::Employee:
                  begin
                    SetFilter("No.",GtDynFilter);
                  end;
                GrUserLine."Org-Form 1"::Department:
                  begin
                    SetFilter("Department No.",GtDynFilter);
                  end;
                GrUserLine."Org-Form 1"::Division:
                  begin
                    SetFilter("Division No.",GtDynFilter);
                  end;
                GrUserLine."Org-Form 1"::Activity:
                  begin
                    SetFilter("Activity No.",GtDynFilter);
                  end;
                GrUserLine."Org-Form 1"::Company:
                  begin
                    SetFilter("Company No.",GtDynFilter);
                  end;
                GrUserLine."Org-Form 1"::"Pay Group":
                  begin
                    SetFilter("Pay Group No.",GtDynFilter);
                  end;
                GrUserLine."Org-Form 1"::"Group 1":
                  begin
                    SetFilter("Group No. 1",GtDynFilter);
                  end;
                GrUserLine."Org-Form 1"::"Group 2":
                  begin
                    SetFilter("Group No. 2",GtDynFilter);
                  end;
                GrUserLine."Org-Form 1"::"Group 3":
                  begin
                    SetFilter("Group No. 3",GtDynFilter);
                  end;
                GrUserLine."Org-Form 1"::"Time Object":
                  begin
                    SetFilter("Time Object No.",GtDynFilter);
                  end;
              end;
            end;
            GtDynFilter := '';
            if (GrUserLine."Org-Value from 2" <> '') and (GrUserLine."Org-Value to 2" <> '') then begin
              if GrUserLine."Org-Form NOT 2" then begin
                GtDynFilter := '<' + GrUserLine."Org-Value from 2" + '|' + '>' + GrUserLine."Org-Value to 2";
              end else begin
                GtDynFilter := GrUserLine."Org-Value from 2" + '..' + GrUserLine."Org-Value to 2";
              end;
            end else begin
              if GrUserLine."Org-Group No. 2" <> '' then begin
                GrOrgGrLine.Reset;
                GrOrgGrLine.SetRange(GrOrgGrLine."Organization Group No.",GrUserLine."Org-Group No. 2");
                if GrOrgGrLine.Find('-') then begin
                  repeat
                    if GrOrgGrLine."Organization Value" <> '' then begin
                      if GrUserLine."Org-Form NOT 2" then begin
                        if StrLen(GtDynFilter + '|' + GrOrgGrLine."Organization Value") <= 1024 then begin
                          if GtDynFilter = '' then begin
                            GtDynFilter := '<>' + GrOrgGrLine."Organization Value";
                          end else begin
                            GtDynFilter := GtDynFilter + '&<>' + GrOrgGrLine."Organization Value";
                          end;
                        end;
                      end else begin
                        if StrLen(GtDynFilter + '|' + GrOrgGrLine."Organization Value") <= 1024 then begin
                          if GtDynFilter = '' then begin
                            GtDynFilter := GrOrgGrLine."Organization Value";
                          end else begin
                            GtDynFilter := GtDynFilter + '|' + GrOrgGrLine."Organization Value";
                          end;
                        end;
                      end;
                    end;
                  until GrOrgGrLine.Next = 0;
                end;
              end;
            end;
            if GtDynFilter <> '' then begin
              case GrUserLine."Org-Form 2" of
                GrUserLine."Org-Form 2"::Employee:
                  begin
                    SetFilter("No.",GtDynFilter);
                  end;
                GrUserLine."Org-Form 2"::Department:
                  begin
                    SetFilter("Department No.",GtDynFilter);
                  end;
                GrUserLine."Org-Form 2"::Division:
                  begin
                    SetFilter("Division No.",GtDynFilter);
                  end;
                GrUserLine."Org-Form 2"::Activity:
                  begin
                    SetFilter("Activity No.",GtDynFilter);
                  end;
                GrUserLine."Org-Form 2"::Company:
                  begin
                    SetFilter("Company No.",GtDynFilter);
                  end;
                GrUserLine."Org-Form 2"::"Pay Group":
                  begin
                    SetFilter("Pay Group No.",GtDynFilter);
                  end;
                GrUserLine."Org-Form 2"::"Group 1":
                  begin
                    SetFilter("Group No. 1",GtDynFilter);
                  end;
                GrUserLine."Org-Form 2"::"Group 2":
                  begin
                    SetFilter("Group No. 2",GtDynFilter);
                  end;
                GrUserLine."Org-Form 2"::"Group 3":
                  begin
                    SetFilter("Group No. 3",GtDynFilter);
                  end;
                GrUserLine."Org-Form 2"::"Time Object":
                  begin
                    SetFilter("Time Object No.",GtDynFilter);
                  end;
              end;
            end;
          end;
        end;

        if GrSetup2."GE/Minimized Employee List" then begin
          GbEmplOverReduced := GrSetup2."GE/Minimized Employee List";
        end;
        if GbEmplOverReduced then begin
          GID4Visible := false;
          GID5Visible := false;
          GID6Visible := false;
          GID7Visible := false;
          GID8Visible := false;
          GID9Visible := false;
          GID10Visible := false;
          GID11Visible := false;
          GID12Visible := false;
          GID13Visible := false;
          GID14Visible := false;
          GID15Visible := false;
          GID16Visible := false;
          GID17Visible := false;
          GID18Visible := false;
          GID19Visible := false;
          GID20Visible := false;
          GID21Visible := false;
          GID22Visible := false;
          GID23Visible := false;
          GID24Visible := false;
          GID25Visible := false;
          GID26Visible := false;
          GID27Visible := false;
          GID28Visible := false;
          GID29Visible := false;
          GID30Visible := false;
          GID31Visible := false;
          GID32Visible := false;
          GID33Visible := false;
          GID34Visible := false;
          GID35Visible := false;
          GID36Visible := false;
          GID37Visible := false;
          GID38Visible := false;
        end else begin
          GID4Visible := true;
          GID5Visible := true;
          GID6Visible := true;
          GID7Visible := true;
          GID8Visible := true;
          GID9Visible := true;
          GID10Visible := true;
          GID11Visible := true;
          GID12Visible := true;
          GID13Visible := true;
          GID14Visible := true;
          GID15Visible := true;
          GID16Visible := true;
          GID17Visible := true;
          GID18Visible := true;
          GID19Visible := true;
          GID20Visible := true;
          GID21Visible := true;
          GID22Visible := true;
          GID23Visible := true;
          GID24Visible := true;
          GID25Visible := true;
          GID26Visible := true;
          GID27Visible := true;
          GID28Visible := true;
          GID29Visible := true;
          GID30Visible := true;
          GID31Visible := true;
          GID32Visible := true;
          GID33Visible := true;
          GID34Visible := true;
          GID35Visible := true;
          GID36Visible := true;
          GID37Visible := true;
          GID38Visible := true;
        end;
        if GbEmplPlanCont then begin
          GIDPLANCONTVisible := true;
        end else begin
          GIDPLANCONTVisible := false;
        end;

        if GcEmplNo <> '' then begin
          SetRange("No.",GcEmplNo);
        end;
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

        #1..3
        if UpperCase(UserId) <> '' then begin
        #8..13
          end;
        end;
        #177..262
        */
        //end;

    procedure ChrisDidIt(): Boolean
    begin
        if UpperCase(UserId) <> '' then begin
            if not GuStdServices.TvUserCheck(Rec, false) then begin
                exit(false);
            end;
        end;
        exit(true);
    end;
}

