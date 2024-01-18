pageextension 50569 HISpageextension50569 extends "Current Orders/T"
{

    //Unsupported feature: Property Insertion (ApplicationArea) on ""Current Orders/T"(Page 5056798)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""Current Orders/T"(Page 5056798)".


    //Unsupported feature: Property Insertion (SourceTableTemporary) on ""Current Orders/T"(Page 5056798)".

    layout
    {
        modify(GdFrDate)
        {
            ApplicationArea = All;
        }
        modify(GdToDate)
        {
            ApplicationArea = All;
        }
        modify(GbOutputMin)
        {
            ApplicationArea = All;
        }
        modify(GbEmployee)
        {
            ApplicationArea = All;
        }
        modify("<GbOutputDay>")
        {
            ApplicationArea = All;
        }
        modify("<GbExklusivSer>")
        {
            ApplicationArea = All;
        }
        modify("<GbExclusivPar>")
        {
            ApplicationArea = All;
        }
        modify("<GbExclusivCol>")
        {
            ApplicationArea = All;
        }
        modify("Boolean 10")
        {
            ApplicationArea = All;
        }
        modify("Code 2")
        {
            ApplicationArea = All;
        }
        modify("Longtext 1")
        {
            ApplicationArea = All;
        }
        modify(GIDTaskNo)
        {
            ApplicationArea = All;
        }
        modify(GIDTaskDesc)
        {
            ApplicationArea = All;
        }
        modify(GIDDim1No)
        {
            ApplicationArea = All;
        }
        modify(GIDDim1Desc)
        {
            ApplicationArea = All;
        }
        modify(GIDDim2No)
        {
            ApplicationArea = All;
        }
        modify(GIDDim2Desc)
        {
            ApplicationArea = All;
        }
        modify(GIDDim3No)
        {
            ApplicationArea = All;
        }
        modify(GIDDim4No)
        {
            ApplicationArea = All;
        }
        modify("Shorttext 1")
        {
            ApplicationArea = All;
        }
        modify("Shorttext 2")
        {
            ApplicationArea = All;
        }
        modify("Shorttext 3")
        {
            ApplicationArea = All;
        }
        modify("Shorttext 4")
        {
            ApplicationArea = All;
        }
        modify("Shorttext 5")
        {
            ApplicationArea = All;
        }
        modify("<Date 9>")
        {
            ApplicationArea = All;
        }
        modify("Code 3")
        {
            ApplicationArea = All;
        }
        modify("Boolean 1")
        {
            ApplicationArea = All;
        }
        modify("Boolean 2")
        {
            ApplicationArea = All;
        }
        modify("Boolean 3")
        {
            ApplicationArea = All;
        }
        modify("Boolean 4")
        {
            ApplicationArea = All;
        }
        modify("Boolean 5")
        {
            ApplicationArea = All;
        }
        modify("Boolean 6")
        {
            ApplicationArea = All;
        }
        modify("Boolean 7")
        {
            ApplicationArea = All;
        }
        modify("Boolean 8")
        {
            ApplicationArea = All;
        }
        modify("Boolean 9")
        {
            ApplicationArea = All;
        }
        modify("Boolean 11")
        {
            ApplicationArea = All;
        }
        modify("Boolean 12")
        {
            ApplicationArea = All;
        }
        modify("Boolean 13")
        {
            ApplicationArea = All;
        }
        modify("Boolean 14")
        {
            ApplicationArea = All;
        }
        modify("Boolean 15")
        {
            ApplicationArea = All;
        }
        modify("Boolean 16")
        {
            ApplicationArea = All;
        }
        modify("Boolean 17")
        {
            ApplicationArea = All;
        }
        modify("Boolean 18")
        {
            ApplicationArea = All;
        }
        modify("Boolean 19")
        {
            ApplicationArea = All;
        }
        modify("Boolean 20")
        {
            ApplicationArea = All;
        }
        modify("Boolean 22")
        {
            ApplicationArea = All;
        }
        modify(GtFilterEmployee)
        {
            ApplicationArea = All;
        }
        modify(GtFilterDepartment)
        {
            ApplicationArea = All;
        }
        modify(GtFilterDivision)
        {
            ApplicationArea = All;
        }
        modify(GtFilterActivity)
        {
            ApplicationArea = All;
        }
        modify(GtFilterComp)
        {
            ApplicationArea = All;
        }
        modify(GtFilterPayGroup)
        {
            ApplicationArea = All;
        }
        modify(GtFilterGroup1)
        {
            ApplicationArea = All;
        }
        modify(GtFilterGroup2)
        {
            ApplicationArea = All;
        }
        modify(GtFilterGroup3)
        {
            ApplicationArea = All;
        }
        modify(GtFilterTimeObj)
        {
            ApplicationArea = All;
        }
        modify(GtFilterAuftragEingabe)
        {
            ApplicationArea = All;
        }
        modify(GtFilterArbeitsgangEingabe)
        {
            ApplicationArea = All;
        }
        modify(GtFilterDimension1Eingabe)
        {
            ApplicationArea = All;
        }
        modify(GtFilterDimension2Eingabe)
        {
            ApplicationArea = All;
        }
        modify(GtFilterDimension3Eingabe)
        {
            ApplicationArea = All;
        }
        modify(GtFilterDimension4Eingabe)
        {
            ApplicationArea = All;
        }

        //Unsupported feature: Code Modification on "GtFilterEmployee(Control 39).OnLookup".

        //trigger OnLookup(var Text: Text): Boolean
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
        #11..37
            end;
          end;
        end else begin
          Clear(GfEmployeeList1);
          if GfEmployeeList1.RunModal = ACTION::OK then begin
            GfEmployeeList1.Back(LcEmplNo);
            GtFilterEmployee := LcEmplNo;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..4
            GvEmployee.DeleteAll;
        #8..40
          if PAGE.RunModal(5056276,GrEmployee) = ACTION::LookupOK then begin
            LcEmplNo := GrEmployee."No.";
            if LcEmplNo <> '' then begin
              GtFilterEmployee := LcEmplNo;
            end;
          end;
        end;
        */
        //end;
    }
    actions
    {
        modify("<Action125>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify(Today)
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action124>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify(Calculate)
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
    }

    var
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GuStdServices.TvUserAccessCheck('F5056798');

        GrSetup.Get('1');
        GrSetup2.Get('1');
        GdFrDate := GrSetup."GE/Begin of Current Period";
        GdToDate := Today;

        InitTable;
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
        #2..8
        */
        //end;


        //Unsupported feature: Code Modification on "PreProcOrderData(PROCEDURE 1113500003)".

        //procedure PreProcOrderData();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GvVarRecReport.Reset;
        if GvVarRecReport.Find('-') then begin
          GvVarRecReport.DeleteAll;
        end;
        GiRecCount1 := 100000;

        GvTimeClock.Reset;
        if GvTimeClock.Find('-') then begin
          GvTimeClock.DeleteAll;
        end;
        GvTimeClock1.Reset;
        if GvTimeClock1.Find('-') then begin
          GvTimeClock1.DeleteAll;
        end;

        GrTimeClock.Reset;
        GrTimeClock.SetRange(GrTimeClock."Current Date",GdFrDate,GdToDate);
        if GrTimeClock.Find('-') then begin
          repeat
            GvTimeClock.Copy(GrTimeClock);
            GvTimeClock.Insert;
            GvTimeClock1.Copy(GrTimeClock);
            GvTimeClock1.Insert;
          until GrTimeClock.Next = 0;
        end;

        GvTimeEntry.Reset;
        if GvTimeEntry.Find('-') then begin
          GvTimeEntry.DeleteAll;
        end;

        GrTimeEntry.Reset;
        GrTimeEntry.SetRange(GrTimeEntry."Current Date",GdFrDate,GdToDate);
        if GrTimeEntry.Find('-') then begin
          repeat
            if GrTimeEntry."Time Account No." <> '' then begin
              if GrTimeAcc.Get(GrTimeEntry."Time Account No.") then begin
                if GrTimeAcc."FDC Splitting" then begin
                  GvTimeEntry.Copy(GrTimeEntry);
                  GvTimeEntry.Insert;
                end;
              end;
            end;
          until GrTimeEntry.Next = 0;
        end;

        GbSerial := false;
        GbParallel := false;
        GbCollect := false;
        if (not GbExclusivSer) and (not GbExclusivPar) and (not GbExclusivCol) then begin
          GbSerial := true;
          GbParallel := true;
          GbCollect := true;
        end else begin
          if GbExclusivSer then begin
            GbSerial := true;
          end;
          if GbExclusivPar then begin
            GbParallel := true;
          end;
          if GbExclusivCol then begin
            GbCollect := true;
          end;
        end;

        GrEmployee.Reset;
        if GtFilterEmployee <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterEmployee);
        if GtFilterDepartment <> '' then
          GrEmployee.SetFilter(GrEmployee."Department No.",GtFilterDepartment);
        if GtFilterDivision <> '' then
          GrEmployee.SetFilter(GrEmployee."Division No.",GtFilterDivision);
        if GtFilterActivity <> '' then
          GrEmployee.SetFilter(GrEmployee."Activity No.",GtFilterActivity);
        if GtFilterComp <> '' then
          GrEmployee.SetFilter(GrEmployee."Company No.",GtFilterComp);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        if GtFilterGroup1 <> '' then
          GrEmployee.SetFilter(GrEmployee."Group No. 1",GtFilterGroup1);
        if GtFilterGroup2 <> '' then
          GrEmployee.SetFilter(GrEmployee."Group No. 2",GtFilterGroup2);
        if GtFilterGroup3 <> '' then
          GrEmployee.SetFilter(GrEmployee."Group No. 3",GtFilterGroup3);
        if GtFilterTimeObj <> '' then
          GrEmployee.SetFilter(GrEmployee."Time Object No.",GtFilterTimeObj);
        if GrEmployee.Find('-') then begin
          repeat
            GdFrDate1 := GdFrDate;
            GdToDate1 := GdToDate;
            LbLoop := false;
            if (GbInclAllModDea = true) and (GbInclProcDea = true) then begin
              if ((UpperCase(UserId) <> '') and (GuStdServices.TvUserCheck(GrEmployee,false) = false)) then begin
                LbLoop := true;
              end;
            end else begin
              if GbInclAllModDea then begin
                if ((UpperCase(UserId) <> '') and (GuStdServices.TvUserCheck(GrEmployee,false) = false)) or
                   (GrEmployee."Time Processing Inactive" = true) then begin
                  LbLoop := true;
                end;
              end else begin
                if GbInclProcDea then begin
                  if ((UpperCase(UserId) <> '') and (GuStdServices.TvUserCheck(GrEmployee,false) = false)) or
                     (GrEmployee."All Modules Inactive" = true) then begin
                    LbLoop := true;
                  end;
                end else begin
                  if ((UpperCase(UserId) <> '') and (GuStdServices.TvUserCheck(GrEmployee,false) = false)) or
                     (GrEmployee."All Modules Inactive" = true) or (GrEmployee."Time Processing Inactive" = true) or
                     (GrEmployee."Integration FDC Inactive" = true) or
                     ((GrEmployee."Employment Date" <> 0D) and (GrEmployee."Employment Date" > GdToDate)) or
                     ((GrEmployee."Leaving Date" <> 0D) and (GrEmployee."Leaving Date" < GdFrDate)) then begin
                    LbLoop := true;
                  end;
                end;
              end;
            end;

            if not LbLoop then begin
              GvTimeClock.Reset;
              GvTimeClock.SetRange(GvTimeClock."Employee No.",GrEmployee."No.");
              GvTimeClock.SetRange(GvTimeClock."Current Date",GdFrDate,GdToDate);
              if GvTimeClock.Find('-') then begin
                repeat
                  if GbSerial then begin
                    if (GvTimeClock."Order Begin Entry" <> '') and (GvTimeClock."Order Begin Entry" <> 'C') then begin
                      GiRecCount1 := GiRecCount1 + 1;
                      GvVarRecReport.Reset;
                      GvVarRecReport.SetRange(GvVarRecReport."Code 2",GvTimeClock."Order Begin Entry");
                      GvVarRecReport.SetRange(GvVarRecReport."Code 3",GvTimeClock."Task Begin Entry");
                      GvVarRecReport.SetRange(GvVarRecReport."Code 4",GvTimeClock."Dimension 1 Begin Entry");
                      GvVarRecReport.SetRange(GvVarRecReport."Code 5",GvTimeClock."Dimension 2 Begin Entry");
                      GvVarRecReport.SetRange(GvVarRecReport."Code 6",GvTimeClock."Dimension 3 Begin Entry");
                      GvVarRecReport.SetRange(GvVarRecReport."Code 7",GvTimeClock."Dimension 4 Begin Entry");
                      if not GvVarRecReport.Find('-') then begin
                        GvVarRecReport.Reset;
                        GvVarRecReport.Init;
                        GvVarRecReport."Code 1" := Format(GiRecCount1);
                        GvVarRecReport."Code 2" := GvTimeClock."Order Begin Entry";
                        GvVarRecReport."Code 3" := GvTimeClock."Task Begin Entry";
                        GvVarRecReport."Code 4" := GvTimeClock."Dimension 1 Begin Entry";
                        GvVarRecReport."Code 5" := GvTimeClock."Dimension 2 Begin Entry";
                        GvVarRecReport."Code 6" := GvTimeClock."Dimension 3 Begin Entry";
                        GvVarRecReport."Code 7" := GvTimeClock."Dimension 4 Begin Entry";
                        GvVarRecReport.Insert;
                      end;
                    end;
                  end;
                  if GbParallel then begin
                    if GvTimeClock."Order Begin Entry PAR" <> '' then begin
                      GiRecCount1 := GiRecCount1 + 1;
                      GvVarRecReport.Reset;
                      GvVarRecReport.SetRange(GvVarRecReport."Code 2",GvTimeClock."Order Begin Entry PAR");
                      GvVarRecReport.SetRange(GvVarRecReport."Code 3",GvTimeClock."Task Begin Entry PAR");
                      GvVarRecReport.SetRange(GvVarRecReport."Code 4",GvTimeClock."Dimension 1 Begin Entry PAR");
                      GvVarRecReport.SetRange(GvVarRecReport."Code 5",GvTimeClock."Dimension 2 Begin Entry PAR");
                      GvVarRecReport.SetRange(GvVarRecReport."Code 6",GvTimeClock."Dimension 3 Begin Entry PAR");
                      GvVarRecReport.SetRange(GvVarRecReport."Code 7",GvTimeClock."Dimension 4 Begin Entry PAR");
                      if not GvVarRecReport.Find('-') then begin
                        GvVarRecReport.Reset;
                        GvVarRecReport.Init;
                        GvVarRecReport."Code 1" := Format(GiRecCount1);
                        GvVarRecReport."Code 2" := GvTimeClock."Order Begin Entry PAR";
                        GvVarRecReport."Code 3" := GvTimeClock."Task Begin Entry PAR";
                        GvVarRecReport."Code 4" := GvTimeClock."Dimension 1 Begin Entry PAR";
                        GvVarRecReport."Code 5" := GvTimeClock."Dimension 2 Begin Entry PAR";
                        GvVarRecReport."Code 6" := GvTimeClock."Dimension 3 Begin Entry PAR";
                        GvVarRecReport."Code 7" := GvTimeClock."Dimension 4 Begin Entry PAR";
                        GvVarRecReport.Insert;
                      end;
                    end;
                  end;
                  if GbCollect then begin
                    if GvTimeClock."Order Begin Entry COL" <> '' then begin
                      GiRecCount1 := GiRecCount1 + 1;
                      GvVarRecReport.Reset;
                      GvVarRecReport.SetRange(GvVarRecReport."Code 2",GvTimeClock."Order Begin Entry COL");
                      GvVarRecReport.SetRange(GvVarRecReport."Code 3",GvTimeClock."Task Begin Entry COL");
                      GvVarRecReport.SetRange(GvVarRecReport."Code 4",GvTimeClock."Dimension 1 Begin Entry COL");
                      GvVarRecReport.SetRange(GvVarRecReport."Code 5",GvTimeClock."Dimension 2 Begin Entry COL");
                      GvVarRecReport.SetRange(GvVarRecReport."Code 6",GvTimeClock."Dimension 3 Begin Entry COL");
                      GvVarRecReport.SetRange(GvVarRecReport."Code 7",GvTimeClock."Dimension 4 Begin Entry COL");
                      if not GvVarRecReport.Find('-') then begin
                        GvVarRecReport.Reset;
                        GvVarRecReport.Init;
                        GvVarRecReport."Code 1" := Format(GiRecCount1);
                        GvVarRecReport."Code 2" := GvTimeClock."Order Begin Entry COL";
                        GvVarRecReport."Code 3" := GvTimeClock."Task Begin Entry COL";
                        GvVarRecReport."Code 4" := GvTimeClock."Dimension 1 Begin Entry COL";
                        GvVarRecReport."Code 5" := GvTimeClock."Dimension 2 Begin Entry COL";
                        GvVarRecReport."Code 6" := GvTimeClock."Dimension 3 Begin Entry COL";
                        GvVarRecReport."Code 7" := GvTimeClock."Dimension 4 Begin Entry COL";
                        GvVarRecReport.Insert;
                      end;
                    end;
                  end;
                  if GvTimeClock.Quantity <> 0 then begin
                    GiRecCount1 := GiRecCount1 + 1;
                    GvVarRecReport.Reset;
                    GvVarRecReport.SetRange(GvVarRecReport."Code 2",GvTimeClock."Order Quantity Entry");
                    GvVarRecReport.SetRange(GvVarRecReport."Code 3",GvTimeClock."Task Quantity Entry");
                    GvVarRecReport.SetRange(GvVarRecReport."Code 4",GvTimeClock."Dimension 1 Quantity Entry");
                    GvVarRecReport.SetRange(GvVarRecReport."Code 5",GvTimeClock."Dimension 2 Quantity Entry");
                    GvVarRecReport.SetRange(GvVarRecReport."Code 6",GvTimeClock."Dimension 3 Quantity Entry");
                    GvVarRecReport.SetRange(GvVarRecReport."Code 7",GvTimeClock."Dimension 4 Quantity Entry");
                    if not GvVarRecReport.Find('-') then begin
                      GvVarRecReport.Reset;
                      GvVarRecReport.Init;
                      GvVarRecReport."Code 1" := Format(GiRecCount1);
                      GvVarRecReport."Code 2" := GvTimeClock."Order Quantity Entry";
                      GvVarRecReport."Code 3" := GvTimeClock."Task Quantity Entry";
                      GvVarRecReport."Code 4" := GvTimeClock."Dimension 1 Quantity Entry";
                      GvVarRecReport."Code 5" := GvTimeClock."Dimension 2 Quantity Entry";
                      GvVarRecReport."Code 6" := GvTimeClock."Dimension 3 Quantity Entry";
                      GvVarRecReport."Code 7" := GvTimeClock."Dimension 4 Quantity Entry";
                      GvVarRecReport.Insert;
                    end;
                  end;
                  if GvTimeClock."Quantity Scrap" <> 0 then begin
                    GiRecCount1 := GiRecCount1 + 1;
                    GvVarRecReport.Reset;
                    GvVarRecReport.SetRange(GvVarRecReport."Code 2",GvTimeClock."Order Scrap Entry");
                    GvVarRecReport.SetRange(GvVarRecReport."Code 3",GvTimeClock."Task Scrap Entry");
                    GvVarRecReport.SetRange(GvVarRecReport."Code 4",GvTimeClock."Dimension 1 Scrap Entry");
                    GvVarRecReport.SetRange(GvVarRecReport."Code 5",GvTimeClock."Dimension 2 Scrap Entry");
                    GvVarRecReport.SetRange(GvVarRecReport."Code 6",GvTimeClock."Dimension 3 Scrap Entry");
                    GvVarRecReport.SetRange(GvVarRecReport."Code 7",GvTimeClock."Dimension 4 Scrap Entry");
                    if not GvVarRecReport.Find('-') then begin
                      GvVarRecReport.Reset;
                      GvVarRecReport.Init;
                      GvVarRecReport."Code 1" := Format(GiRecCount1);
                      GvVarRecReport."Code 2" := GvTimeClock."Order Scrap Entry";
                      GvVarRecReport."Code 3" := GvTimeClock."Task Scrap Entry";
                      GvVarRecReport."Code 4" := GvTimeClock."Dimension 1 Scrap Entry";
                      GvVarRecReport."Code 5" := GvTimeClock."Dimension 2 Scrap Entry";
                      GvVarRecReport."Code 6" := GvTimeClock."Dimension 3 Scrap Entry";
                      GvVarRecReport."Code 7" := GvTimeClock."Dimension 4 Scrap Entry";
                      GvVarRecReport.Insert;
                    end;
                  end;
                  if GvTimeClock."Status Finished" <> '' then begin
                    GiRecCount1 := GiRecCount1 + 1;
                    GvVarRecReport.Reset;
                    GvVarRecReport.SetRange(GvVarRecReport."Code 2",GvTimeClock."Order Finished Entry");
                    GvVarRecReport.SetRange(GvVarRecReport."Code 3",GvTimeClock."Task Finished Entry");
                    GvVarRecReport.SetRange(GvVarRecReport."Code 4",GvTimeClock."Dimension 1 Finished Entry");
                    GvVarRecReport.SetRange(GvVarRecReport."Code 5",GvTimeClock."Dimension 2 Finished Entry");
                    GvVarRecReport.SetRange(GvVarRecReport."Code 6",GvTimeClock."Dimension 3 Finished Entry");
                    GvVarRecReport.SetRange(GvVarRecReport."Code 7",GvTimeClock."Dimension 4 Finished Entry");
                    if not GvVarRecReport.Find('-') then begin
                      GvVarRecReport.Reset;
                      GvVarRecReport.Init;
                      GvVarRecReport."Code 1" := Format(GiRecCount1);
                      GvVarRecReport."Code 2" := GvTimeClock."Order Finished Entry";
                      GvVarRecReport."Code 3" := GvTimeClock."Task Finished Entry";
                      GvVarRecReport."Code 4" := GvTimeClock."Dimension 1 Finished Entry";
                      GvVarRecReport."Code 5" := GvTimeClock."Dimension 2 Finished Entry";
                      GvVarRecReport."Code 6" := GvTimeClock."Dimension 3 Finished Entry";
                      GvVarRecReport."Code 7" := GvTimeClock."Dimension 4 Finished Entry";
                      GvVarRecReport.Insert;
                    end;
                  end;
                until GvTimeClock.Next = 0;
              end;
            end;
          until GrEmployee.Next = 0;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..10

        #11..15
        #27..31
        #66..88
            GrTimeClock.Reset;
            GrTimeClock.SetRange(GrTimeClock."Employee No.",GrEmployee."No.");
            GrTimeClock.SetRange(GrTimeClock."Current Date",GdFrDate,GdToDate);
            if GrTimeClock.Find('-') then begin
              repeat
                GvTimeClock.Copy(GrTimeClock);
                GvTimeClock.Insert;
                GvTimeClock1.Copy(GrTimeClock);
                GvTimeClock1.Insert;
              until GrTimeClock.Next = 0;
            end;

            GrTimeEntry.Reset;
            GrTimeEntry.SetRange(GrTimeEntry."Employee No.",GrEmployee."No.");
            GrTimeEntry.SetRange(GrTimeEntry."Current Date",GdFrDate,GdToDate);
            if GrTimeEntry.Find('-') then begin
              repeat
                if GrTimeEntry."Time Account No." <> '' then begin
                  if GrTimeAcc.Get(GrTimeEntry."Time Account No.") then begin
                    if GrTimeAcc."FDC Splitting" then begin
                      GvTimeEntry.Copy(GrTimeEntry);
                      GvTimeEntry.Insert;
                    end;
                  end;
                end;
              until GrTimeEntry.Next = 0;
        #266..268
        #46..268
        */
        //end;


        //Unsupported feature: Code Modification on "VarRecCreate(PROCEDURE 3)".

        //procedure VarRecCreate();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GwWindowVarRec.Open(TgField001 + TgField002);

        GvVarRec.Reset;
        if GvVarRec.Find('-') then begin
          repeat
            GvVarRec.DeleteAll;
          until GvVarRec.Next = 0;
        end;

        GiRecCount := 100000;
        #11..292
        end;

        GwWindowVarRec.Close();
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..4
          GvVarRec.DeleteAll;
        #8..295
        */
        //end;

        //Unsupported feature: Variable Insertion (Variable: LiLineNumber) (VariableCollection) on "FDCTarget(PROCEDURE 1113500010)".



        //Unsupported feature: Code Modification on "FDCTarget(PROCEDURE 1113500010)".

        //procedure FDCTarget();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        RnTarget := 0;

        GrOrder1.Reset;
        GrOrder1.SetFilter(GrOrder1.Status,'%1|%2',GrOrder1.Status::Released,GrOrder1.Status::Finished);
        GrOrder1.SetRange(GrOrder1."No.",PcOrder);
        if GrOrder1.Find('-') then begin
          GrPORoutLine1.Reset;
          GrPORoutLine1.SetFilter(GrPORoutLine1.Status,'%1|%2',GrPORoutLine1.Status::Released,GrPORoutLine1.Status::Finished);
          GrPORoutLine1.SetRange(GrPORoutLine1."Prod. Order No.",GrOrder1."No.");
          GrPORoutLine1.SetRange(GrPORoutLine1."Operation No.",PcDimension1);
          if GrPORoutLine1.Find('-') then begin
            RnTarget := GrPORoutLine1."Expected Capacity Need";
          end;
        end;

        exit(RnTarget);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..6
          if GrSetup2."CC/ST FDC Item/Line-No" > 0 then begin
            GrPOLine.Reset;
            GrPOLine.SetRange(GrPOLine."Prod. Order No.",GrOrder1."No.");
            case GrSetup2."CC/ST FDC Item/Line-No" of
              GrSetup2."CC/ST FDC Item/Line-No"::Item:
                begin
                  GrPOLine.SetRange(GrPOLine."Item No.",PcTask);
                end;
              GrSetup2."CC/ST FDC Item/Line-No"::"Line-No.":
                begin
                  Evaluate(LiLineNumber,PcTask);
                  GrPOLine.SetRange(GrPOLine."Line No.",LiLineNumber);
                end;
            end;
            if GrPOLine.Find('-') then begin
              GrPORoutLine1.Reset;
              GrPORoutLine1.SetFilter(GrPORoutLine1.Status,'%1|%2',GrPORoutLine1.Status::Released,GrPORoutLine1.Status::Finished);
              GrPORoutLine1.SetRange(GrPORoutLine1."Prod. Order No.",GrOrder1."No.");
              GrPORoutLine1.SetRange(GrPORoutLine1."Routing Reference No.",GrPOLine."Routing Reference No.");
              GrPORoutLine1.SetRange(GrPORoutLine1."Routing No.",GrPOLine."Routing No.");
              GrPORoutLine1.SetRange(GrPORoutLine1."Operation No.",PcDimension1);
              if GrPORoutLine1.Find('-') then begin
                RnTarget := GrPORoutLine1."Expected Capacity Need";
              end;
            end;
          end else begin
            GrPORoutLine1.Reset;
            GrPORoutLine1.SetFilter(GrPORoutLine1.Status,'%1|%2',GrPORoutLine1.Status::Released,GrPORoutLine1.Status::Finished);
            GrPORoutLine1.SetRange(GrPORoutLine1."Prod. Order No.",GrOrder1."No.");
            GrPORoutLine1.SetRange(GrPORoutLine1."Operation No.",PcTask);
            if GrPORoutLine1.Find('-') then begin
              RnTarget := GrPORoutLine1."Expected Capacity Need";
            end;
        #13..16
        */
        //end;
}

