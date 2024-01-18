pageextension 50490 HISpageextension50490 extends "DimensionChart/TM"
{

    //Unsupported feature: Property Insertion (ApplicationArea) on ""DimensionChart/TM"(Page 5056719)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""DimensionChart/TM"(Page 5056719)".

    layout
    {
        modify(GcDimensionCode)
        {
            ApplicationArea = All;
        }
        modify(GcDimensionValue)
        {
            ApplicationArea = All;
        }
        modify(GcPropertyGroup)
        {
            ApplicationArea = All;
        }
        modify(GbOnlyActive)
        {
            ApplicationArea = All;
        }
        modify(GbEmptyLine)
        {
            ApplicationArea = All;
        }
        modify(GbEmployeesBold)
        {
            ApplicationArea = All;
        }
        modify(GoOutput)
        {
            ApplicationArea = All;
        }
        modify("Code")
        {
            ApplicationArea = All;
        }
        modify(Longtext)
        {
            ApplicationArea = All;
        }
        modify(Shorttext)
        {
            ApplicationArea = All;
        }
        modify(Decimal1)
        {
            ApplicationArea = All;
        }
        modify(Decimal2)
        {
            ApplicationArea = All;
        }
        modify(Decimal3)
        {
            ApplicationArea = All;
        }
        modify(Decimal4)
        {
            ApplicationArea = All;
        }

        //Unsupported feature: Code Modification on "GcDimensionValue(Control 1000000006).OnLookup".

        //trigger OnLookup(var Text: Text): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GrDimValue.Reset;
        if GcDimensionCode <> '' then begin
          GrDimValue.SetRange(GrDimValue.DimensionCode,GcDimensionCode);
          GrDimValue.SetRange(GrDimValue.DimensionStructureType,GrDimValue.DimensionStructureType::"Top Level");
        end else begin
          Message(TgError001);
          exit;
        #8..12
          GfDimValueList.GetRecord(GrDimValue);
          GcDimensionValue := GrDimValue.DimensionValue;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..3
        #5..15
        */
        //end;
    }
    actions
    {
        modify("<Action23>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action22>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action24>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
    }

    var
        GuStdServices: Codeunit "StandardServices/T";

    var
        GrEmployee: Record "Employee/T";

    var
        GvDimValue: Record "DimensionValue/TM" temporary;

    var
        GvEmplControl: Record "EmployeeControl/TM" temporary;

    var
        GvEmplControl1: Record "EmployeeControl/TM" temporary;

    var
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;

    var
        TgText020: Label 'Employees';
        TgText021: Label 'Apprentices';
        TgText022: Label 'Leased Labourer';
        TgText023: Label 'Sub Contractor';
        TgText024: Label 'Service Provider';
        TgText025: Label 'Trainees';
        TgText026: Label 'Students';

    var
        GtmEmployeeSubHead: array[200, 1000] of Text[80];
        GtmEmployeeSubHeadJob: array[200, 1000] of Text[80];

    var
        GtmApprentice: array[200, 1000] of Text[80];
        GtmApprenticeJob: array[200, 1000] of Text[80];
        GtmSubContractor: array[200, 1000] of Text[80];
        GtmSubContractorJob: array[200, 1000] of Text[80];
        GtmLeasedLabourer: array[200, 1000] of Text[80];
        GtmLeasedLabourerJob: array[200, 1000] of Text[80];
        GtmServiceProvider: array[200, 1000] of Text[80];
        GtmServiceProviderJob: array[200, 1000] of Text[80];
        GtmTrainee: array[200, 1000] of Text[80];
        GtmTraineeJob: array[200, 1000] of Text[80];
        GtmStudent: array[200, 1000] of Text[80];
        GtmStudentJob: array[200, 1000] of Text[80];


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GuApplServices.TMUserAccessCheck('P5056719');

        GrSetupTM.Get('1');

        Rec.SetRange(Rec.Number,1);
        if Rec.Find('-') then;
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
        #2..6
        */
        //end;

        //Unsupported feature: Variable Insertion (Variable: LiCountEmplSubHead) (VariableCollection) on "VarRecCreate(PROCEDURE 3)".


        //Unsupported feature: Variable Insertion (Variable: LiCountApprentice) (VariableCollection) on "VarRecCreate(PROCEDURE 3)".


        //Unsupported feature: Variable Insertion (Variable: LiCountSubContractor) (VariableCollection) on "VarRecCreate(PROCEDURE 3)".


        //Unsupported feature: Variable Insertion (Variable: LiCountLeasedLabourer) (VariableCollection) on "VarRecCreate(PROCEDURE 3)".


        //Unsupported feature: Variable Insertion (Variable: LiCountServiceProvider) (VariableCollection) on "VarRecCreate(PROCEDURE 3)".


        //Unsupported feature: Variable Insertion (Variable: LiCountTrainee) (VariableCollection) on "VarRecCreate(PROCEDURE 3)".


        //Unsupported feature: Variable Insertion (Variable: LiCountStudent) (VariableCollection) on "VarRecCreate(PROCEDURE 3)".



        //Unsupported feature: Code Modification on "VarRecCreate(PROCEDURE 3)".

        //procedure VarRecCreate();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GcDimensionCode = '' then begin
          Error(TgError001);
        end;

        Clear(GcmCode1);
        Clear(GcmCode2);
        Clear(GtmLongtext);
        Clear(GtmShorttext);
        Clear(GnmDecimal1);
        Clear(GnmDecimal2);
        Clear(GnmDecimal3);
        Clear(GnmDecimal4);
        Clear(GdmDate1);
        Clear(GdmDate2);
        Clear(GimIndentation);
        Clear(GtmEmployeeHead);
        Clear(GtmEmployee);
        Clear(GtmEmployeeHeadJob);
        Clear(GtmEmployeeJob);

        GiRecCount := 0;
        GiLevel := 0;
        GiIndentation := 1;

        GrDimValue.Reset;
        GrDimValue.SetRange(GrDimValue.DimensionCode,GcDimensionCode);
        GrDimValue.SetRange(GrDimValue.DimensionStructureType,GrDimValue.DimensionStructureType::"Top Level");
        if GcDimensionValue <> '' then begin
          GrDimValue.SetRange(GrDimValue.DimensionValue,GcDimensionValue);
        end;
        if GrDimValue.Find('-') then begin
          repeat
            if GbOnlyActive then begin
              if (GrDimValue.DimensionFromDate <= Today) and (GrDimValue.DimensionToDate >= Today) or
                (GrDimValue.DimensionFromDate <= Today) and (GrDimValue.DimensionToDate = 0D) or
                (GrDimValue.DimensionFromDate = 0D) and (GrDimValue.DimensionToDate = 0D) then begin
                GiRecCount := GiRecCount + 1;
                GcmCode1[GiRecCount] := Format(GiRecCount);
                GcmCode2[GiRecCount] := GrDimValue.DimensionValue;
                if StrLen(GrDimValue.DimensionDescription) > 80 then begin
                  GtmLongtext[GiRecCount] := PadStr(GrDimValue.DimensionDescription,80);
                end else begin
                  GtmLongtext[GiRecCount] := GrDimValue.DimensionDescription;
                end;
                GnmDecimal1[GiRecCount] := GrDimValue.NumberOfDimUnitsPlanned;
                GnmDecimal2[GiRecCount] := GrDimValue.NumberOfDimUnitsFilled;
                GnmDecimal3[GiRecCount] := GrDimValue.NumberOfDimUnitsUnfilled;
                GnmDecimal4[GiRecCount] := GrDimValue.NumberOfDimUnitsOverstaffed;
                GtmShorttext[GiRecCount] := GrDimValue.DimensionDescription2;
                GdmDate1[GiRecCount] := GrDimValue.DimensionFromDate;
                GdmDate2[GiRecCount] := GrDimValue.DimensionToDate;
                GimIndentation[GiRecCount] := GiIndentation;
              end;
            end else begin
              GiRecCount := GiRecCount + 1;
              GcmCode1[GiRecCount] := Format(GiRecCount);
              GcmCode2[GiRecCount] := GrDimValue.DimensionValue;
              if StrLen(GrDimValue.DimensionDescription) > 80 then begin
                GtmLongtext[GiRecCount] := PadStr(GrDimValue.DimensionDescription,80);
              end else begin
                GtmLongtext[GiRecCount] := GrDimValue.DimensionDescription;
              end;
              GnmDecimal1[GiRecCount] := GrDimValue.NumberOfDimUnitsPlanned;
              GnmDecimal2[GiRecCount] := GrDimValue.NumberOfDimUnitsFilled;
              GnmDecimal3[GiRecCount] := GrDimValue.NumberOfDimUnitsUnfilled;
              GnmDecimal4[GiRecCount] := GrDimValue.NumberOfDimUnitsOverstaffed;
              GtmShorttext[GiRecCount] := GrDimValue.DimensionDescription2;
              GdmDate1[GiRecCount] := GrDimValue.DimensionFromDate;
              GdmDate2[GiRecCount] := GrDimValue.DimensionToDate;
              GimIndentation[GiRecCount] := GiIndentation;
            end;
            if (GoOutput = GoOutput::Employee) or  (GoOutput = GoOutput::"Employee/Job") then begin
              LiCountEmplHead := 0;
              LiCountEmpl := 0;
              GrEmplControl.SetRange(GrEmplControl.ProcessingType,GrEmplControl.ProcessingType::"Employee Dimension");
              GrEmplControl.SetRange(GrEmplControl.DimensionCode,GrDimValue.DimensionCode);
              GrEmplControl.SetRange(GrEmplControl.DimensionValue,GrDimValue.DimensionValue);
              if GrEmplControl.Find('-') then begin
                repeat
                  LbWork := true;
                  if GcPropertyGroup <> '' then begin
                    GrPropGroupLine.Reset;
                    GrPropGroupLine.SetRange(GrPropGroupLine.PropertyGroupNo,GcPropertyGroup);
                    if GrPropGroupLine.Find('-') then begin
                      repeat
                        GrEmplControl1.Reset;
                        GrEmplControl1.SetRange(GrEmplControl1."Employee No.",GrEmplControl."Employee No.");
                        GrEmplControl1.SetRange(GrEmplControl1.PropertyType,GrPropGroupLine.PropertyType);
                        GrEmplControl1.SetRange(GrEmplControl1.PropertyNo,GrPropGroupLine.PropertyNo);
                        GrEmplControl1.SetRange(GrEmplControl1.PropertyLineNo,GrPropGroupLine.PropertyLineNo);
                        if GrEmplControl1.Find('-') then begin
                          repeat
                            if (GrEmplControl1.DimensionFromDate <= Today) and (GrEmplControl1.DimensionToDate >= Today) or
                              (GrEmplControl1.DimensionFromDate <= Today) and (GrEmplControl1.DimensionToDate = 0D) then begin
                              LbWork := false;
                            end;
                          until GrEmplControl1.Next = 0;
                        end;
                      until GrPropGroupLine.Next = 0;
                    end;
                  end;
                  if LbWork then begin
                    GrEmplControl.CalcFields(GrEmplControl.Name);
                    if (GrEmplControl.DimensionFromDate <= Today) and (GrEmplControl.DimensionToDate >= Today) or
                      (GrEmplControl.DimensionFromDate <= Today) and (GrEmplControl.DimensionToDate = 0D) then begin
                      if GrEmplControl.DimensionCurrentHead = true then begin
                        LiCountEmplHead := LiCountEmplHead + 1;
                        GtmEmployeeHead[GiRecCount,LiCountEmplHead] := GrEmplControl.Name;
                        if GoOutput = GoOutput::"Employee/Job" then begin
                          GrEmplControl1.Reset;
                          GrEmplControl1.SetRange(GrEmplControl1."Employee No.",GrEmplControl."Employee No.");
                          GrEmplControl1.SetRange(GrEmplControl1.PropertyType,GrEmplControl1.PropertyType::Job);
                          if GrEmplControl1.Find('-') then begin
                            repeat
                              if (GrEmplControl1.DimensionFromDate <= Today) and (GrEmplControl1.DimensionToDate >= Today) or
                                (GrEmplControl1.DimensionFromDate <= Today) and (GrEmplControl1.DimensionToDate = 0D) then begin
                                GrEmplControl1.CalcFields(GrEmplControl1.PropertyDescription);
                                GtmEmployeeHeadJob[GiRecCount,LiCountEmplHead] := GrEmplControl1.PropertyDescription;
                              end;
                            until GrEmplControl1.Next = 0;
                          end;
                        end;
                      end else begin
                        LiCountEmpl := LiCountEmpl + 1;
                        GtmEmployee[GiRecCount,LiCountEmpl] := GrEmplControl.Name;
                        if GoOutput = GoOutput::"Employee/Job" then begin
                          GrEmplControl1.Reset;
                          GrEmplControl1.SetRange(GrEmplControl1."Employee No.",GrEmplControl."Employee No.");
                          GrEmplControl1.SetRange(GrEmplControl1.PropertyType,GrEmplControl1.PropertyType::Job);
                          if GrEmplControl1.Find('-') then begin
                            repeat
                              if (GrEmplControl1.DimensionFromDate <= Today) and (GrEmplControl1.DimensionToDate >= Today) or
                                (GrEmplControl1.DimensionFromDate <= Today) and (GrEmplControl1.DimensionToDate = 0D) then begin
                                GrEmplControl1.CalcFields(GrEmplControl1.PropertyDescription);
                                GtmEmployeeJob[GiRecCount,LiCountEmpl] := GrEmplControl1.PropertyDescription;
                              end;
                            until GrEmplControl1.Next = 0;
                          end;
                        end;
                      end;
                    end;
                  end;
                until GrEmplControl.Next = 0;
              end;
            end;
            NextLevel(GrDimValue);
          until GrDimValue.Next = 0;
        end;

        GiRecCount := GiRecCount + 1;
        Rec.SetRange(Rec.Number,1,GiRecCount);
        if Rec.Find('-') then;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        GvDimValue.Reset;
        if GvDimValue.Find('-') then begin
          repeat
            GvDimValue.Delete;
          until GvDimValue.Next = 0;
        end;

        GvEmplControl.Reset;
        if GvEmplControl.Find('-') then begin
          repeat
            GvEmplControl.Delete;
          until GvEmplControl.Next = 0;
        end;

        GvEmplControl1.Reset;
        if GvEmplControl1.Find('-') then begin
          repeat
            GvEmplControl1.Delete;
          until GvEmplControl1.Next = 0;
        end;

        GrDimValue.Reset;
        if GrDimValue.Find('-') then begin
          repeat
            GvDimValue.Copy(GrDimValue);
            GvDimValue.Insert;
        #147..149
        GrEmplControl.Reset;
        if GrEmplControl.Find('-') then begin
          repeat
            GvEmplControl.Copy(GrEmplControl);
            GvEmplControl.Insert;
            GvEmplControl1.Copy(GrEmplControl);
            GvEmplControl1.Insert;
          until GrEmplControl.Next = 0;
        end;

        #1..16
        Clear(GtmEmployeeSubHead);
        Clear(GtmEmployee);
        Clear(GtmEmployeeHeadJob);
        Clear(GtmEmployeeSubHeadJob);
        Clear(GtmEmployeeJob);
        Clear(GtmApprentice);
        Clear(GtmApprenticeJob);
        Clear(GtmSubContractor);
        Clear(GtmSubContractorJob);
        Clear(GtmLeasedLabourer);
        Clear(GtmLeasedLabourerJob);
        Clear(GtmServiceProvider);
        Clear(GtmServiceProviderJob);
        Clear(GtmTrainee);
        Clear(GtmTraineeJob);
        Clear(GtmStudent);
        Clear(GtmStudentJob);
        #20..24
        GvDimValue.Reset;
        GvDimValue.SetRange(GvDimValue.DimensionCode,GcDimensionCode);
        if GcDimensionValue <> '' then begin
          GvDimValue.SetRange(GvDimValue.DimensionValue,GcDimensionValue);
        end else begin
          GvDimValue.SetRange(GvDimValue.DimensionStructureType,GvDimValue.DimensionStructureType::"Top Level");
        end;
        if GvDimValue.Find('-') then begin
          repeat
            if GbOnlyActive then begin
              if (GvDimValue.DimensionFromDate <= Today) and (GvDimValue.DimensionToDate >= Today) or
                (GvDimValue.DimensionFromDate <= Today) and (GvDimValue.DimensionToDate = 0D) or
                (GvDimValue.DimensionFromDate = 0D) and (GvDimValue.DimensionToDate = 0D) then begin
                GiRecCount := GiRecCount + 1;
                GcmCode1[GiRecCount] := Format(GiRecCount);
                GcmCode2[GiRecCount] := GvDimValue.DimensionValue;
                if StrLen(GvDimValue.DimensionDescription) > 80 then begin
                  GtmLongtext[GiRecCount] := PadStr(GvDimValue.DimensionDescription,80);
                end else begin
                  GtmLongtext[GiRecCount] := GvDimValue.DimensionDescription;
                end;
                GnmDecimal1[GiRecCount] := GvDimValue.NumberOfDimUnitsPlanned;
                GnmDecimal2[GiRecCount] := GvDimValue.NumberOfDimUnitsFilled;
                GnmDecimal3[GiRecCount] := GvDimValue.NumberOfDimUnitsUnfilled;
                GnmDecimal4[GiRecCount] := GvDimValue.NumberOfDimUnitsOverstaffed;
                GtmShorttext[GiRecCount] := GvDimValue.DimensionDescription2;
                GdmDate1[GiRecCount] := GvDimValue.DimensionFromDate;
                GdmDate2[GiRecCount] := GvDimValue.DimensionToDate;
        #52..56
              GcmCode2[GiRecCount] := GvDimValue.DimensionValue;
              if StrLen(GvDimValue.DimensionDescription) > 80 then begin
                GtmLongtext[GiRecCount] := PadStr(GvDimValue.DimensionDescription,80);
              end else begin
                GtmLongtext[GiRecCount] := GvDimValue.DimensionDescription;
              end;
              GnmDecimal1[GiRecCount] := GvDimValue.NumberOfDimUnitsPlanned;
              GnmDecimal2[GiRecCount] := GvDimValue.NumberOfDimUnitsFilled;
              GnmDecimal3[GiRecCount] := GvDimValue.NumberOfDimUnitsUnfilled;
              GnmDecimal4[GiRecCount] := GvDimValue.NumberOfDimUnitsOverstaffed;
              GtmShorttext[GiRecCount] := GvDimValue.DimensionDescription2;
              GdmDate1[GiRecCount] := GvDimValue.DimensionFromDate;
              GdmDate2[GiRecCount] := GvDimValue.DimensionToDate;
        #70..73
              LiCountEmplSubHead := 0;
              LiCountEmpl := 0;
              LiCountLeasedLabourer := 0;
              LiCountServiceProvider := 0;
              LiCountServiceProvider := 0;
              LiCountStudent := 0;
              LiCountSubContractor := 0;
              LiCountTrainee := 0;

              GvEmplControl.Reset;
              GvEmplControl.SetRange(GvEmplControl.ProcessingType,GvEmplControl.ProcessingType::"Employee Dimension");
              GvEmplControl.SetRange(GvEmplControl.DimensionCode,GvDimValue.DimensionCode);
              GvEmplControl.SetRange(GvEmplControl.DimensionValue,GvDimValue.DimensionValue);
              if GvEmplControl.Find('-') then begin
        #79..85
                        GvEmplControl1.CalcFields(GvEmplControl1.Name);
                        GvEmplControl1.Reset;
                        GvEmplControl1.SetRange(GvEmplControl1."Employee No.",GvEmplControl."Employee No.");
                        GvEmplControl1.SetRange(GvEmplControl1.PropertyType,GrPropGroupLine.PropertyType);
                        GvEmplControl1.SetRange(GvEmplControl1.PropertyNo,GrPropGroupLine.PropertyNo);
                        GvEmplControl1.SetRange(GvEmplControl1.PropertyLineNo,GrPropGroupLine.PropertyLineNo);
                        if GvEmplControl1.Find('-') then begin
                          repeat
                            if (GvEmplControl1.DimensionFromDate <= Today) and (GvEmplControl1.DimensionToDate >= Today) or
                              (GvEmplControl1.DimensionFromDate <= Today) and (GvEmplControl1.DimensionToDate = 0D) then begin
                              LbWork := false;
                            end;
                          until GvEmplControl1.Next = 0;
        #98..102
                    if (GvEmplControl.DimensionFromDate <= Today) and (GvEmplControl.DimensionToDate >= Today) or
                      (GvEmplControl.DimensionFromDate <= Today) and (GvEmplControl.DimensionToDate = 0D) then begin
                      if GvEmplControl.DimensionCurrentHead = true then begin
                        LiCountEmplHead := LiCountEmplHead + 1;
                        GvEmplControl.CalcFields(GvEmplControl.Name);
                        GtmEmployeeHead[GiRecCount,LiCountEmplHead] := GvEmplControl.Name;
                        if GoOutput = GoOutput::"Employee/Job" then begin
                          GvEmplControl1.Reset;
                          GvEmplControl1.SetRange(GvEmplControl1."Employee No.",GvEmplControl."Employee No.");
                          GvEmplControl1.SetRange(GvEmplControl1.PropertyType,GvEmplControl1.PropertyType::Job);
                          if GvEmplControl1.Find('-') then begin
                            repeat
                              if (GvEmplControl1.DimensionFromDate <= Today) and (GvEmplControl1.DimensionToDate >= Today) or
                                (GvEmplControl1.DimensionFromDate <= Today) and (GvEmplControl1.DimensionToDate = 0D) then begin
                                GvEmplControl1.CalcFields(GvEmplControl1.PropertyDescription);
                                GtmEmployeeHeadJob[GiRecCount,LiCountEmplHead] := GvEmplControl1.PropertyDescription;
                              end;
                            until GvEmplControl1.Next = 0;
        #121..123
                        if GvEmplControl.DimensionCurrentHeadStandIn = true then begin
                          LiCountEmplSubHead := LiCountEmplSubHead + 1;
                          GvEmplControl.CalcFields(GvEmplControl.Name);
                          GtmEmployeeSubHead[GiRecCount,LiCountEmplSubHead] := GvEmplControl.Name;
                          if GoOutput = GoOutput::"Employee/Job" then begin
                            GvEmplControl1.Reset;
                            GvEmplControl1.SetRange(GvEmplControl1."Employee No.",GvEmplControl."Employee No.");
                            GvEmplControl1.SetRange(GvEmplControl1.PropertyType,GvEmplControl1.PropertyType::Job);
                            if GvEmplControl1.Find('-') then begin
                              repeat
                                if (GvEmplControl1.DimensionFromDate <= Today) and (GvEmplControl1.DimensionToDate >= Today) or
                                  (GvEmplControl1.DimensionFromDate <= Today) and (GvEmplControl1.DimensionToDate = 0D) then begin
                                  GvEmplControl1.CalcFields(GvEmplControl1.PropertyDescription);
                                  GtmEmployeeSubHeadJob[GiRecCount,LiCountEmplSubHead] := GvEmplControl1.PropertyDescription;
                                end;
                              until GvEmplControl1.Next = 0;
                            end;
                          end;
                        end else begin
                          GrEmployee.Reset;
                          GrEmployee.SetRange(GrEmployee."No.",GvEmplControl."Employee No.");
                          if GrEmployee.Find('-') then begin
                            if GrEmployee.ProcessingStatus = GrEmployee.ProcessingStatus::Employee then begin
                              LiCountEmpl := LiCountEmpl + 1;
                              GvEmplControl.CalcFields(GvEmplControl.Name);
                              GtmEmployee[GiRecCount,LiCountEmpl] := GvEmplControl.Name;
                              if GoOutput = GoOutput::"Employee/Job" then begin
                                GvEmplControl1.Reset;
                                GvEmplControl1.SetRange(GvEmplControl1."Employee No.",GvEmplControl."Employee No.");
                                GvEmplControl1.SetRange(GvEmplControl1.PropertyType,GvEmplControl1.PropertyType::Job);
                                if GvEmplControl1.Find('-') then begin
                                  repeat
                                    if (GvEmplControl1.DimensionFromDate <= Today) and (GvEmplControl1.DimensionToDate >= Today) or
                                      (GvEmplControl1.DimensionFromDate <= Today) and (GvEmplControl1.DimensionToDate = 0D) then begin
                                      GvEmplControl1.CalcFields(GvEmplControl1.PropertyDescription);
                                      GtmEmployeeJob[GiRecCount,LiCountEmpl] := GvEmplControl1.PropertyDescription;
                                    end;
                                  until GvEmplControl1.Next = 0;
                                end;
                              end;
                            end;
                            if GrEmployee.ProcessingStatus = GrEmployee.ProcessingStatus::Apprentice then begin
                              LiCountApprentice := LiCountApprentice + 1;
                              GvEmplControl.CalcFields(GvEmplControl.Name);
                              GtmApprentice[GiRecCount,LiCountApprentice] := GvEmplControl.Name;
                              if GoOutput = GoOutput::"Employee/Job" then begin
                                GvEmplControl1.Reset;
                                GvEmplControl1.SetRange(GvEmplControl1."Employee No.",GvEmplControl."Employee No.");
                                GvEmplControl1.SetRange(GvEmplControl1.PropertyType,GvEmplControl1.PropertyType::Job);
                                if GvEmplControl1.Find('-') then begin
                                  repeat
                                    if (GvEmplControl1.DimensionFromDate <= Today) and (GvEmplControl1.DimensionToDate >= Today) or
                                      (GvEmplControl1.DimensionFromDate <= Today) and (GvEmplControl1.DimensionToDate = 0D) then begin
                                      GvEmplControl1.CalcFields(GvEmplControl1.PropertyDescription);
                                      GtmApprenticeJob[GiRecCount,LiCountApprentice] := GvEmplControl1.PropertyDescription;
                                    end;
                                  until GvEmplControl1.Next = 0;
                                end;
                              end;
                            end;
                            if GrEmployee.ProcessingStatus = GrEmployee.ProcessingStatus::"Sub Contractor" then begin
                              LiCountSubContractor := LiCountSubContractor + 1;
                              GvEmplControl.CalcFields(GvEmplControl.Name);
                              GtmSubContractor[GiRecCount,LiCountSubContractor] := GvEmplControl.Name;
                              if GoOutput = GoOutput::"Employee/Job" then begin
                                GvEmplControl1.Reset;
                                GvEmplControl1.SetRange(GvEmplControl1."Employee No.",GvEmplControl."Employee No.");
                                GvEmplControl1.SetRange(GvEmplControl1.PropertyType,GvEmplControl1.PropertyType::Job);
                                if GvEmplControl1.Find('-') then begin
                                  repeat
                                    if (GvEmplControl1.DimensionFromDate <= Today) and (GvEmplControl1.DimensionToDate >= Today) or
                                      (GvEmplControl1.DimensionFromDate <= Today) and (GvEmplControl1.DimensionToDate = 0D) then begin
                                      GvEmplControl1.CalcFields(GvEmplControl1.PropertyDescription);
                                      GtmSubContractorJob[GiRecCount,LiCountSubContractor] := GvEmplControl1.PropertyDescription;
                                    end;
                                  until GvEmplControl1.Next = 0;
                                end;
                              end;
                            end;
                           if GrEmployee.ProcessingStatus = GrEmployee.ProcessingStatus::"Leased Labourer" then begin
                              LiCountLeasedLabourer := LiCountLeasedLabourer + 1;
                              GvEmplControl.CalcFields(GvEmplControl.Name);
                              GtmLeasedLabourer[GiRecCount,LiCountLeasedLabourer] := GvEmplControl.Name;
                              if GoOutput = GoOutput::"Employee/Job" then begin
                                GvEmplControl1.Reset;
                                GvEmplControl1.SetRange(GvEmplControl1."Employee No.",GvEmplControl."Employee No.");
                                GvEmplControl1.SetRange(GvEmplControl1.PropertyType,GvEmplControl1.PropertyType::Job);
                                if GvEmplControl1.Find('-') then begin
                                  repeat
                                    if (GvEmplControl1.DimensionFromDate <= Today) and (GvEmplControl1.DimensionToDate >= Today) or
                                      (GvEmplControl1.DimensionFromDate <= Today) and (GvEmplControl1.DimensionToDate = 0D) then begin
                                      GvEmplControl1.CalcFields(GvEmplControl1.PropertyDescription);
                                      GtmLeasedLabourerJob[GiRecCount,LiCountLeasedLabourer] := GvEmplControl1.PropertyDescription;
                                    end;
                                  until GvEmplControl1.Next = 0;
                                end;
                              end;
                            end;
                            if GrEmployee.ProcessingStatus = GrEmployee.ProcessingStatus::"Service Provider" then begin
                              LiCountServiceProvider := LiCountServiceProvider + 1;
                              GvEmplControl.CalcFields(GvEmplControl.Name);
                              GtmServiceProvider[GiRecCount,LiCountServiceProvider] := GvEmplControl.Name;
                              if GoOutput = GoOutput::"Employee/Job" then begin
                                GvEmplControl1.Reset;
                                GvEmplControl1.SetRange(GvEmplControl1."Employee No.",GvEmplControl."Employee No.");
                                GvEmplControl1.SetRange(GvEmplControl1.PropertyType,GvEmplControl1.PropertyType::Job);
                                if GvEmplControl1.Find('-') then begin
                                  repeat
                                    if (GvEmplControl1.DimensionFromDate <= Today) and (GvEmplControl1.DimensionToDate >= Today) or
                                      (GvEmplControl1.DimensionFromDate <= Today) and (GvEmplControl1.DimensionToDate = 0D) then begin
                                      GvEmplControl1.CalcFields(GvEmplControl1.PropertyDescription);
                                      GtmServiceProviderJob[GiRecCount,LiCountServiceProvider] := GvEmplControl1.PropertyDescription;
                                    end;
                                  until GvEmplControl1.Next = 0;
                                end;
                              end;
                            end;
                            if GrEmployee.ProcessingStatus = GrEmployee.ProcessingStatus::Trainee then begin
                              LiCountTrainee := LiCountTrainee + 1;
                              GvEmplControl.CalcFields(GvEmplControl.Name);
                              GtmTrainee[GiRecCount,LiCountTrainee] := GvEmplControl.Name;
                              if GoOutput = GoOutput::"Employee/Job" then begin
                                GvEmplControl1.Reset;
                                GvEmplControl1.SetRange(GvEmplControl1."Employee No.",GvEmplControl."Employee No.");
                                GvEmplControl1.SetRange(GvEmplControl1.PropertyType,GvEmplControl1.PropertyType::Job);
                                if GvEmplControl1.Find('-') then begin
                                  repeat
                                    if (GvEmplControl1.DimensionFromDate <= Today) and (GvEmplControl1.DimensionToDate >= Today) or
                                      (GvEmplControl1.DimensionFromDate <= Today) and (GvEmplControl1.DimensionToDate = 0D) then begin
                                      GvEmplControl1.CalcFields(GvEmplControl1.PropertyDescription);
                                      GtmTraineeJob[GiRecCount,LiCountTrainee] := GvEmplControl1.PropertyDescription;
                                    end;
                                  until GvEmplControl1.Next = 0;
                                end;
                              end;
                            end;
                            if GrEmployee.ProcessingStatus = GrEmployee.ProcessingStatus::Student then begin
                              LiCountStudent := LiCountStudent + 1;
                              GvEmplControl.CalcFields(GvEmplControl.Name);
                              GtmStudent[GiRecCount,LiCountStudent] := GvEmplControl.Name;
                              if GoOutput = GoOutput::"Employee/Job" then begin
                                GvEmplControl1.Reset;
                                GvEmplControl1.SetRange(GvEmplControl1."Employee No.",GvEmplControl."Employee No.");
                                GvEmplControl1.SetRange(GvEmplControl1.PropertyType,GvEmplControl1.PropertyType::Job);
                                if GvEmplControl1.Find('-') then begin
                                  repeat
                                    if (GvEmplControl1.DimensionFromDate <= Today) and (GvEmplControl1.DimensionToDate >= Today) or
                                      (GvEmplControl1.DimensionFromDate <= Today) and (GvEmplControl1.DimensionToDate = 0D) then begin
                                      GvEmplControl1.CalcFields(GvEmplControl1.PropertyDescription);
                                      GtmStudentJob[GiRecCount,LiCountStudent] := GvEmplControl1.PropertyDescription;
                                    end;
                                  until GvEmplControl1.Next = 0;
                                end;
                              end;
                            end;
        #138..142
                until GvEmplControl.Next = 0;
              end;
            end;
            NextLevel(GvDimValue);
          until GvDimValue.Next = 0;
        end;

        #150..152
        */
        //end;


        //Unsupported feature: Code Modification on "VisioChartCreate(PROCEDURE 1000000001)".

        //procedure VisioChartCreate();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*

        GrProperty.Reset;
        GrProperty.SetRange(GrProperty."No.",'VO_SYSVI');
        GrProperty.SetRange(GrProperty.PropertyType,GrProperty.PropertyType::Template);
        if GrProperty.Find('-') then begin
          Clear(GrBLOBRef);
          GrProperty.CalcFields(GrProperty.AttachmentTemplateBLOB);
          if (GrProperty.AttachmentTemplateFilename <> '') and (GrProperty.AttachmentTemplateBLOB.HasValue) then begin
            LtTempFileName := GrProperty.AttachmentTemplateFilename;
            GrBLOBRef.Blob := GrProperty.AttachmentTemplateBLOB;
            LtTempFileName := Gu3TAutoMgt.BLOBExport(GrBLOBRef,LtTempFileName,false);
          end else begin
            Error(TgError002);
          end;
        end else begin
          Error(TgError002);
        end;

        VarRecCreate;

        GwWindow.Open(TgField001);

        if not IsClear(VisioApp) then begin
          Clear(VisioApp);
        end;

        Create(VisioApp,true,true);
        VisioApp.Visible := false;
        VisioApp.Documents.Add(LtTempFileName);

        VisioPage := VisioApp.ActivePage;

        NewLine[1] := 13;
        NewLine[2] := 10;

        VisioMasterShape := VisioPage.Shapes.Item(1);
        VisioMasterLine := VisioPage.Shapes.Item(2);

        LiI := 1;
        LiLastIndentation := 0;
        if GiRecCount > 0 then begin
          repeat
            if GcmCode1[LiI] <> '' then begin
              VisioShape := VisioPage.Drop(VisioMasterShape,0,0);
              VisioShape.Name := Format(GcmCode1[LiI]);
              VisioShape.Shapes.Item(1).Text := GtmLongtext[LiI];

              //Formatierung Kopf
              //Bold := 1;
              //Italic := 2;
              //Underline := 4;

              //ShapeChars := VisioShape.Shapes.Item(1).Characters;
              //ShapeChars."Begin" := 0;
              //ShapeChars."End" := ShapeChars.CharCount;
              //ShapeChars.CharProps(2,1 + 2 + 4);

              LtText := '';

              Clear(GimFormatPos);
              Clear(GimFormat);
              LiK := 1;

              //Formatierung Inhalt
              //Bold := 1;
              //Italic := 2;
              //Underline := 4;

              if (GoOutput = GoOutput::Employee) or (GoOutput = GoOutput::"Employee/Job") then begin

                if (GoOutput = GoOutput::Employee) then begin
                  for LiJ := 1 to 1000 do begin
                    if GtmEmployeeHead[LiI,LiJ] <> '' then begin

                      LiCharCountBegin := StrLen(LtText);
                      LtText := LtText + Format(GtmEmployeeHead[LiI,LiJ]) + NewLine;
                      LiCharCountEnd := StrLen(LtText);

                      if GbEmptyLine then begin
                        LtText := LtText + NewLine;
                      end;

                      LiK := LiK + 1;
                      GimFormatPos[LiK,1] := LiCharCountBegin;
                      GimFormatPos[LiK,2] := LiCharCountEnd;
                      GimFormat[LiK] := 1 + 0 + 0;

                    end;
                  end;

                  LtText := LtText + NewLine;

                  for LiJ := 1 to 1000 do begin
                    if GtmEmployee[LiI,LiJ] <> '' then begin

                      LiCharCountBegin := StrLen(LtText);
                      LtText := LtText + Format(GtmEmployee[LiI,LiJ]) + NewLine;
                      LiCharCountEnd := StrLen(LtText);

                      if GbEmptyLine then begin
                        LtText := LtText + NewLine;
                      end;

                      LiK := LiK + 1;
                      GimFormatPos[LiK,1] := LiCharCountBegin;
                      GimFormatPos[LiK,2] := LiCharCountEnd;
                      if GbEmployeesBold then begin
                        GimFormat[LiK] := 1 + 0 + 0;
                      end else begin
                        GimFormat[LiK] := 0 + 0 + 0;
                      end;

                    end;
                  end;
                end;

                if GoOutput = GoOutput::"Employee/Job" then begin
                  for LiJ := 1 to 1000 do begin
                    if GtmEmployeeHead[LiI,LiJ] <> '' then begin

                      LiCharCountBegin := StrLen(LtText);
                      LtText := LtText + Format(GtmEmployeeHead[LiI,LiJ]) + NewLine;
                      LiCharCountEnd := StrLen(LtText);

                      LiK := LiK + 1;
                      GimFormatPos[LiK,1] := LiCharCountBegin;
                      GimFormatPos[LiK,2] := LiCharCountEnd;
                      GimFormat[LiK] := 1 + 0 + 0;

                    end;
                    if GtmEmployeeHeadJob[LiI,LiJ] <> '' then begin

                      LiCharCountBegin := StrLen(LtText);
                      LtText := LtText + Format(GtmEmployeeHeadJob[LiI,LiJ]) + NewLine;
                      LiCharCountEnd := StrLen(LtText);

                      if GbEmptyLine then begin
                        LtText := LtText + NewLine;
                      end;

                      LiK := LiK + 1;
                      GimFormatPos[LiK,1] := LiCharCountBegin;
                      GimFormatPos[LiK,2] := LiCharCountEnd;
                      GimFormat[LiK] := 1 + 2 + 0;

                    end;
                  end;

                  LtText := LtText + NewLine;

                  for LiJ := 1 to 1000 do begin
                    if GtmEmployee[LiI,LiJ] <> '' then begin

                      LiCharCountBegin := StrLen(LtText);
                      LtText := LtText + Format(GtmEmployee[LiI,LiJ]) + NewLine;
                      LiCharCountEnd := StrLen(LtText);

                      LiK := LiK + 1;
                      GimFormatPos[LiK,1] := LiCharCountBegin;
                      GimFormatPos[LiK,2] := LiCharCountEnd;
                      if GbEmployeesBold then begin
                        GimFormat[LiK] := 1 + 0 + 0;
                      end else begin
                        GimFormat[LiK] := 0 + 0 + 0;
                      end;

                    end;
                    if GtmEmployeeJob[LiI,LiJ] <> '' then begin

                      LiCharCountBegin := StrLen(LtText);
                      LtText := LtText + Format(GtmEmployeeJob[LiI,LiJ]) + NewLine;
                      LiCharCountEnd := StrLen(LtText);

                      if GbEmptyLine then begin
                        LtText := LtText + NewLine;
                      end;

                      LiK := LiK + 1;
                      GimFormatPos[LiK,1] := LiCharCountBegin;
                      GimFormatPos[LiK,2] := LiCharCountEnd;
                      GimFormat[LiK] := 0 + 2 + 0;
                    end;
                  end;
                end;

              end else begin
                if GoOutput = GoOutput::"Dimension-Units" then begin
                  LtText := LtText + TgText011 + Format(GnmDecimal1[LiI]) + NewLine;
                  LtText := LtText + TgText012 + Format(GnmDecimal2[LiI]) + NewLine;
                  LtText := LtText + TgText013 + Format(GnmDecimal3[LiI]) + NewLine;
                  LtText := LtText + TgText014 + Format(GnmDecimal4[LiI]);
                end;
              end;

              VisioShape.Shapes.Item(2).Text := LtText;

              for LiK := 1 to 1000 do begin
                if (GimFormatPos[LiK,2] > 0) then begin
                  ShapeChars := VisioShape.Shapes.Item(2).Characters;
                  ShapeChars."Begin" := GimFormatPos[LiK,1];
                  ShapeChars."End" := GimFormatPos[LiK,2];
                  ShapeChars.CharProps(2,GimFormat[LiK]);
                end;
              end;

              if LiLastIndentation > 0 then begin
                if GimIndentation[LiI] <= LiLastIndentation then begin
                  LiJ := LiI;
                  LbExit := false;
                  repeat
                    LiJ := LiJ - 1;
                    if LiJ > 0 then begin
                      if GimIndentation[LiJ] < GimIndentation[LiI] then begin
                        VisioShape := VisioPage.Drop(VisioMasterLine,0,0);

                        VisioCell := VisioPage.Shapes.Item(Format(GcmCode1[LiJ])).Cells('Connections.X6');
                        VisioShape.Cells('BeginX').GlueTo(VisioCell);

                        VisioCell := VisioPage.Shapes.Item(Format(GcmCode1[LiI])).Cells('Connections.X9');
                        VisioShape.Cells('EndX').GlueTo(VisioCell);
                        LbExit := true;
                      end;
                    end;
                  until (LiJ <= 1) or LbExit;
                end else begin
                  if GimIndentation[LiI] > LiLastIndentation then begin
                    LiJ := LiI;
                    LiJ := LiJ - 1;
                    if LiJ > 0 then begin
                      VisioShape := VisioPage.Drop(VisioMasterLine,0,0);

                      VisioCell := VisioPage.Shapes.Item(Format(GcmCode1[LiJ])).Cells('Connections.X6');
                      VisioShape.Cells('BeginX').GlueTo(VisioCell);

                      VisioCell := VisioPage.Shapes.Item(Format(GcmCode1[LiI])).Cells('Connections.X9');
                      VisioShape.Cells('EndX').GlueTo(VisioCell);
                    end;
                  end;
                end;
              end;

              LiLastIndentation := GimIndentation[LiI];
            end;

            LiI := LiI + 1;
          until LiI > GiRecCount;
        end;

        GwWindow.Close;

        VisioMasterShape.Delete();
        VisioMasterLine.Delete();

        VisioApp.Visible := true;
        VisioPage.Layout;

        Clear(VisioApp);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..69
                for LiJ := 1 to 1000 do begin
                  if GtmEmployeeHead[LiI,LiJ] <> '' then begin
                    LiCharCountBegin := StrLen(LtText);
                    LtText := LtText + Format(GtmEmployeeHead[LiI,LiJ]) + NewLine;
                    LiCharCountEnd := StrLen(LtText);
                    if (GoOutput = GoOutput::Employee) then begin
        #79..81
                    end;
                    LiK := LiK + 1;
                    GimFormatPos[LiK,1] := LiCharCountBegin;
                    GimFormatPos[LiK,2] := LiCharCountEnd;
                    GimFormat[LiK] := 1 + 0 + 0;
                  end;
                  if (GoOutput = GoOutput::"Employee/Job") then begin
                    if GtmEmployeeHeadJob[LiI,LiJ] <> '' then begin
        #133..135
        #100..102
        #83..85
                      GimFormat[LiK] := 1 + 2 + 0;
                    end;
                  end;
                  if GtmEmployeeSubHead[LiI,LiJ] <> '' then begin
                    LiCharCountBegin := StrLen(LtText);
                    LtText := LtText + Format(GtmEmployeeSubHead[LiI,LiJ]) + NewLine;
                    LiCharCountEnd := StrLen(LtText);
                    if (GoOutput = GoOutput::Employee) then begin
        #137..139
                    end;
                    LiK := LiK + 1;
                    GimFormatPos[LiK,1] := LiCharCountBegin;
                    GimFormatPos[LiK,2] := LiCharCountEnd;
                    GimFormat[LiK] := 1 + 0 + 0;
                  end;
                  if (GoOutput = GoOutput::"Employee/Job") then begin
                    if GtmEmployeeSubHeadJob[LiI,LiJ] <> '' then begin
                      LiCharCountBegin := StrLen(LtText);
                      LtText := LtText + Format(GtmEmployeeSubHeadJob[LiI,LiJ]) + NewLine;
                      LiCharCountEnd := StrLen(LtText);
        #174..176
        #104..106
                      GimFormat[LiK] := 1 + 2 + 0;
        #113..115
                if GtmEmployee[LiI,1] <> '' then begin
                  LtText := LtText + NewLine;
                  LtText := LtText + TgText020 + NewLine;
                end;
                for LiJ := 1 to 1000 do begin
                  if GtmEmployee[LiI,LiJ] <> '' then begin
                    LiCharCountBegin := StrLen(LtText);
                    LtText := LtText + Format(GtmEmployee[LiI,LiJ]) + NewLine;
                    LiCharCountEnd := StrLen(LtText);
                    if (GoOutput = GoOutput::Employee) then begin
                      if GbEmptyLine then begin
                        LtText := LtText + NewLine;
                      end;
                    end;
                    LiK := LiK + 1;
                    GimFormatPos[LiK,1] := LiCharCountBegin;
                    GimFormatPos[LiK,2] := LiCharCountEnd;
                    if GbEmployeesBold then begin
                      GimFormat[LiK] := 1 + 0 + 0;
                    end else begin
                      GimFormat[LiK] := 0 + 0 + 0;
                    end;
                  end;
                  if (GoOutput = GoOutput::"Employee/Job") then begin
                    if GtmEmployeeJob[LiI,LiJ] <> '' then begin
        #170..172
                      if GbEmptyLine then begin
                        LtText := LtText + NewLine;
                      end;
        #125..127
        #181..184
                if GtmApprentice[LiI,1] <> '' then begin
                  LtText := LtText + NewLine;
                  LtText := LtText + TgText021 + NewLine;
                end;
                for LiJ := 1 to 1000 do begin
                  if GtmApprentice[LiI,LiJ] <> '' then begin
                    LiCharCountBegin := StrLen(LtText);
                    LtText := LtText + Format(GtmApprentice[LiI,LiJ]) + NewLine;
                    LiCharCountEnd := StrLen(LtText);
                    if (GoOutput = GoOutput::Employee) then begin
                      if GbEmptyLine then begin
                        LtText := LtText + NewLine;
                      end;
                    end;
                    LiK := LiK + 1;
                    GimFormatPos[LiK,1] := LiCharCountBegin;
                    GimFormatPos[LiK,2] := LiCharCountEnd;
                    if GbEmployeesBold then begin
                      GimFormat[LiK] := 1 + 0 + 0;
                    end else begin
                      GimFormat[LiK] := 0 + 0 + 0;
                    end;
                  end;
                  if (GoOutput = GoOutput::"Employee/Job") then begin
                    if GtmApprenticeJob[LiI,LiJ] <> '' then begin
                      LiCharCountBegin := StrLen(LtText);
                      LtText := LtText + Format(GtmApprenticeJob[LiI,LiJ]) + NewLine;
                      LiCharCountEnd := StrLen(LtText);
                      if GbEmptyLine then begin
                        LtText := LtText + NewLine;
                      end;
        #141..143
                      GimFormat[LiK] := 0 + 2 + 0;
        #237..239
                if GtmLeasedLabourer[LiI,1] <> '' then begin
                  LtText := LtText + NewLine;
                  LtText := LtText + TgText022 + NewLine;
                end;
                for LiJ := 1 to 1000 do begin
                  if GtmLeasedLabourer[LiI,LiJ] <> '' then begin
                    LiCharCountBegin := StrLen(LtText);
                    LtText := LtText + Format(GtmLeasedLabourer[LiI,LiJ]) + NewLine;
                    LiCharCountEnd := StrLen(LtText);
                    if (GoOutput = GoOutput::Employee) then begin
                      if GbEmptyLine then begin
                        LtText := LtText + NewLine;
                      end;
                    end;
                    LiK := LiK + 1;
                    GimFormatPos[LiK,1] := LiCharCountBegin;
                    GimFormatPos[LiK,2] := LiCharCountEnd;
                    if GbEmployeesBold then begin
                      GimFormat[LiK] := 1 + 0 + 0;
                    end else begin
                      GimFormat[LiK] := 0 + 0 + 0;
                    end;
                  end;
                  if (GoOutput = GoOutput::"Employee/Job") then begin
                    if GtmLeasedLabourerJob[LiI,LiJ] <> '' then begin
                      LiCharCountBegin := StrLen(LtText);
                      LtText := LtText + Format(GtmLeasedLabourerJob[LiI,LiJ]) + NewLine;
                      LiCharCountEnd := StrLen(LtText);
                      if GbEmptyLine then begin
                        LtText := LtText + NewLine;
                      end;
        #158..160
                      GimFormat[LiK] := 0 + 2 + 0;
                    end;
                  end;
                end;
                if GtmSubContractor[LiI,1] <> '' then begin
                  LtText := LtText + NewLine;
                  LtText := LtText + TgText023 + NewLine;
                end;
                for LiJ := 1 to 1000 do begin
                  if GtmSubContractor[LiI,LiJ] <> '' then begin
                    LiCharCountBegin := StrLen(LtText);
                    LtText := LtText + Format(GtmSubContractor[LiI,LiJ]) + NewLine;
                    LiCharCountEnd := StrLen(LtText);
                    if (GoOutput = GoOutput::Employee) then begin
                      if GbEmptyLine then begin
                        LtText := LtText + NewLine;
                      end;
                    end;
                    LiK := LiK + 1;
                    GimFormatPos[LiK,1] := LiCharCountBegin;
                    GimFormatPos[LiK,2] := LiCharCountEnd;
                    if GbEmployeesBold then begin
                      GimFormat[LiK] := 1 + 0 + 0;
                    end else begin
                      GimFormat[LiK] := 0 + 0 + 0;
                    end;
                  end;
                  if (GoOutput = GoOutput::"Employee/Job") then begin
                    if GtmSubContractorJob[LiI,LiJ] <> '' then begin
                      LiCharCountBegin := StrLen(LtText);
                      LtText := LtText + Format(GtmSubContractorJob[LiI,LiJ]) + NewLine;
                      LiCharCountEnd := StrLen(LtText);
                      if GbEmptyLine then begin
                        LtText := LtText + NewLine;
                      end;
        #178..184
                if GtmServiceProvider[LiI,1] <> '' then begin
                  LtText := LtText + NewLine;
                  LtText := LtText + TgText024 + NewLine;
                end;
                for LiJ := 1 to 1000 do begin
                  if GtmServiceProvider[LiI,LiJ] <> '' then begin
                    LiCharCountBegin := StrLen(LtText);
                    LtText := LtText + Format(GtmServiceProvider[LiI,LiJ]) + NewLine;
                    LiCharCountEnd := StrLen(LtText);
                    if (GoOutput = GoOutput::Employee) then begin
                      if GbEmptyLine then begin
                        LtText := LtText + NewLine;
                      end;
                    end;
                    LiK := LiK + 1;
                    GimFormatPos[LiK,1] := LiCharCountBegin;
                    GimFormatPos[LiK,2] := LiCharCountEnd;
                    if GbEmployeesBold then begin
                      GimFormat[LiK] := 1 + 0 + 0;
                    end else begin
                      GimFormat[LiK] := 0 + 0 + 0;
                    end;
                  end;
                  if (GoOutput = GoOutput::"Employee/Job") then begin
                    if GtmServiceProviderJob[LiI,LiJ] <> '' then begin
                      LiCharCountBegin := StrLen(LtText);
                      LtText := LtText + Format(GtmServiceProviderJob[LiI,LiJ]) + NewLine;
                      LiCharCountEnd := StrLen(LtText);
                      if GbEmptyLine then begin
                        LtText := LtText + NewLine;
                      end;
                      LiK := LiK + 1;
                      GimFormatPos[LiK,1] := LiCharCountBegin;
                      GimFormatPos[LiK,2] := LiCharCountEnd;
                      GimFormat[LiK] := 0 + 2 + 0;
                    end;
                  end;
                end;
                if GtmTrainee[LiI,1] <> '' then begin
                  LtText := LtText + NewLine;
                  LtText := LtText + TgText025 + NewLine;
                end;
                for LiJ := 1 to 1000 do begin
                  if GtmTrainee[LiI,LiJ] <> '' then begin
                    LiCharCountBegin := StrLen(LtText);
                    LtText := LtText + Format(GtmTrainee[LiI,LiJ]) + NewLine;
                    LiCharCountEnd := StrLen(LtText);
                    if (GoOutput = GoOutput::Employee) then begin
                      if GbEmptyLine then begin
                        LtText := LtText + NewLine;
                      end;
                    end;
                    LiK := LiK + 1;
                    GimFormatPos[LiK,1] := LiCharCountBegin;
                    GimFormatPos[LiK,2] := LiCharCountEnd;
                    if GbEmployeesBold then begin
                      GimFormat[LiK] := 1 + 0 + 0;
                    end else begin
                      GimFormat[LiK] := 0 + 0 + 0;
                    end;
                  end;
                  if (GoOutput = GoOutput::"Employee/Job") then begin
                    if GtmTraineeJob[LiI,LiJ] <> '' then begin
                      LiCharCountBegin := StrLen(LtText);
                      LtText := LtText + Format(GtmTraineeJob[LiI,LiJ]) + NewLine;
                      LiCharCountEnd := StrLen(LtText);
                      if GbEmptyLine then begin
                        LtText := LtText + NewLine;
                      end;
                      LiK := LiK + 1;
                      GimFormatPos[LiK,1] := LiCharCountBegin;
                      GimFormatPos[LiK,2] := LiCharCountEnd;
                      GimFormat[LiK] := 0 + 2 + 0;
                    end;
                  end;
                end;
                if GtmStudent[LiI,1] <> '' then begin
                  LtText := LtText + NewLine;
                  LtText := LtText + TgText026 + NewLine;
                end;
                for LiJ := 1 to 1000 do begin
                  if GtmStudent[LiI,LiJ] <> '' then begin
                    LiCharCountBegin := StrLen(LtText);
                    LtText := LtText + Format(GtmStudent[LiI,LiJ]) + NewLine;
                    LiCharCountEnd := StrLen(LtText);
                    if (GoOutput = GoOutput::Employee) then begin
                      if GbEmptyLine then begin
                        LtText := LtText + NewLine;
                      end;
                    end;
                    LiK := LiK + 1;
                    GimFormatPos[LiK,1] := LiCharCountBegin;
                    GimFormatPos[LiK,2] := LiCharCountEnd;
                    if GbEmployeesBold then begin
                      GimFormat[LiK] := 1 + 0 + 0;
                    end else begin
                      GimFormat[LiK] := 0 + 0 + 0;
                    end;
                  end;
                  if (GoOutput = GoOutput::"Employee/Job") then begin
                    if GtmStudentJob[LiI,LiJ] <> '' then begin
                      LiCharCountBegin := StrLen(LtText);
                      LtText := LtText + Format(GtmStudentJob[LiI,LiJ]) + NewLine;
                      LiCharCountEnd := StrLen(LtText);
                      if GbEmptyLine then begin
                        LtText := LtText + NewLine;
                      end;
                      LiK := LiK + 1;
                      GimFormatPos[LiK,1] := LiCharCountBegin;
                      GimFormatPos[LiK,2] := LiCharCountEnd;
                      GimFormat[LiK] := 0 + 2 + 0;
                    end;
                  end;
                end;
                LtText := LtText + NewLine;
        #186..257
        */
        //end;

        //Unsupported feature: Variable Insertion (Variable: LiCountEmplSubHead) (VariableCollection) on "NextLevel(PROCEDURE 1000000000)".


        //Unsupported feature: Variable Insertion (Variable: LiCountApprentice) (VariableCollection) on "NextLevel(PROCEDURE 1000000000)".


        //Unsupported feature: Variable Insertion (Variable: LiCountSubContractor) (VariableCollection) on "NextLevel(PROCEDURE 1000000000)".


        //Unsupported feature: Variable Insertion (Variable: LiCountLeasedLabourer) (VariableCollection) on "NextLevel(PROCEDURE 1000000000)".


        //Unsupported feature: Variable Insertion (Variable: LiCountServiceProvider) (VariableCollection) on "NextLevel(PROCEDURE 1000000000)".


        //Unsupported feature: Variable Insertion (Variable: LiCountTrainee) (VariableCollection) on "NextLevel(PROCEDURE 1000000000)".


        //Unsupported feature: Variable Insertion (Variable: LiCountStudent) (VariableCollection) on "NextLevel(PROCEDURE 1000000000)".



        //Unsupported feature: Code Modification on "NextLevel(PROCEDURE 1000000000)".

        //procedure NextLevel();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GiLevel := GiLevel + 1;
        GiIndentation := GiIndentation + 2;

        if (GrSetupTM.DimChartNumStructureLevels = 0) or (GrSetupTM.DimChartNumStructureLevels > GiLevel) then begin
          LrDimValue.Reset;
          LrDimValue.SetRange(LrDimValue.DimensionStructureType,LrDimValue.DimensionStructureType::"inferior to");
          LrDimValue.SetRange(LrDimValue.DimensionCodeStructure,PrDimValue.DimensionCode);
          LrDimValue.SetRange(LrDimValue.DimensionValueStructure,PrDimValue.DimensionValue);
          if LrDimValue.Find('-') then begin
            repeat
              if GbOnlyActive then begin
                if (LrDimValue.DimensionFromDate <= Today) and (LrDimValue.DimensionToDate >= Today) or
                  (LrDimValue.DimensionFromDate <= Today) and (LrDimValue.DimensionToDate = 0D) or
                  (LrDimValue.DimensionFromDate = 0D) and (LrDimValue.DimensionToDate = 0D) then begin
                  GiRecCount := GiRecCount + 1;
                  GcmCode1[GiRecCount] := Format(GiRecCount);
                  GcmCode2[GiRecCount] := LrDimValue.DimensionValue;
                  if StrLen(LrDimValue.DimensionDescription) > 80 then begin
                    GtmLongtext[GiRecCount] := PadStr(LrDimValue.DimensionDescription,80);
                  end else begin
                    GtmLongtext[GiRecCount] := LrDimValue.DimensionDescription;
                  end;
                  GnmDecimal1[GiRecCount] := LrDimValue.NumberOfDimUnitsPlanned;
                  GnmDecimal2[GiRecCount] := LrDimValue.NumberOfDimUnitsFilled;
                  GnmDecimal3[GiRecCount] := LrDimValue.NumberOfDimUnitsUnfilled;
                  GnmDecimal4[GiRecCount] := LrDimValue.NumberOfDimUnitsOverstaffed;
                  GtmShorttext[GiRecCount] := LrDimValue.DimensionDescription2;
                  GdmDate1[GiRecCount] := LrDimValue.DimensionFromDate;
                  GdmDate2[GiRecCount] := LrDimValue.DimensionToDate;
                  GimIndentation[GiRecCount] := GiIndentation;
                end;
              end else begin
                GiRecCount := GiRecCount + 1;
                GcmCode1[GiRecCount] := Format(GiRecCount);
                GcmCode2[GiRecCount] := LrDimValue.DimensionValue;
                if StrLen(LrDimValue.DimensionDescription) > 80 then begin
                  GtmLongtext[GiRecCount] := PadStr(LrDimValue.DimensionDescription,80);
                end else begin
                  GtmLongtext[GiRecCount] := LrDimValue.DimensionDescription;
                end;
                GnmDecimal1[GiRecCount] := LrDimValue.NumberOfDimUnitsPlanned;
                GnmDecimal2[GiRecCount] := LrDimValue.NumberOfDimUnitsFilled;
                GnmDecimal3[GiRecCount] := LrDimValue.NumberOfDimUnitsUnfilled;
                GnmDecimal4[GiRecCount] := LrDimValue.NumberOfDimUnitsOverstaffed;
                GtmShorttext[GiRecCount] := LrDimValue.DimensionDescription2;
                GdmDate1[GiRecCount] := LrDimValue.DimensionFromDate;
                GdmDate2[GiRecCount] := LrDimValue.DimensionToDate;
                GimIndentation[GiRecCount] := GiIndentation;
              end;
              if (GoOutput = GoOutput::Employee) or (GoOutput = GoOutput::"Employee/Job") then begin
                LiCountEmplHead := 0;
                LiCountEmpl := 0;
                GrEmplControl.SetRange(GrEmplControl.ProcessingType,GrEmplControl.ProcessingType::"Employee Dimension");
                GrEmplControl.SetRange(GrEmplControl.DimensionCode,LrDimValue.DimensionCode);
                GrEmplControl.SetRange(GrEmplControl.DimensionValue,LrDimValue.DimensionValue);
                if GrEmplControl.Find('-') then begin
                  repeat
                    LbWork := true;
                    if GcPropertyGroup <> '' then begin
                      GrPropGroupLine.Reset;
                      GrPropGroupLine.SetRange(GrPropGroupLine.PropertyGroupNo,GcPropertyGroup);
                      if GrPropGroupLine.Find('-') then begin
                        repeat
                          GrEmplControl1.Reset;
                          GrEmplControl1.SetRange(GrEmplControl1."Employee No.",GrEmplControl."Employee No.");
                          GrEmplControl1.SetRange(GrEmplControl1.PropertyType,GrPropGroupLine.PropertyType);
                          GrEmplControl1.SetRange(GrEmplControl1.PropertyNo,GrPropGroupLine.PropertyNo);
                          GrEmplControl1.SetRange(GrEmplControl1.PropertyLineNo,GrPropGroupLine.PropertyLineNo);
                          if GrEmplControl1.Find('-') then begin
                            repeat
                              if (GrEmplControl1.DimensionFromDate <= Today) and (GrEmplControl1.DimensionToDate >= Today) or
                                (GrEmplControl1.DimensionFromDate <= Today) and (GrEmplControl1.DimensionToDate = 0D) then begin
                                LbWork := false;
                              end;
                            until GrEmplControl1.Next = 0;
                          end;
                        until GrPropGroupLine.Next = 0;
                      end;
                    end;
                    if LbWork then begin
                      GrEmplControl.CalcFields(GrEmplControl.Name);
                      if (GrEmplControl.DimensionFromDate <= Today) and (GrEmplControl.DimensionToDate >= Today) or
                        (GrEmplControl.DimensionFromDate <= Today) and (GrEmplControl.DimensionToDate = 0D) then begin
                        if GrEmplControl.DimensionCurrentHead = true then begin
                          LiCountEmplHead := LiCountEmplHead + 1;
                          GtmEmployeeHead[GiRecCount,LiCountEmplHead] := GrEmplControl.Name;
                          if GoOutput = GoOutput::"Employee/Job" then begin
                            GrEmplControl1.Reset;
                            GrEmplControl1.SetRange(GrEmplControl1."Employee No.",GrEmplControl."Employee No.");
                            GrEmplControl1.SetRange(GrEmplControl1.PropertyType,GrEmplControl1.PropertyType::Job);
                            if GrEmplControl1.Find('-') then begin
                              repeat
                                if (GrEmplControl1.DimensionFromDate <= Today) and (GrEmplControl1.DimensionToDate >= Today) or
                                  (GrEmplControl1.DimensionFromDate <= Today) and (GrEmplControl1.DimensionToDate = 0D) then begin
                                  GrEmplControl1.CalcFields(GrEmplControl1.PropertyDescription);
                                  GtmEmployeeHeadJob[GiRecCount,LiCountEmplHead] := GrEmplControl1.PropertyDescription;
                                end;
                              until GrEmplControl1.Next = 0;
                            end;
                          end;
                        end else begin
                          LiCountEmpl := LiCountEmpl + 1;
                          GtmEmployee[GiRecCount,LiCountEmpl] := GrEmplControl.Name;
                          if GoOutput = GoOutput::"Employee/Job" then begin
                            GrEmplControl1.Reset;
                            GrEmplControl1.SetRange(GrEmplControl1."Employee No.",GrEmplControl."Employee No.");
                            GrEmplControl1.SetRange(GrEmplControl1.PropertyType,GrEmplControl1.PropertyType::Job);
                            if GrEmplControl1.Find('-') then begin
                              repeat
                                if (GrEmplControl1.DimensionFromDate <= Today) and (GrEmplControl1.DimensionToDate >= Today) or
                                  (GrEmplControl1.DimensionFromDate <= Today) and (GrEmplControl1.DimensionToDate = 0D) then begin
                                  GrEmplControl1.CalcFields(GrEmplControl1.PropertyDescription);
                                  GtmEmployeeJob[GiRecCount,LiCountEmpl] := GrEmplControl1.PropertyDescription;
                                end;
                              until GrEmplControl1.Next = 0;
                            end;
                          end;
                        end;
                      end;
                    end;
                  until GrEmplControl.Next = 0;
                end;
              end;
              NextLevel(LrDimValue);
            until LrDimValue.Next = 0;
          end;
        end;

        GiLevel := GiLevel - 1;
        GiIndentation := GiIndentation - 2;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..51
                LiCountEmplSubHead := 0;
                LiCountEmpl := 0;
                LiCountLeasedLabourer := 0;
                LiCountServiceProvider := 0;
                LiCountServiceProvider := 0;
                LiCountStudent := 0;
                LiCountSubContractor := 0;
                LiCountTrainee := 0;
                GvEmplControl.Reset;
                GvEmplControl.SetRange(GvEmplControl.ProcessingType,GvEmplControl.ProcessingType::"Employee Dimension");
                GvEmplControl.SetRange(GvEmplControl.DimensionCode,LrDimValue.DimensionCode);
                GvEmplControl.SetRange(GvEmplControl.DimensionValue,LrDimValue.DimensionValue);
                if GvEmplControl.Find('-') then begin
        #57..63
                          GvEmplControl1.CalcFields(GvEmplControl1.Name);
                          GvEmplControl1.Reset;
                          GvEmplControl1.SetRange(GvEmplControl1."Employee No.",GvEmplControl."Employee No.");
                          GvEmplControl1.SetRange(GvEmplControl1.PropertyType,GrPropGroupLine.PropertyType);
                          GvEmplControl1.SetRange(GvEmplControl1.PropertyNo,GrPropGroupLine.PropertyNo);
                          GvEmplControl1.SetRange(GvEmplControl1.PropertyLineNo,GrPropGroupLine.PropertyLineNo);
                          if GvEmplControl1.Find('-') then begin
                            repeat
                              if (GvEmplControl1.DimensionFromDate <= Today) and (GvEmplControl1.DimensionToDate >= Today) or
                                (GvEmplControl1.DimensionFromDate <= Today) and (GvEmplControl1.DimensionToDate = 0D) then begin
                                LbWork := false;
                              end;
                            until GvEmplControl1.Next = 0;
        #76..80
                      GvEmplControl.CalcFields(GvEmplControl.Name);
                      if (GvEmplControl.DimensionFromDate <= Today) and (GvEmplControl.DimensionToDate >= Today) or
                        (GvEmplControl.DimensionFromDate <= Today) and (GvEmplControl.DimensionToDate = 0D) then begin
                        if GvEmplControl.DimensionCurrentHead = true then begin
                          LiCountEmplHead := LiCountEmplHead + 1;
                          GvEmplControl.CalcFields(GvEmplControl.Name);
                          GtmEmployeeHead[GiRecCount,LiCountEmplHead] := GvEmplControl.Name;
                          if GoOutput = GoOutput::"Employee/Job" then begin
                            GvEmplControl1.Reset;
                            GvEmplControl1.SetRange(GvEmplControl1."Employee No.",GvEmplControl."Employee No.");
                            GvEmplControl1.SetRange(GvEmplControl1.PropertyType,GvEmplControl1.PropertyType::Job);
                            if GvEmplControl1.Find('-') then begin
                              repeat
                                if (GvEmplControl1.DimensionFromDate <= Today) and (GvEmplControl1.DimensionToDate >= Today) or
                                  (GvEmplControl1.DimensionFromDate <= Today) and (GvEmplControl1.DimensionToDate = 0D) then begin

                                  GvEmplControl1.CalcFields(GvEmplControl1.PropertyDescription);
                                  GtmEmployeeHeadJob[GiRecCount,LiCountEmplHead] := GvEmplControl1.PropertyDescription;
                                end;
                              until GvEmplControl1.Next = 0;
        #99..101
                          if GvEmplControl.DimensionCurrentHeadStandIn = true then begin
                            LiCountEmplSubHead := LiCountEmplSubHead + 1;
                            GvEmplControl.CalcFields(GvEmplControl.Name);
                            GtmEmployeeSubHead[GiRecCount,LiCountEmplSubHead] := GvEmplControl.Name;
                            if GoOutput = GoOutput::"Employee/Job" then begin
                              GvEmplControl1.Reset;
                              GvEmplControl1.SetRange(GvEmplControl1."Employee No.",GvEmplControl."Employee No.");
                              GvEmplControl1.SetRange(GvEmplControl1.PropertyType,GvEmplControl1.PropertyType::Job);
                              if GvEmplControl1.Find('-') then begin
                                repeat
                                  if (GvEmplControl1.DimensionFromDate <= Today) and (GvEmplControl1.DimensionToDate >= Today) or
                                    (GvEmplControl1.DimensionFromDate <= Today) and (GvEmplControl1.DimensionToDate = 0D) then begin
                                    GvEmplControl1.CalcFields(GvEmplControl1.PropertyDescription);
                                    GtmEmployeeSubHeadJob[GiRecCount,LiCountEmplSubHead] := GvEmplControl1.PropertyDescription;
                                  end;
                                until GvEmplControl1.Next = 0;
                              end;
                            end;
                          end else begin
                            GrEmployee.Reset;
                            GrEmployee.SetRange(GrEmployee."No.",GvEmplControl."Employee No.");
                            if GrEmployee.Find('-') then begin

                              if GrEmployee.ProcessingStatus = GrEmployee.ProcessingStatus::Employee then begin
                                LiCountEmpl := LiCountEmpl + 1;
                                GvEmplControl.CalcFields(GvEmplControl.Name);
                                GtmEmployee[GiRecCount,LiCountEmpl] := GvEmplControl.Name;
                                if GoOutput = GoOutput::"Employee/Job" then begin
                                  GvEmplControl1.Reset;
                                  GvEmplControl1.SetRange(GvEmplControl1."Employee No.",GvEmplControl."Employee No.");
                                  GvEmplControl1.SetRange(GvEmplControl1.PropertyType,GvEmplControl1.PropertyType::Job);
                                  if GvEmplControl1.Find('-') then begin
                                    repeat
                                      if (GvEmplControl1.DimensionFromDate <= Today) and (GvEmplControl1.DimensionToDate >= Today) or
                                        (GvEmplControl1.DimensionFromDate <= Today) and (GvEmplControl1.DimensionToDate = 0D) then begin
                                        GvEmplControl1.CalcFields(GvEmplControl1.PropertyDescription);
                                        GtmEmployeeJob[GiRecCount,LiCountEmpl] := GvEmplControl1.PropertyDescription;
                                      end;
                                    until GvEmplControl1.Next = 0;
                                  end;
                                end;
                              end;
                              if GrEmployee.ProcessingStatus = GrEmployee.ProcessingStatus::Apprentice then begin
                                LiCountApprentice := LiCountApprentice + 1;
                                GvEmplControl.CalcFields(GvEmplControl.Name);
                                GtmApprentice[GiRecCount,LiCountApprentice] := GvEmplControl.Name;
                                if GoOutput = GoOutput::"Employee/Job" then begin
                                  GvEmplControl1.Reset;
                                  GvEmplControl1.SetRange(GvEmplControl1."Employee No.",GvEmplControl."Employee No.");
                                  GvEmplControl1.SetRange(GvEmplControl1.PropertyType,GvEmplControl1.PropertyType::Job);
                                  if GvEmplControl1.Find('-') then begin
                                    repeat
                                      if (GvEmplControl1.DimensionFromDate <= Today) and (GvEmplControl1.DimensionToDate >= Today) or
                                        (GvEmplControl1.DimensionFromDate <= Today) and (GvEmplControl1.DimensionToDate = 0D) then begin
                                        GvEmplControl1.CalcFields(GvEmplControl1.PropertyDescription);
                                        GtmApprenticeJob[GiRecCount,LiCountApprentice] := GvEmplControl1.PropertyDescription;
                                      end;
                                    until GvEmplControl1.Next = 0;
                                  end;
                                end;
                              end;
                              if GrEmployee.ProcessingStatus = GrEmployee.ProcessingStatus::"Sub Contractor" then begin
                                LiCountSubContractor := LiCountSubContractor + 1;
                                GvEmplControl.CalcFields(GvEmplControl.Name);
                                GtmSubContractor[GiRecCount,LiCountSubContractor] := GvEmplControl.Name;
                                if GoOutput = GoOutput::"Employee/Job" then begin
                                  GvEmplControl1.Reset;
                                  GvEmplControl1.SetRange(GvEmplControl1."Employee No.",GvEmplControl."Employee No.");
                                  GvEmplControl1.SetRange(GvEmplControl1.PropertyType,GvEmplControl1.PropertyType::Job);
                                  if GvEmplControl1.Find('-') then begin
                                    repeat
                                      if (GvEmplControl1.DimensionFromDate <= Today) and (GvEmplControl1.DimensionToDate >= Today) or
                                        (GvEmplControl1.DimensionFromDate <= Today) and (GvEmplControl1.DimensionToDate = 0D) then begin
                                        GvEmplControl1.CalcFields(GvEmplControl1.PropertyDescription);
                                        GtmSubContractorJob[GiRecCount,LiCountSubContractor] := GvEmplControl1.PropertyDescription;
                                      end;
                                    until GvEmplControl1.Next = 0;
                                  end;
                                end;
                              end;
                             if GrEmployee.ProcessingStatus = GrEmployee.ProcessingStatus::"Leased Labourer" then begin
                                LiCountLeasedLabourer := LiCountLeasedLabourer + 1;
                                GvEmplControl.CalcFields(GvEmplControl.Name);
                                GtmLeasedLabourer[GiRecCount,LiCountLeasedLabourer] := GvEmplControl.Name;
                                if GoOutput = GoOutput::"Employee/Job" then begin
                                  GvEmplControl1.Reset;
                                  GvEmplControl1.SetRange(GvEmplControl1."Employee No.",GvEmplControl."Employee No.");
                                  GvEmplControl1.SetRange(GvEmplControl1.PropertyType,GvEmplControl1.PropertyType::Job);
                                  if GvEmplControl1.Find('-') then begin
                                    repeat
                                      if (GvEmplControl1.DimensionFromDate <= Today) and (GvEmplControl1.DimensionToDate >= Today) or
                                        (GvEmplControl1.DimensionFromDate <= Today) and (GvEmplControl1.DimensionToDate = 0D) then begin
                                        GvEmplControl1.CalcFields(GvEmplControl1.PropertyDescription);
                                        GtmLeasedLabourerJob[GiRecCount,LiCountLeasedLabourer] := GvEmplControl1.PropertyDescription;
                                      end;
                                    until GvEmplControl1.Next = 0;
                                  end;
                                end;
                              end;
                              if GrEmployee.ProcessingStatus = GrEmployee.ProcessingStatus::"Service Provider" then begin
                                LiCountServiceProvider := LiCountServiceProvider + 1;
                                GvEmplControl.CalcFields(GvEmplControl.Name);
                                GtmServiceProvider[GiRecCount,LiCountServiceProvider] := GvEmplControl.Name;
                                if GoOutput = GoOutput::"Employee/Job" then begin
                                  GvEmplControl1.Reset;
                                  GvEmplControl1.SetRange(GvEmplControl1."Employee No.",GvEmplControl."Employee No.");
                                  GvEmplControl1.SetRange(GvEmplControl1.PropertyType,GvEmplControl1.PropertyType::Job);
                                  if GvEmplControl1.Find('-') then begin
                                    repeat
                                      if (GvEmplControl1.DimensionFromDate <= Today) and (GvEmplControl1.DimensionToDate >= Today) or
                                        (GvEmplControl1.DimensionFromDate <= Today) and (GvEmplControl1.DimensionToDate = 0D) then begin
                                        GvEmplControl1.CalcFields(GvEmplControl1.PropertyDescription);
                                        GtmServiceProviderJob[GiRecCount,LiCountServiceProvider] := GvEmplControl1.PropertyDescription;
                                      end;
                                    until GvEmplControl1.Next = 0;
                                  end;
                                end;
                              end;
                              if GrEmployee.ProcessingStatus = GrEmployee.ProcessingStatus::Trainee then begin
                                LiCountTrainee := LiCountTrainee + 1;
                                GvEmplControl.CalcFields(GvEmplControl.Name);
                                GtmTrainee[GiRecCount,LiCountTrainee] := GvEmplControl.Name;
                                if GoOutput = GoOutput::"Employee/Job" then begin
                                  GvEmplControl1.Reset;
                                  GvEmplControl1.SetRange(GvEmplControl1."Employee No.",GvEmplControl."Employee No.");
                                  GvEmplControl1.SetRange(GvEmplControl1.PropertyType,GvEmplControl1.PropertyType::Job);
                                  if GvEmplControl1.Find('-') then begin
                                    repeat
                                      if (GvEmplControl1.DimensionFromDate <= Today) and (GvEmplControl1.DimensionToDate >= Today) or
                                        (GvEmplControl1.DimensionFromDate <= Today) and (GvEmplControl1.DimensionToDate = 0D) then begin
                                        GvEmplControl1.CalcFields(GvEmplControl1.PropertyDescription);
                                        GtmTraineeJob[GiRecCount,LiCountTrainee] := GvEmplControl1.PropertyDescription;
                                      end;
                                    until GvEmplControl1.Next = 0;
                                  end;
                                end;
                              end;
                              if GrEmployee.ProcessingStatus = GrEmployee.ProcessingStatus::Student then begin
                                LiCountStudent := LiCountStudent + 1;
                                GvEmplControl.CalcFields(GvEmplControl.Name);
                                GtmStudent[GiRecCount,LiCountStudent] := GvEmplControl.Name;
                                if GoOutput = GoOutput::"Employee/Job" then begin
                                  GvEmplControl1.Reset;
                                  GvEmplControl1.SetRange(GvEmplControl1."Employee No.",GvEmplControl."Employee No.");
                                  GvEmplControl1.SetRange(GvEmplControl1.PropertyType,GvEmplControl1.PropertyType::Job);
                                  if GvEmplControl1.Find('-') then begin
                                    repeat
                                      if (GvEmplControl1.DimensionFromDate <= Today) and (GvEmplControl1.DimensionToDate >= Today) or
                                        (GvEmplControl1.DimensionFromDate <= Today) and (GvEmplControl1.DimensionToDate = 0D) then begin
                                        GvEmplControl1.CalcFields(GvEmplControl1.PropertyDescription);
                                        GtmStudentJob[GiRecCount,LiCountStudent] := GvEmplControl1.PropertyDescription;
                                      end;
                                    until GvEmplControl1.Next = 0;
                                  end;
                                end;
                              end;
        #116..120
                  until GvEmplControl.Next = 0;
        #122..130
        */
        //end;

        //Unsupported feature: Property Modification (Id) on "VarRecCreate(PROCEDURE 3).LiCountEmplHead(Variable 1000000000)".


        //Unsupported feature: Property Modification (Id) on "VarRecCreate(PROCEDURE 3).LiCountEmpl(Variable 1000000001)".


        //Unsupported feature: Property Modification (Id) on "VarRecCreate(PROCEDURE 3).LbWork(Variable 1000000002)".

}

