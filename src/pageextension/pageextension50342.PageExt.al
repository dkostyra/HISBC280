pageextension 50342 HISpageextension50342 extends "Employee List/T"
{
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 KVS024  2020-04-21  stw     1157         HIS001
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS070  2020-04-08  DAKO    100053418    New Field "Employee User ID"
    //                                              Add Action "Count Record"
    // 
    // HIS.DAKO  2023-03-06 New Fields "First Name", "Last Name", "Sex"

    //Unsupported feature: Property Insertion (ApplicationArea) on ""Employee List/T"(Page 5056271)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""Employee List/T"(Page 5056271)".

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
        modify(GID43)
        {
            ApplicationArea = All;
        }
        modify(GID44)
        {
            ApplicationArea = All;
        }
        modify(GID45)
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
        modify(GID47)
        {
            ApplicationArea = All;
        }
        modify(GID48)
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
        modify(GID46)
        {
            ApplicationArea = All;
        }
        modify(GID31)
        {
            Caption = 'Std. Vac. Entitlem. Days';
            ApplicationArea = All;
        }
        modify(GID32)
        {
            ApplicationArea = All;
        }
        modify(GID33)
        {
            Caption = 'Std.Vac.Days Car.Fwd.Prev.Y.';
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
        modify(GID37)
        {
            ApplicationArea = All;
        }
        modify(GID38)
        {
            ApplicationArea = All;
        }
        modify(GID39)
        {
            ApplicationArea = All;
        }
        modify(GID40)
        {
            ApplicationArea = All;
        }
        modify(GID41)
        {
            ApplicationArea = All;
        }
        modify(GID42)
        {
            ApplicationArea = All;
        }
        addafter(GID3)
        {
            field("HISFirst Name"; "First Name")
            {
                Visible = false;
            }
            field("HISLast Name"; "Last Name")
            {
                Visible = false;
            }
            field(HISSex; Sex)
            {
                Visible = false;
            }
        }
        addafter(GID7)
        {
            field(HISGID49; Hide)
            {
                ApplicationArea = All;
                Caption = 'Hide';
                Editable = GID49Editable;
                Visible = GID49Visible;
            }
        }
        addafter(GID42)
        {
            field("HISEmployee User ID"; "Employee User ID")
            {
            }
        }
    }
    actions
    {
        modify("&Table Synchronization")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        addafter("&Table Synchronization")
        {
            separator(Action1000000011)
            {
                Caption = '';
            }
            action("<Action1113500105>")
            {
                ApplicationArea = All;
                Caption = 'With Hided';
                Enabled = GbPermissionEnabled;
                Image = AddContacts;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Rec.SetFilter(Rec.Hide, '%1|%2', true, false);
                end;
            }
            action("<Action1113500106>")
            {
                ApplicationArea = All;
                Caption = 'Without Hided';
                Enabled = GbPermissionEnabled;
                Image = CancelledEntries;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Rec.SetRange(Rec.Hide, false);
                end;
            }
            action("<Action1113500107>")
            {
                ApplicationArea = All;
                Caption = 'Hided reactivate';
                Enabled = GbPermissionEnabled;
                Image = DefaultFault;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    GrEmployee.Reset;
                    GrEmployee.ModifyAll(GrEmployee.Hide, false);
                end;
            }
            action("<Action1113500108>")
            {
                ApplicationArea = All;
                Caption = 'All Modules Inactive hide';
                Enabled = GbPermissionEnabled;
                Image = DefaultFault;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    GrEmployee.Reset;
                    if GrEmployee.Find('-') then begin
                        repeat
                            if GrEmployee."All Modules Inactive" then begin
                                GrEmployee.Hide := GrEmployee."All Modules Inactive";
                                GrEmployee.Modify;
                            end;
                        until GrEmployee.Next = 0;
                    end;
                    Rec.SetRange(Rec.Hide, false);
                end;
            }
            action("<Action1113500109>")
            {
                ApplicationArea = All;
                Caption = 'Leaving Date hide';
                Enabled = GbPermissionEnabled;
                Image = DefaultFault;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    GrEmployee.Reset;
                    if GrEmployee.Find('-') then begin
                        repeat
                            if GrEmployee."Leaving Date" <> 0D then begin
                                if GrEmployee."Leaving Date" < Today then begin
                                    GrEmployee.Hide := true;
                                    GrEmployee.Modify;
                                end;
                            end;
                        until GrEmployee.Next = 0;
                    end;
                    Rec.SetRange(Rec.Hide, false);
                end;
            }
            action("HISRecord Count")
            {
                Caption = 'Record Count';
                Image = Questionaire;

                trigger OnAction()
                var
                    NoOfRecordsMsg: Label 'No. of Records in Filter %1: %2';
                begin
                    Message(NoOfRecordsMsg, GetFilters, Count);
                end;
            }
        }
    }


    //Unsupported feature: Property Modification (Subtype) on "GrUserLine(Variable 1113500003)".

    //var
    //>>>> ORIGINAL VALUE:
    //GrUserLine : "User Line/T";
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GrUserLine : "User Line Vol.1/T";
    //Variable type has not been exported.

    var
        GrEmployee: Record "Employee/T";

    var
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;

    var
        [InDataSet]
        GID49Visible: Boolean;

    var
        [InDataSet]
        GID49Editable: Boolean;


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


        //Unsupported feature: Code Modification on "OnInit".

        //trigger OnInit()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GID7Editable := true;
        GID6Editable := true;
        GID5Editable := true;
        GID46Visible := true;
        GID45Visible := true;
        GID44Visible := true;
        GID43Visible := true;
        GID42Visible := true;
        GID41Visible := true;
        GID40Visible := true;
        GID39Visible := true;
        GID38Visible := true;
        GID37Visible := true;
        GID36Visible := true;
        GID35Visible := true;
        GID34Visible := true;
        GID33Visible := true;
        GID32Visible := true;
        GID31Visible := true;
        GID30Visible := true;
        GID29Visible := true;
        GID28Visible := true;
        GID27Visible := true;
        GID26Visible := true;
        GID25Visible := true;
        GID24Visible := true;
        GID23Visible := true;
        GID22Visible := true;
        GID21Visible := true;
        GID20Visible := true;
        GID19Visible := true;
        GID18Visible := true;
        GID17Visible := true;
        GID16Visible := true;
        GID15Visible := true;
        GID14Visible := true;
        GID13Visible := true;
        GID12Visible := true;
        GID11Visible := true;
        GID10Visible := true;
        GID9Visible := true;
        GID8Visible := true;
        GID7Visible := true;
        GID6Visible := true;
        GID5Visible := true;
        GID4Visible := true;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        GID5Editable := true;
        GID6Editable := true;
        GID7Editable := true;
        GID49Editable := true;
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
        GID39Visible := true;
        GID40Visible := true;
        GID41Visible := true;
        GID42Visible := true;
        GID43Visible := true;
        GID44Visible := true;
        GID45Visible := true;
        GID46Visible := true;
        GID47Visible := true;
        GID48Visible := true;
        GID49Visible := true;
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
        GuStdServices.TvUserAccessCheck('F5056270');

        GrSetup2.Get('1');
        GbEmplOverReduced := false;
        FilterGroup(4);
        if UpperCase(UserId) <> '' then begin
          GtDynFilter := '';
          GrUserLine.Reset;
          GrUserLine.SetRange(GrUserLine."User No.",UpperCase(UserId));
          if GrUserLine.Find('-') then begin
            GbEmplOverReduced := GrUserLine."EM/Minimized Employee List";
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
        FilterGroup(0);

        GID5Editable := false;
        GID6Editable := false;
        GID7Editable := false;
        if GrSetup2."GE/Inactive Insert EMPL/TA" then begin
          GID5Editable := true;
          GID6Editable := true;
          GID7Editable := true;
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
          GID39Visible := false;
          GID40Visible := false;
          GID41Visible := false;
          GID42Visible := false;
          GID43Visible := false;
          GID44Visible := false;
          GID45Visible := false;
          GID46Visible := false;
          GID47Visible := false;
          GID48Visible := false;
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
          GID39Visible := true;
          GID40Visible := true;
          GID41Visible := true;
          GID42Visible := true;
          GID43Visible := true;
          GID44Visible := true;
          GID45Visible := true;
          GID46Visible := true;
          GID47Visible := true;
          GID48Visible := true;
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
        #2..4
        #175..178
        GID49Editable := false;
        #179..182
          GID49Editable := true;
        #183..230
          GID49Visible := false;
        #231..276
          GID49Visible := true;
        end;

        Rec.SetRange(Rec.Hide,false);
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

