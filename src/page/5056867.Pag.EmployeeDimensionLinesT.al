page 5056867 "HISEmployee Dimension Lines/T"
{
    AutoSplitKey = true;
    Caption = 'Employee Dimension Lines';
    DelayedInsert = true;
    PageType = List;
    SourceTable = "Employee Dimension Line/T";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Dimension Code"; "Dimension Code")
                {
                    ApplicationArea = All;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        GrDimCode.Reset;
                        Clear(GfDimCodeList);
                        GfDimCodeList.SetTableView(GrDimCode);
                        GfDimCodeList.LookupMode(true);
                        if GfDimCodeList.RunModal = ACTION::LookupOK then begin
                            GfDimCodeList.GetRecord(GrDimCode);
                            Rec."Dimension Code" := GrDimCode."No.";
                            Rec."Dimension Value" := '';
                            Rec.CalcFields(Rec."Dimension Value Description");
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        if Rec."Dimension Code" <> xRec."Dimension Code" then begin
                            Rec."Dimension Value" := '';
                            Rec.CalcFields(Rec."Dimension Value Description");
                        end;
                    end;
                }
                field("Dimension Value"; "Dimension Value")
                {
                    ApplicationArea = All;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        GrDimValue.Reset;
                        if Rec."Dimension Code" <> '' then begin
                            GrDimValue.SetRange(GrDimValue.DimensionCode, Rec."Dimension Code");
                        end;
                        Clear(GfDimValueList);
                        GfDimValueList.SetTableView(GrDimValue);
                        GfDimValueList.LookupMode(true);
                        if GfDimValueList.RunModal = ACTION::LookupOK then begin
                            GfDimValueList.GetRecord(GrDimValue);
                            Rec."Dimension Code" := GrDimValue.DimensionCode;
                            Rec."Dimension Value" := GrDimValue.DimensionValue;
                            Rec.CalcFields(Rec."Dimension Value Description");
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        Rec.CalcFields(Rec."Dimension Value Description");
                    end;
                }
                field("Dimension Value Description"; "Dimension Value Description")
                {
                    ApplicationArea = All;

                    trigger OnDrillDown()
                    begin
                        //NOT ACTIVE BY TEMPRAS
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        //NOT ACTIVE BY TEMPRAS
                    end;
                }
                field("From Date"; "From Date")
                {
                    ApplicationArea = All;
                }
                field("To Date"; "To Date")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnDeleteRecord(): Boolean
    begin
        if GoPermissionType = GoPermissionType::read then begin
            Error(TgError999);
        end;
    end;

    trigger OnModifyRecord(): Boolean
    begin
        if GoPermissionType = GoPermissionType::read then begin
            Error(TgError999);
        end;
    end;

    trigger OnOpenPage()
    begin
        GuStdServices.TvUserPermissionCheckPage(CurrPage.ObjectId(false), GoPermissionType);
        if GoPermissionType = GoPermissionType::read then begin
            CurrPage.Editable(false);
            GbPermissionEnabled := false;
        end else begin
            GbPermissionEnabled := true;
        end;
    end;

    var
        GfDimCodeList: Page "DimensionCodeList/TM";
        GfDimValueList: Page "DimensionValueList/TM";
        GuStdServices: Codeunit "StandardServices/T";
        GrDimCode: Record "DimensionCode/TM";
        GrDimValue: Record "DimensionValue/TM";
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;
        TgError999: Label 'Modifying not allowed for this user';
}

