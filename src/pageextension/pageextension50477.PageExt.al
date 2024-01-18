pageextension 50477 HISpageextension50477 extends "System Setup/T"
{

    //Unsupported feature: Property Insertion (ApplicationArea) on ""System Setup/T"(Page 5056706)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""System Setup/T"(Page 5056706)".

    layout
    {
        modify(GcPassword)
        {
            ApplicationArea = All;
        }
        modify(GcOrgGroup)
        {
            ApplicationArea = All;
        }
        modify(GbExportPerCompany)
        {
            ApplicationArea = All;
        }
        modify(GbAnonym)
        {
            ApplicationArea = All;
        }
        modify(GbExportBLOB)
        {
            ApplicationArea = All;
        }
        modify(GtFilterEmployee)
        {
            ApplicationArea = All;
        }
        modify(GdFilterFromDate)
        {
            ApplicationArea = All;
        }
        modify(GdFilterToDate)
        {
            ApplicationArea = All;
        }
        modify(GbInitTable)
        {
            ApplicationArea = All;
        }

        //Unsupported feature: Property Deletion (Enabled) on "GbExportBLOB(Control 1000000010)".


        //Unsupported feature: Code Modification on "GtFilterEmployee(Control 1000000013).OnLookup".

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
        #11..43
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
        #8..46
        */
        //end;
        addafter(GbInitTable)
        {
            field(HISGbShowError; GbShowError)
            {
                ApplicationArea = All;
                Caption = 'Show Error';
            }
        }
    }
    actions
    {
        modify("<Action1000000008>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1000000009>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1000000003>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
    }


    //Unsupported feature: Property Modification (Id) on "GbExportPerCompany(Variable 1000000063)".

    //var
    //>>>> ORIGINAL VALUE:
    //GbExportPerCompany : 1000000063;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GbExportPerCompany : 1000000001;
    //Variable type has not been exported.

    var
        GrBLOBRef: Record TempBlob;

    var
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;

    var
        GbShowError: Boolean;

    var
        TgText213: Label 'Should the data content really be exported anonymously?';

    var
        FSO: Automation;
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
        GaTab := 9;
        GaCR := 10;
        GaLF := 13;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if GuiAllowed then begin
          GuStdServices.TvUserPermissionCheckPage(CurrPage.ObjectId(false),GoPermissionType);
          if GoPermissionType = GoPermissionType::read then begin
            CurrPage.Editable(false);
            GbPermissionEnabled := false;
          end else begin
            GbPermissionEnabled := true;
          end;
        end;

        #1..3

        GbAnonym := true;
        */
        //end;

        //Unsupported feature: Variable Insertion (Variable: LbBLOB) (VariableCollection) on "DynamicExport(PROCEDURE 1000000001)".



        //Unsupported feature: Code Modification on "DynamicExport(PROCEDURE 1000000001)".

        //procedure DynamicExport();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //DynamicExport

        if GcOrgGroup = '' then begin
          Message(TgText200);
          exit;
        end;

        if (GdFilterFromDate <> 0D) and (GdFilterToDate = 0D) then begin
          Message(TgText201);
          exit;
        end;

        if (GdFilterFromDate = 0D) and (GdFilterToDate <> 0D) then begin
          Message(TgText201);
          exit;
        end;

        GtDynFilter := '';
        GrOrgGrLine.Reset;
        GrOrgGrLine.SetRange(GrOrgGrLine."Organization Group No.",GcOrgGroup);
        if GrOrgGrLine.Find('-') then begin
          repeat
            if GrOrgGrLine."Organization Value" <> '' then begin
              if StrLen(GtDynFilter + '|' + GrOrgGrLine."Organization Value") <= 1024 then begin
                if GtDynFilter = '' then begin
                  GtDynFilter := GrOrgGrLine."Organization Value";
                end else begin
                  GtDynFilter := GtDynFilter + '|' + GrOrgGrLine."Organization Value";
                end;
              end;
            end;
          until GrOrgGrLine.Next = 0;
        end;

        LtTargetFolder := '';
        if not BrowseForFolder(LtTargetFolder,'Export') then begin
          exit;
        end;
        LtTargetFolder := LtTargetFolder + '\export';

        if IsClear(FSO) then begin
          Create(FSO,false,true);
        end;

        if FSO.FolderExists(LtTargetFolder) then begin
          if not Confirm(TgText211,false) then begin
            Clear(FSO);
            exit;
          end;
        end;
        if FSO.FolderExists(LtTargetFolder) then begin
          FSO.DeleteFolder(LtTargetFolder);
        end;
        FSO.CreateFolder(LtTargetFolder);

        GrVarRec.Reset;
        GrVarRec.SetRange(GrVarRec."Code 3",UpperCase(UserId));
        if GrVarRec.Find('-') then begin
          repeat
            GrVarRec.DeleteAll;
          until GrVarRec.Next = 0;
        end;

        LiRecCount := 100000;
        GrCompany.Reset;
        if GrCompany.Find('-') then begin
          repeat
            GrSetup.ChangeCompany(GrCompany.Name);

            LiRecCount := LiRecCount + 1;
            GrVarRec.Reset;
            GrVarRec.Init;
            GrVarRec."Code 1" := PadStr((UpperCase(UserId)+'..................................................'),50)+Format(LiRecCount);
            GrVarRec.Insert;
            GrVarRec."Code 3" := UpperCase(UserId);
            GrVarRec."Longtext 1" := GrCompany.Name;
            GrVarRec."Integer 2" := LiI;
            if GrCompany.Name = CompanyName then begin
              GrVarRec."Boolean 1" := true;
            end;
            GrVarRec.Modify;
          until GrCompany.Next = 0;
        end;
        GrSetup.ChangeCompany(CompanyName);

        Commit;

        GrCompany.Reset;
        if not GbExportPerCompany then begin
          GrCompany.SetRange(GrCompany.Name,CompanyName);
        end else begin
          if GrVarRec.Find('-') then begin
            Clear(GfDiagAnal);
            GfDiagAnal.Def(5056706);
            GfDiagAnal.LookupMode(true);
            if GfDiagAnal.RunModal <> ACTION::LookupOK then begin
              Error(TgText222);
            end;
          end;
        end;

        GtUsedCompanies := '';
        LiTableMax := 0;
        GwWindow.Open(TgField001 + TgField002 + TgField003 + TgField004);
        if GrCompany.Find('-') then begin
          repeat
            LbExportCompany := true;
            if GbExportPerCompany then begin
              GrVarRec.Reset;
              GrVarRec.SetRange(GrVarRec."Code 3",UpperCase(UserId));
              GrVarRec.SetRange(GrVarRec."Longtext 1",GrCompany.Name);
              GrVarRec.SetRange(GrVarRec."Boolean 1",true);
              if not GrVarRec.Find('-') then begin
                LbExportCompany := false;
              end;
            end;
            if LbExportCompany then begin
              GwWindow.Update(1,GrCompany.Name);

              if StrLen(GtUsedCompanies + Format(GaCR) + '- ' + GrCompany.Name) <= 1024 then begin
                GtUsedCompanies := GtUsedCompanies + Format(GaCR) + '- ' + GrCompany.Name;
              end;

              LiTableCount := 0;
              if FSO.FolderExists(LtTargetFolder + '\' + GrCompany.Name) then begin
                FSO.DeleteFolder(LtTargetFolder + '\' + GrCompany.Name);
              end;
              FSO.CreateFolder(LtTargetFolder + '\' + GrCompany.Name);

              GrObject.ChangeCompany(GrCompany.Name);
              GrField.ChangeCompany(GrCompany.Name);

              GrObject.Reset;
              GrObject.SetRange(GrObject.Type,GrObject.Type::Table);
              GrObject.SetFilter(GrObject.ID,GtDynFilter);
              if GrObject.Find('-') then begin
                LiTableMax := GrObject.Count;

                repeat
                  LiTableCount := LiTableCount + 1;
                  GwWindow.Update(2,GrObject.Name);
                  GwWindow.Update(3,Format(LiTableCount) + '/' + Format(LiTableMax));
                  GwWindow.Update(4,(LiTableCount * (9999 / LiTableMax)) div 1);

                  LiFieldIndex := 0;
                  Clear(LimFieldNo);
                  Clear(LimFieldType);
                  Clear(LbmFieldAnonym);

                  LxFileDat.CreateTempFile;
                  LxFileDat.TextMode(true);

                  LxFileDat.Write(TgField100);
                  LxFileDat.Write(TgField110 + '=' + Format(GrObject.ID));
                  LxFileDat.Write(TgField111 + '=' + Format(GrObject.Name));
                  LxFileDat.Write(TgField112 + '=' + Format(GrObject."Version List"));
                  if GbAnonym then begin
                    LxFileDat.Write(TgField120 + '=TRUE');
                  end else begin
                    LxFileDat.Write(TgField120 + '=FALSE');
                  end;

                  LxFileDat.Write('');
                  LxFileDat.Write(TgField101);

                  GrField.Reset;
                  GrField.SetRange(GrField.TableNo,GrObject.ID);
                  if GrField.Find('-') then begin
                    repeat
                      LbLoop := false;
                      if (GrField.Enabled = false) then begin
                        LbLoop := true;
                      end;
                      if (GrField.Class <> GrField.Class::Normal) then begin
                        LbLoop := true;
                      end;
                      if (GrField.Type = GrField.Type::BLOB) and not GbExportBLOB then begin
                        LbLoop := true;
                      end;
                      if not LbLoop then begin
                        LiFieldIndex := LiFieldIndex + 1;
                        LimFieldNo[LiFieldIndex] := GrField."No.";
                        LimFieldType[LiFieldIndex] := GrField.Type;
                        LbmFieldAnonym[LiFieldIndex] := false;

                        if GbAnonym then begin
                          LbmFieldAnonym[LiFieldIndex] := CheckFieldAnonym(GrObject.ID,GrField."No.",GrField.FieldName);
                        end;

                        LtValue := '';
                        LtValue := LtValue + Format(GrField."No.") + Format(GaTab);
                        LtValue := LtValue + Format(GrField.FieldName) + Format(GaTab);
                        LtValue := LtValue + Format(GrField.Type);
                        LxFileDat.Write(LtValue);
                      end;
                    until GrField.Next = 0;
                  end;

                  LiRecMax := 0;
                  LiRecCount := 0;

                  GwWindow.Update(5,Format(0) + '/' + Format(0));
                  GwWindow.Update(6,0);

                  Clear(GrRecRef);
                  GrRecRef.Open(GrObject.ID,false,GrCompany.Name);

                  if (GrObject.ID = 5056260) then begin
                    if (GtFilterEmployee <> '') then begin
                      LFieldRef := GrRecRef.Field(1);
                      LFieldRef.SetFilter(GtFilterEmployee);
                    end;
                  end;
                  if (GrObject.ID = 5056320) then begin
                    if (GtFilterEmployee <> '') then begin
                      LFieldRef := GrRecRef.Field(1);
                      LFieldRef.SetFilter(GtFilterEmployee);
                    end;
                    if (GdFilterFromDate <> 0D) and (GdFilterToDate <> 0D) then begin
                      LFieldRef := GrRecRef.Field(2);
                      LFieldRef.SetRange(GdFilterFromDate,GdFilterToDate);
                    end;
                  end;
                  if (GrObject.ID = 5056321) then begin
                    if (GtFilterEmployee <> '') then begin
                      LFieldRef := GrRecRef.Field(1);
                      LFieldRef.SetFilter(GtFilterEmployee);
                    end;
                    if (GdFilterFromDate <> 0D) and (GdFilterToDate <> 0D) then begin
                      LFieldRef := GrRecRef.Field(2);
                      LFieldRef.SetRange(GdFilterFromDate,GdFilterToDate);
                    end;
                  end;
                  if (GrObject.ID = 5056323) then begin
                    if (GtFilterEmployee <> '') then begin
                      LFieldRef := GrRecRef.Field(1);
                      LFieldRef.SetFilter(GtFilterEmployee);
                    end;
                    if (GdFilterFromDate <> 0D) and (GdFilterToDate <> 0D) then begin
                      LFieldRef := GrRecRef.Field(2);
                      LFieldRef.SetRange(GdFilterFromDate,GdFilterToDate);
                    end;
                  end;
                  if (GrObject.ID = 5056324) then begin
                    if (GtFilterEmployee <> '') then begin
                      LFieldRef := GrRecRef.Field(1);
                      LFieldRef.SetFilter(GtFilterEmployee);
                    end;
                    if (GdFilterFromDate <> 0D) and (GdFilterToDate <> 0D) then begin
                      LFieldRef := GrRecRef.Field(2);
                      LFieldRef.SetRange(GdFilterFromDate,GdFilterToDate);
                    end;
                  end;
                  if (GrObject.ID = 5056325) then begin
                    if (GtFilterEmployee <> '') then begin
                      LFieldRef := GrRecRef.Field(1);
                      LFieldRef.SetFilter(GtFilterEmployee);
                    end;
                    if (GdFilterFromDate <> 0D) and (GdFilterToDate <> 0D) then begin
                      LFieldRef := GrRecRef.Field(3);
                      LFieldRef.SetRange(GdFilterFromDate,GdFilterToDate);
                    end;
                  end;
                  if (GrObject.ID = 5056330) then begin
                    if (GtFilterEmployee <> '') then begin
                      LFieldRef := GrRecRef.Field(10);
                      LFieldRef.SetFilter(GtFilterEmployee);
                    end;
                    if (GdFilterFromDate <> 0D) and (GdFilterToDate <> 0D) then begin
                      LFieldRef := GrRecRef.Field(20);
                      LFieldRef.SetRange(GdFilterFromDate,GdFilterToDate);
                    end;
                  end;

                  LxFileDat.Write('');
                  LxFileDat.Write(TgField102);

                  if GrRecRef.Find('-') then begin
                    LiRecMax := GrRecRef.Count;
                    repeat
                      LiRecCount := LiRecCount + 1;

                      GwWindow.Update(5,Format(LiRecCount) + '/' + Format(LiRecMax));
                      GwWindow.Update(6,(LiRecCount * (9999 / LiRecMax)) div 1);

                      Clear(LbtRec);
                      LiI := 1;
                      while LiI <= LiFieldIndex do begin
                        LtValue := ExportField(GrRecRef,LimFieldNo[LiI],LimFieldType[LiI],LbmFieldAnonym[LiI]);

                        if LiI < LiFieldIndex then begin
                          LtValue := LtValue + Format(GaTab);
                        end;

                        LiI := LiI + 1;
                        LbtRec.AddText(LtValue);
                      end;

                      LxFileDat.Write(Format(LbtRec));
                    until GrRecRef.Next = 0;
                  end;
                  GrRecRef.Close;

                  LxFileDat.CreateInStream(IStream);
                  DownloadFromStream(IStream,'',Gu3TAutoMgt.Magicpath,'',LtMagicPath);
                  LxFileDat.Close;

                  FSO.MoveFile(LtMagicPath,LtTargetFolder + '\' + GrCompany.Name + '\' + Format(GrObject.ID));
                until GrObject.Next = 0;
              end;

            end;
          until GrCompany.Next = 0;
        end;
        GwWindow.Close;

        GrObject.ChangeCompany(CompanyName);
        GrField.ChangeCompany(CompanyName);

        Clear(FSO);

        Message(TgText221,GtUsedCompanies);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..17
        if GbAnonym then begin
          if not Confirm(TgText213,false) then begin
            Message(TgText222);
        #48..50

        #18..58
          GrVarRec.DeleteAll;
        #62..129
              if FSO.FolderExists(LtTargetFolder + '\' + GrCompany.Name + '\BLOB') then begin
                FSO.DeleteFolder(LtTargetFolder + '\' + GrCompany.Name + '\BLOB');
              end;
              FSO.CreateFolder(LtTargetFolder + '\' + GrCompany.Name + '\BLOB');

        #130..186
                          LbmFieldAnonym[LiFieldIndex] := CheckFieldAnonym(GrObject.ID,GrField."No.",GrField.FieldName,GrField.Type);
        #188..288
                        if LimFieldType[LiI] = GrField.Type::BLOB then begin
                          LtValue := ExportBLOB(GrRecRef,LimFieldNo[LiI],LimFieldType[LiI],LbmFieldAnonym[LiI],LtTargetFolder + '\' + GrCompany.Name + '\BLOB');
                        end else begin
                          LtValue := ExportField(GrRecRef,LimFieldNo[LiI],LimFieldType[LiI],LbmFieldAnonym[LiI]);
                        end;
        #290..322
        */
        //end;


        //Unsupported feature: Code Modification on "ExportField(PROCEDURE 1000000015)".

        //procedure ExportField();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //ExportField

        if PiFieldNo = 0 then begin
          exit;
        end;

        RtText := '';

        if PbFieldAnonym then begin
          case PiFieldType of
            GrField.Type::Option:
              begin
                RtText := Format(0);
              end;
            GrField.Type::Decimal:
              begin
                RtText := Format(0);
              end;
            GrField.Type::Integer:
              begin
                RtText := Format(0);
              end;
            else
              begin
                RtText := '';
            end;
          end;

          exit(RtText);
        end;

        case PiFieldType of
          GrField.Type::BLOB:
            begin
              //do stuff with BLOBs
            end;
          GrField.Type::Option:
            begin
              RtText := Format(PrRecRef.Field(PiFieldNo),0,2);
            end;
          else
            begin
              RtText := Format(PrRecRef.Field(PiFieldNo));
              RtText := DelChr(RtText,'=',Format(GaTab));
              RtText := DelChr(RtText,'=',Format(GaCR));
              RtText := DelChr(RtText,'=',Format(GaLF));
            end;
        end;

        exit(RtText);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..27
        end else begin
          case PiFieldType of
            GrField.Type::Option:
              begin
                RtText := Format(PrRecRef.Field(PiFieldNo),0,2);
              end;
            else
              begin
                RtText := Format(PrRecRef.Field(PiFieldNo));
                RtText := DelChr(RtText,'=',Format(GaTab));
                RtText := DelChr(RtText,'=',Format(GaCR));
                RtText := DelChr(RtText,'=',Format(GaLF));
              end;
          end;
        #48..50
        */
        //end;

        //Unsupported feature: Parameter Insertion (Parameter: PiFieldType) (ParameterCollection) on "CheckFieldAnonym(PROCEDURE 1000000002)".



        //Unsupported feature: Code Modification on "CheckFieldAnonym(PROCEDURE 1000000002)".

        //procedure CheckFieldAnonym();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //CheckFieldAnonym

        if StrPos(PtFieldName,'Name') > 0 then begin
          exit(true);
        end;

        if PiTableNo = 5056260 then begin
          if PiFieldNo = 3 then begin
            exit(true);
        #10..80
            exit(true);
          end;
          if PiFieldNo = 214 then begin
            exit(true);
          end;
        end;

        exit(false);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        //CheckFieldAnonym

        if (PiFieldType = GrField.Type::BLOB) then begin
        #4..6
        if (PiFieldType <> GrField.Type::Option) then begin
          if StrPos(PtFieldName,'Name') > 0 then begin
        #84..87
        #7..88
        */
        //end;


        //Unsupported feature: Code Modification on "DynamicImport(PROCEDURE 1000000000)".

        //procedure DynamicImport();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //DynamicImport

        LtTargetFolder := '';
        #4..22
        GrVarRec.Reset;
        GrVarRec.SetRange(GrVarRec."Code 3",UpperCase(UserId));
        if GrVarRec.Find('-') then begin
          repeat
            GrVarRec.DeleteAll;
          until GrVarRec.Next = 0;
        end;

        LiRecCount := 100000;
        for LiI := 0 to Lst.Count - 1 do begin
          LtFilename := FSO.GetFileName(Lst.Item(LiI));
        #34..48
              GrVarRec."Boolean 1" := true;
              GrVarRec.Modify;
            end else begin
              Message(TgText202,LiTableNo);
            end;
          end;
        end;
        #56..89
                    //NAV2013 -->
                    LtFileCopy := Gu3TAutoMgt.UploadFileSilent(LtFilename);
                    if LtFileCopy <> '' then begin
                      ImportTable(LtFileCopy,GrObject.ID);
                    end;
                    //NAV2013 <--
                  end;
        #97..106
        GrVarRec.Reset;
        GrVarRec.SetRange(GrVarRec."Code 3",UpperCase(UserId));
        if GrVarRec.Find('-') then begin
          GrVarRec.DeleteAll;
        end;

        Clear(FSO);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..25
        #110..112
        #31..51
              if GbShowError then begin
                Message(TgText202,LiTableNo);
              end;
        #53..92
                      ImportTable(LtTargetFolder,LtFileCopy,GrObject.ID);
        #94..113
        */
        //end;

        //Unsupported feature: Parameter Insertion (Parameter: PtTargetFolder) (ParameterCollection) on "ImportTable(PROCEDURE 1000000008)".



        //Unsupported feature: Code Modification on "ImportTable(PROCEDURE 1000000008)".

        //procedure ImportTable();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //ImportTable

        if not LxFileDat.Open(PtFilename) then begin
        #4..100
                        GrRecRef.Init;
                        for LiI := 1 to LiFieldIndex do begin
                          if (LbmSkipField[LiI] = false) then begin
                            ImportField(GrRecRef,PiTableNo,LimFieldNo[LiI],LtmFieldName[LiI],LtmFieldType[LiI],LtmValues[LiI]);
                          end;
                        end;
                        GrRecRef.Insert;
                        Commit;
        #109..121
                          for LiI := 1 to LiFieldIndex do begin
                            if (LbmKeyField[LiI] = false) then begin
                              if (LbmSkipField[LiI] = false) then begin
                                ImportField(GrRecRef,PiTableNo,LimFieldNo[LiI],LtmFieldName[LiI],LtmFieldType[LiI],LtmValues[LiI]);
                              end;
                            end;
                          end;
        #129..132
                          GrRecRef.Init;
                          for LiI := 1 to LiFieldIndex do begin
                            if (LbmSkipField[LiI] = false) then begin
                              ImportField(GrRecRef,PiTableNo,LimFieldNo[LiI],LtmFieldName[LiI],LtmFieldType[LiI],LtmValues[LiI]);
                            end;
                          end;
                          GrRecRef.Insert;
                          Commit;
                        end;
        #142..178

        LxFileDat.Close;
        FILE.Erase(PtFilename);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..103
                            if LtmFieldType[LiI] = 'BLOB' then begin
                              ImportBLOB(GrRecRef,PiTableNo,LimFieldNo[LiI],LtmFieldName[LiI],LtmFieldType[LiI],LtmValues[LiI],PtTargetFolder);
                            end else begin
        #136..138
        #106..124
                                if LtmFieldType[LiI] = 'BLOB' then begin
                                  ImportBLOB(GrRecRef,PiTableNo,LimFieldNo[LiI],LtmFieldName[LiI],LtmFieldType[LiI],LtmValues[LiI],PtTargetFolder);
                                end else begin
                                  ImportField(GrRecRef,PiTableNo,LimFieldNo[LiI],LtmFieldName[LiI],LtmFieldType[LiI],LtmValues[LiI]);
                                end;
        #126..135
                              if LtmFieldType[LiI] = 'BLOB' then begin
                                ImportBLOB(GrRecRef,PiTableNo,LimFieldNo[LiI],LtmFieldName[LiI],LtmFieldType[LiI],LtmValues[LiI],PtTargetFolder);
                              end else begin
        #125..128
        #139..181
        */
        //end;

        //Unsupported feature: Variable Insertion (Variable: LFieldRef) (VariableCollection) on "ImportField(PROCEDURE 1000000057)".



        //Unsupported feature: Code Modification on "ImportField(PROCEDURE 1000000057)".

        //procedure ImportField();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //ImportField

        if PiFieldNo = 0 then begin
          exit;
        end;

        case PtFieldType of
          'BLOB':
            begin
              //do stuff with BLOBs
            end;
          'Option':
            begin
              LiOption := 0;
              if (PtValue <> '') and (PtValue <> ' ') then begin
                Evaluate(LiOption,PtValue);
              end;

              LrFieldRef := PrRecRef.Field(PiFieldNo);
              LrFieldRef.Value(LiOption);
            end;
          'Boolean':
            begin
              LbBoolean := false;
              if (PtValue <> '') and (PtValue <> ' ') then begin
                Evaluate(LbBoolean,PtValue);
              end;

              LrFieldRef := PrRecRef.Field(PiFieldNo);
              LrFieldRef.Value(LbBoolean);
            end;
          'Decimal':
            begin
              LnDecimal := 0;
              if (PtValue <> '') and (PtValue <> ' ') then begin
                Evaluate(LnDecimal,PtValue);
              end;

              LrFieldRef := PrRecRef.Field(PiFieldNo);
              LrFieldRef.Value(LnDecimal);
            end;
          'Date':
            begin
              LdDate := 0D;
              if (PtValue <> '') and (PtValue <> ' ') then begin
                Evaluate(LdDate,PtValue);
              end;

              LrFieldRef := PrRecRef.Field(PiFieldNo);
              LrFieldRef.Value(LdDate);
            end;
          'Time':
            begin
              LzTime := 0T;
              if (PtValue <> '') and (PtValue <> ' ') then begin
                Evaluate(LzTime,PtValue);
              end;

              LrFieldRef := PrRecRef.Field(PiFieldNo);
              LrFieldRef.Value(LzTime);
            end;
          'DateTime':
            begin
              LdtDateTime := CreateDateTime(0D, 0T);
              if (PtValue <> '') and (PtValue <> ' ') then begin
                Evaluate(LdtDateTime,PtValue);
              end;

              LrFieldRef := PrRecRef.Field(PiFieldNo);
              LrFieldRef.Value(LdtDateTime);
            end;
          'Integer':
            begin
              LiInteger := 0;
              if (PtValue <> '') and (PtValue <> ' ') then begin
                Evaluate(LiInteger,PtValue);
              end;

              LrFieldRef := PrRecRef.Field(PiFieldNo);
              LrFieldRef.Value(LiInteger);
            end;
          else
            begin
              LrFieldRef := PrRecRef.Field(PiFieldNo);
              LrFieldRef.Value(PtValue);
            end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..7
        #12..18
              LFieldRef := PrRecRef.Field(PiFieldNo);
              LFieldRef.Value(LiOption);
        #21..28
              LFieldRef := PrRecRef.Field(PiFieldNo);
              LFieldRef.Value(LbBoolean);
        #31..38
              LFieldRef := PrRecRef.Field(PiFieldNo);
              LFieldRef.Value(LnDecimal);
        #41..48
              LFieldRef := PrRecRef.Field(PiFieldNo);
              LFieldRef.Value(LdDate);
        #51..58
              LFieldRef := PrRecRef.Field(PiFieldNo);
              LFieldRef.Value(LzTime);
        #61..68
              LFieldRef := PrRecRef.Field(PiFieldNo);
              LFieldRef.Value(LdtDateTime);
        #71..78
              LFieldRef := PrRecRef.Field(PiFieldNo);
              LFieldRef.Value(LiInteger);
        #81..83
              LFieldRef := PrRecRef.Field(PiFieldNo);
              LFieldRef.Value(PtValue);
            end;
        end;
        */
        //end;


        //Unsupported feature: Code Modification on "CheckField(PROCEDURE 1000000042)".

        //procedure CheckField();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //CheckField

        if PiFieldNo = 0 then begin
        #4..13
          LtFieldName := GrField.FieldName;
          LtFieldType := Format(GrField.Type);
        end else begin
          Message(TgText203,PiTableNo,PiFieldNo);
          exit(true);
        end;

        if PtFieldName <> LtFieldName then begin
          Message(TgText204,PiFieldNo,PtFieldName);
          exit(true);
        end;

        if PtFieldType <> LtFieldType then begin
          Message(TgText205,PiFieldNo,PtFieldType);
          exit(true);
        end;

        exit(false);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..16
          if GbShowError then begin
            Message(TgText203,PiTableNo,PiFieldNo);
          end;
        #18..21
          if GbShowError then begin
            Message(TgText204,PiFieldNo,PtFieldName);
          end;
        #23..26
          if GbShowError then begin
            Message(TgText205,PiFieldNo,PtFieldType);
          end;
        #28..31
        */
        //end;

    procedure ExportBLOB(PrRecRef: RecordRef; PiFieldNo: Integer; PiFieldType: Integer; PbFieldAnonym: Boolean; PtTargetFolder: Text[250]) RtText: Text
    var
        LFieldRef: FieldRef;
        IStream: InStream;
        LtMagicPath: Text[250];
        LtGUID: Text[50];
    begin
        //ExportBLOB

        if PiFieldNo = 0 then begin
            exit;
        end;

        if PbFieldAnonym then begin
            exit;
        end;

        RtText := '';

        case PiFieldType of
            GrField.Type::BLOB:
                begin
                    Clear(GrBLOBRef);
                    LFieldRef := PrRecRef.Field(PiFieldNo);
                    LFieldRef.CalcField;

                    GrBLOBRef.Blob := LFieldRef.Value;
                    if GrBLOBRef.Blob.HasValue then begin
                        GrBLOBRef.Blob.CreateInStream(IStream);
                        DownloadFromStream(IStream, '', Gu3TAutoMgt.Magicpath, '', LtMagicPath);

                        LtGUID := GetGUID;
                        FSO.MoveFile(LtMagicPath, PtTargetFolder + '\' + LtGUID);
                        RtText := 'BLOB\' + LtGUID;
                    end;
                end;
        end;

        exit(RtText);
    end;

    procedure ImportBLOB(PrRecRef: RecordRef; PiTableNo: Integer; PiFieldNo: Integer; PtFieldName: Text[30]; PtFieldType: Text[30]; PtValue: Text[1024]; PtTargetFolder: Text[250])
    var
        LFieldRef: FieldRef;
        LtFromFile: Text[1024];
        LtNewTempName: Text[1024];
        NVInStream: InStream;
        NVOutStream: OutStream;
    begin
        //ImportBLOB

        if PiFieldNo = 0 then begin
            exit;
        end;

        case PtFieldType of
            'BLOB':
                begin
                    if (PtValue <> '') and (PtValue <> ' ') then begin
                        Clear(GrBLOBRef);
                        LtFromFile := PtTargetFolder + '\' + PtValue;
                        LtFromFile := FSO.GetFileName(LtFromFile);

                        //NAV2009 -->
                        //LtNewTempName := Gu3TAutoMgt.ClientTempFileName(LtFromFile,FSO.GetExtensionName(LtFromFile));
                        //NAV2009<--

                        //NAV2013 -->
                        LtNewTempName := Gu3TAutoMgt.ClientTempFileName(LtFromFile);
                        //NAV2013 <--

                        if LtNewTempName <> '' then begin
                            FSO.CopyFile(PtTargetFolder + '\' + PtValue, LtNewTempName);
                            if UploadIntoStream('', Gu3TAutoMgt.Magicpath, '', LtNewTempName, NVInStream) then begin
                                Clear(GrBLOBRef);
                                GrBLOBRef.Blob.CreateOutStream(NVOutStream);
                                CopyStream(NVOutStream, NVInStream);
                            end;
                        end;

                        if GrBLOBRef.Blob.HasValue then begin
                            LFieldRef := PrRecRef.Field(PiFieldNo);
                            LFieldRef.Value(GrBLOBRef.Blob);
                        end;

                        if FILE.Erase(LtNewTempName) then;
                    end;
                end;
        end;
    end;

    procedure GetGUID() RtGUID: Text[50]
    begin
        //GetGUID

        RtGUID := Format(CreateGuid);
        RtGUID := DelChr(RtGUID, '=', '-');
        RtGUID := DelChr(RtGUID, '=', '{');
        RtGUID := DelChr(RtGUID, '=', '}');

        exit(RtGUID);
    end;

    //Unsupported feature: Deletion (VariableCollection) on "DynamicExport(PROCEDURE 1000000001).FSO(Variable 1000000016)".


    //Unsupported feature: Property Deletion (Length) on "ExportField(PROCEDURE 1000000015).RtText(ReturnValue)".


    //Unsupported feature: Deletion (VariableCollection) on "DynamicImport(PROCEDURE 1000000000).FSO(Variable 1000000002)".


    //Unsupported feature: Deletion (VariableCollection) on "ImportField(PROCEDURE 1000000057).LrFieldRef(Variable 1000000004)".

}

