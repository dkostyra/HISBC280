pageextension 50504 HISpageextension50504 extends "JobChart/TM"
{

    //Unsupported feature: Property Modification (SourceTable) on ""JobChart/TM"(Page 5056733)".


    //Unsupported feature: Property Insertion (ApplicationArea) on ""JobChart/TM"(Page 5056733)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""JobChart/TM"(Page 5056733)".

    layout
    {
        modify(GcDimensionCode)
        {
            ApplicationArea = All;
        }
        modify(GtFilterDimensionValue)
        {
            ApplicationArea = All;
        }
        modify(GcFilterJob)
        {
            ApplicationArea = All;
        }
        modify(TableVarSatz)
        {
            Visible = false;
        }
        modify("Code 2")
        {
            Visible = false;
        }
        modify("Longtext 1")
        {
            Visible = false;
        }
        modify("Date 1")
        {
            Visible = false;
        }
        modify("Date 2")
        {
            Visible = false;
        }
        modify(JobMatrixJobStructureType)
        {
            Visible = false;
        }
        modify("Code 3")
        {
            Visible = false;
        }
        modify("Longtext 2")
        {
            Visible = false;
        }
        addafter(General)
        {
            repeater("Integer")
            {
                Editable = false;
                IndentationColumn = GiDescriptionIndent;
                IndentationControls = Longtext;
                field("Code"; GcmCode2[Rec.Number])
                {
                    ApplicationArea = All;
                    Caption = 'Job-No';
                }
                field(Longtext; GtmLongtext[Rec.Number])
                {
                    ApplicationArea = All;
                    Caption = 'Description';
                    Style = Standard;
                    StyleExpr = TRUE;
                }
                field(FromDate; GdmFromDate[Rec.Number])
                {
                    ApplicationArea = All;
                    Caption = 'From Date';
                }
                field(ToDate; GdmToDate[Rec.Number])
                {
                    ApplicationArea = All;
                    Caption = 'To Date';
                }
            }
        }
    }
    actions
    {
        modify("<Action23>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }


        //Unsupported feature: Code Modification on ""<Action23>"(Action 1113500001).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        VarRecCreate1;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        VarRecCreate;
        */
        //end;
        addafter("<Action23>")
        {
            action("<Action24>")
            {
                ApplicationArea = All;
                Caption = 'Create Visio-Chart';
                Enabled = GbPermissionEnabled;
                Image = ExchProdBOMItem;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    VisioChartCreate;
                end;
            }
        }
    }


    //Unsupported feature: Property Modification (Id) on "GfPropertyList(Variable 1113500038)".

    //var
    //>>>> ORIGINAL VALUE:
    //GfPropertyList : 1113500038;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GfPropertyList : 1000000050;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Id) on "GfDimCodeList(Variable 1113500004)".

    //var
    //>>>> ORIGINAL VALUE:
    //GfDimCodeList : 1113500004;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GfDimCodeList : 1000000049;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Id) on "GfDimValueList(Variable 1113500002)".

    //var
    //>>>> ORIGINAL VALUE:
    //GfDimValueList : 1113500002;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GfDimValueList : 1000000048;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Id) on "GuApplServices(Variable 1113500036)".

    //var
    //>>>> ORIGINAL VALUE:
    //GuApplServices : 1113500036;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GuApplServices : 1000000046;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Id) on "GrSetupTM(Variable 1113500035)".

    //var
    //>>>> ORIGINAL VALUE:
    //GrSetupTM : 1113500035;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GrSetupTM : 1000000043;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Id) on "GrUserLineTM(Variable 1113500034)".

    //var
    //>>>> ORIGINAL VALUE:
    //GrUserLineTM : 1113500034;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GrUserLineTM : 1000000042;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Id) on "GrDimCode(Variable 1113500003)".

    //var
    //>>>> ORIGINAL VALUE:
    //GrDimCode : 1113500003;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GrDimCode : 1000000041;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Id) on "GrDimValue(Variable 1113500000)".

    //var
    //>>>> ORIGINAL VALUE:
    //GrDimValue : 1113500000;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GrDimValue : 1000000040;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Id) on "GrProperty(Variable 1113500022)".

    //var
    //>>>> ORIGINAL VALUE:
    //GrProperty : 1113500022;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GrProperty : 1000000039;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Id) on "GvProperty(Variable 1113500037)".

    //var
    //>>>> ORIGINAL VALUE:
    //GvProperty : 1113500037;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GvProperty : 1000000038;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Id) on "GiRecCount(Variable 1113500001)".

    //var
    //>>>> ORIGINAL VALUE:
    //GiRecCount : 1113500001;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GiRecCount : 1000000032;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Id) on "GcDimensionCode(Variable 1113500098)".

    //var
    //>>>> ORIGINAL VALUE:
    //GcDimensionCode : 1113500098;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GcDimensionCode : 1000000031;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Id) on "GtFilterDimensionValue(Variable 1113500097)".

    //var
    //>>>> ORIGINAL VALUE:
    //GtFilterDimensionValue : 1113500097;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GtFilterDimensionValue : 1000000030;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Id) on "GcFilterJob(Variable 1113500015)".

    //var
    //>>>> ORIGINAL VALUE:
    //GcFilterJob : 1113500015;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GcFilterJob : 1000000029;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Id) on "GiDescriptionIndent(Variable 1113500087)".

    //var
    //>>>> ORIGINAL VALUE:
    //GiDescriptionIndent : 1113500087;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GiDescriptionIndent : 1000000028;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Id) on "TgField001(Variable 1113500017)".

    //var
    //>>>> ORIGINAL VALUE:
    //TgField001 : 1113500017;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //TgField001 : 1000000033;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "TgField001(Variable 1113500017)".

    //var
    //>>>> ORIGINAL VALUE:
    //TgField001 : DEU=Eigenschaft-Nr.: ##############1#\;ENU=Property No.: ##############1#\;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //TgField001 : DEU=Visio-Chart wird erstellt...;ENU=Creating Visio-Chart...;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Id) on "GoRelatedInformation1(Variable 1000000000)".

    //var
    //>>>> ORIGINAL VALUE:
    //GoRelatedInformation1 : 1000000000;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GoRelatedInformation1 : 1000000027;
    //Variable type has not been exported.

    var
        Gu3TAutoMgt: Codeunit "File Management";

    var
        GuStdServices: Codeunit "StandardServices/T";
        GwWindow: Dialog;
        GrBLOBRef: Record TempBlob;

    var
        GrEmplControl: Record "EmployeeControl/TM";
        GvEmplControl: Record "EmployeeControl/TM" temporary;
        GvEmployee: Record "Employee/T" temporary;
        GrEmployee: Record "Employee/T";
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;

    var
        VisioApp: Automation;
        VisioDoc: Automation;
        VisioPage: Automation;
        VisioMasterObj: Automation;
        VisioCell: Automation;
        VisioShape: Automation;
        VisioMasterShape: Automation;
        VisioMasterLine: Automation;
        ShapeChars: Automation;
        NewLine: Text[2];
        GimFormatPos: array[1000, 2] of Integer;
        GimFormat: array[1000] of Integer;
        GimIndentation: array[1000] of Integer;
        GcmCode1: array[1000] of Code[20];
        GcmCode2: array[1000] of Code[20];
        GtmLongtext: array[1000] of Text[250];
        GdmFromDate: array[1000] of Date;
        GdmToDate: array[1000] of Date;
        GiLevel: Integer;
        GiIndentation: Integer;
        GtmEmployee: array[1000, 1000] of Text[80];
        GtmApprentice: array[1000, 1000] of Text[80];
        GtmSubContractor: array[1000, 1000] of Text[80];
        GtmLeasedLabourer: array[1000, 1000] of Text[80];
        GtmServiceProvider: array[1000, 1000] of Text[80];
        GtmTrainee: array[1000, 1000] of Text[80];
        GtmStudent: array[1000, 1000] of Text[80];

    var
        TgError001: Label 'Visio-Template not found!';
        TgText020: Label 'Employees';
        TgText021: Label 'Apprentices';
        TgText022: Label 'Leased Labourer';
        TgText023: Label 'Sub Contractor';
        TgText024: Label 'Service Provider';
        TgText025: Label 'Trainees';
        TgText026: Label 'Students';


        //Unsupported feature: Code Modification on "OnAfterGetRecord".

        //trigger OnAfterGetRecord()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GiDescriptionIndent := GvVarRec.Indentation;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        GiDescriptionIndent := GimIndentation[Rec.Number];
        */
        //end;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GuApplServices.TMUserAccessCheck('P5056733');

        GrSetupTM.Get('1');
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

        GrSetupTM.Get('1');

        Rec.SetRange(Rec.Number,1);
        if Rec.Find('-') then;
        */
        //end;

    trigger TextChanged(Shape: Automation)
    begin
    end;

    trigger CellChanged(Cell: Automation)
    begin
    end;

    trigger ShapeAdded(Shape: Automation)
    begin
    end;

    trigger BeforeSelectionDelete(Selection: Automation)
    begin
    end;

    trigger ShapeChanged(Shape: Automation)
    begin
    end;

    trigger SelectionAdded(Selection: Automation)
    begin
    end;

    trigger BeforeShapeDelete(Shape: Automation)
    begin
    end;

    trigger TextChanged(Shape: Automation)
    begin
    end;

    trigger FormulaChanged(Cell: Automation)
    begin
    end;

    trigger ShapeParentChanged(Shape: Automation)
    begin
    end;

    trigger BeforeShapeTextEdit(Shape: Automation)
    begin
    end;

    trigger ShapeExitedTextEdit(Shape: Automation)
    begin
    end;

    trigger QueryCancelSelectionDelete(Selection: Automation; var lpboolRet: Boolean)
    begin
    end;

    trigger SelectionDeleteCanceled(Selection: Automation)
    begin
    end;

    trigger QueryCancelUngroup(Selection: Automation; var lpboolRet: Boolean)
    begin
    end;

    trigger UngroupCanceled(Selection: Automation)
    begin
    end;

    trigger QueryCancelConvertToGroup(Selection: Automation; var lpboolRet: Boolean)
    begin
    end;

    trigger ConvertToGroupCanceled(Selection: Automation)
    begin
    end;

    trigger QueryCancelGroup(Selection: Automation; var lpboolRet: Boolean)
    begin
    end;

    trigger GroupCanceled(Selection: Automation)
    begin
    end;

    trigger ShapeDataGraphicChanged(Shape: Automation)
    begin
    end;

    trigger ShapeLinkAdded(Shape: Automation; DataRecordsetID: Integer; DataRowID: Integer)
    begin
    end;

    trigger ShapeLinkDeleted(Shape: Automation; DataRecordsetID: Integer; DataRowID: Integer)
    begin
    end;

    trigger CellChanged(Cell: Automation)
    begin
    end;

    trigger ShapeAdded(Shape: Automation)
    begin
    end;

    trigger BeforeSelectionDelete(Selection: Automation)
    begin
    end;

    trigger ShapeChanged(Shape: Automation)
    begin
    end;

    trigger SelectionAdded(Selection: Automation)
    begin
    end;

    trigger BeforeShapeDelete(Shape: Automation)
    begin
    end;

    trigger TextChanged(Shape: Automation)
    begin
    end;

    trigger FormulaChanged(Cell: Automation)
    begin
    end;

    trigger ShapeParentChanged(Shape: Automation)
    begin
    end;

    trigger BeforeShapeTextEdit(Shape: Automation)
    begin
    end;

    trigger ShapeExitedTextEdit(Shape: Automation)
    begin
    end;

    trigger QueryCancelSelectionDelete(Selection: Automation; var lpboolRet: Boolean)
    begin
    end;

    trigger SelectionDeleteCanceled(Selection: Automation)
    begin
    end;

    trigger QueryCancelUngroup(Selection: Automation; var lpboolRet: Boolean)
    begin
    end;

    trigger UngroupCanceled(Selection: Automation)
    begin
    end;

    trigger QueryCancelConvertToGroup(Selection: Automation; var lpboolRet: Boolean)
    begin
    end;

    trigger ConvertToGroupCanceled(Selection: Automation)
    begin
    end;

    trigger QueryCancelGroup(Selection: Automation; var lpboolRet: Boolean)
    begin
    end;

    trigger GroupCanceled(Selection: Automation)
    begin
    end;

    trigger ShapeDataGraphicChanged(Shape: Automation)
    begin
    end;

    trigger ShapeLinkAdded(Shape: Automation; DataRecordsetID: Integer; DataRowID: Integer)
    begin
    end;

    trigger ShapeLinkDeleted(Shape: Automation; DataRecordsetID: Integer; DataRowID: Integer)
    begin
    end;

    trigger CellChanged(Cell: Automation)
    begin
    end;

    trigger ShapeAdded(Shape: Automation)
    begin
    end;

    trigger BeforeSelectionDelete(Selection: Automation)
    begin
    end;

    trigger ShapeChanged(Shape: Automation)
    begin
    end;

    trigger SelectionAdded(Selection: Automation)
    begin
    end;

    trigger BeforeShapeDelete(Shape: Automation)
    begin
    end;

    trigger TextChanged(Shape: Automation)
    begin
    end;

    trigger FormulaChanged(Cell: Automation)
    begin
    end;

    trigger ShapeParentChanged(Shape: Automation)
    begin
    end;

    trigger BeforeShapeTextEdit(Shape: Automation)
    begin
    end;

    trigger ShapeExitedTextEdit(Shape: Automation)
    begin
    end;

    trigger QueryCancelSelectionDelete(Selection: Automation; var lpboolRet: Boolean)
    begin
    end;

    trigger SelectionDeleteCanceled(Selection: Automation)
    begin
    end;

    trigger QueryCancelUngroup(Selection: Automation; var lpboolRet: Boolean)
    begin
    end;

    trigger UngroupCanceled(Selection: Automation)
    begin
    end;

    trigger QueryCancelConvertToGroup(Selection: Automation; var lpboolRet: Boolean)
    begin
    end;

    trigger ConvertToGroupCanceled(Selection: Automation)
    begin
    end;

    trigger QueryCancelGroup(Selection: Automation; var lpboolRet: Boolean)
    begin
    end;

    trigger GroupCanceled(Selection: Automation)
    begin
    end;

    trigger ShapeDataGraphicChanged(Shape: Automation)
    begin
    end;

    trigger ShapeLinkAdded(Shape: Automation; DataRecordsetID: Integer; DataRowID: Integer)
    begin
    end;

    trigger ShapeLinkDeleted(Shape: Automation; DataRecordsetID: Integer; DataRowID: Integer)
    begin
    end;

    trigger CellChanged(Cell: Automation)
    begin
    end;

    trigger FormulaChanged(Cell: Automation)
    begin
    end;

    trigger MasterChanged(Master: Automation)
    begin
    end;

    trigger BeforeMasterDelete(Master: Automation)
    begin
    end;

    trigger ShapeAdded(Shape: Automation)
    begin
    end;

    trigger BeforeSelectionDelete(Selection: Automation)
    begin
    end;

    trigger ShapeChanged(Shape: Automation)
    begin
    end;

    trigger SelectionAdded(Selection: Automation)
    begin
    end;

    trigger BeforeShapeDelete(Shape: Automation)
    begin
    end;

    trigger TextChanged(Shape: Automation)
    begin
    end;

    trigger CellChanged(Cell: Automation)
    begin
    end;

    trigger FormulaChanged(Cell: Automation)
    begin
    end;

    trigger ConnectionsAdded(Connects: Automation)
    begin
    end;

    trigger ConnectionsDeleted(Connects: Automation)
    begin
    end;

    trigger QueryCancelMasterDelete(Master: Automation; var lpboolRet: Boolean)
    begin
    end;

    trigger MasterDeleteCanceled(Master: Automation)
    begin
    end;

    trigger ShapeParentChanged(Shape: Automation)
    begin
    end;

    trigger BeforeShapeTextEdit(Shape: Automation)
    begin
    end;

    trigger ShapeExitedTextEdit(Shape: Automation)
    begin
    end;

    trigger QueryCancelSelectionDelete(Selection: Automation; var lpboolRet: Boolean)
    begin
    end;

    trigger SelectionDeleteCanceled(Selection: Automation)
    begin
    end;

    trigger QueryCancelUngroup(Selection: Automation; var lpboolRet: Boolean)
    begin
    end;

    trigger UngroupCanceled(Selection: Automation)
    begin
    end;

    trigger QueryCancelConvertToGroup(Selection: Automation; var lpboolRet: Boolean)
    begin
    end;

    trigger ConvertToGroupCanceled(Selection: Automation)
    begin
    end;

    trigger QueryCancelGroup(Selection: Automation; var lpboolRet: Boolean)
    begin
    end;

    trigger GroupCanceled(Selection: Automation)
    begin
    end;

    trigger ShapeDataGraphicChanged(Shape: Automation)
    begin
    end;

    trigger PageChanged("Page": Automation)
    begin
    end;

    trigger BeforePageDelete("Page": Automation)
    begin
    end;

    trigger ShapeAdded(Shape: Automation)
    begin
    end;

    trigger BeforeSelectionDelete(Selection: Automation)
    begin
    end;

    trigger ShapeChanged(Shape: Automation)
    begin
    end;

    trigger SelectionAdded(Selection: Automation)
    begin
    end;

    trigger BeforeShapeDelete(Shape: Automation)
    begin
    end;

    trigger TextChanged(Shape: Automation)
    begin
    end;

    trigger CellChanged(Cell: Automation)
    begin
    end;

    trigger FormulaChanged(Cell: Automation)
    begin
    end;

    trigger ConnectionsAdded(Connects: Automation)
    begin
    end;

    trigger ConnectionsDeleted(Connects: Automation)
    begin
    end;

    trigger QueryCancelPageDelete("Page": Automation; var lpboolRet: Boolean)
    begin
    end;

    trigger PageDeleteCanceled("Page": Automation)
    begin
    end;

    trigger ShapeParentChanged(Shape: Automation)
    begin
    end;

    trigger BeforeShapeTextEdit(Shape: Automation)
    begin
    end;

    trigger ShapeExitedTextEdit(Shape: Automation)
    begin
    end;

    trigger QueryCancelSelectionDelete(Selection: Automation; var lpboolRet: Boolean)
    begin
    end;

    trigger SelectionDeleteCanceled(Selection: Automation)
    begin
    end;

    trigger QueryCancelUngroup(Selection: Automation; var lpboolRet: Boolean)
    begin
    end;

    trigger UngroupCanceled(Selection: Automation)
    begin
    end;

    trigger QueryCancelConvertToGroup(Selection: Automation; var lpboolRet: Boolean)
    begin
    end;

    trigger ConvertToGroupCanceled(Selection: Automation)
    begin
    end;

    trigger QueryCancelGroup(Selection: Automation; var lpboolRet: Boolean)
    begin
    end;

    trigger GroupCanceled(Selection: Automation)
    begin
    end;

    trigger ShapeDataGraphicChanged(Shape: Automation)
    begin
    end;

    trigger ShapeLinkAdded(Shape: Automation; DataRecordsetID: Integer; DataRowID: Integer)
    begin
    end;

    trigger ShapeLinkDeleted(Shape: Automation; DataRecordsetID: Integer; DataRowID: Integer)
    begin
    end;

    trigger ContainerRelationshipAdded(ShapePair: Automation)
    begin
    end;

    trigger ContainerRelationshipDeleted(ShapePair: Automation)
    begin
    end;

    trigger CalloutRelationshipAdded(ShapePair: Automation)
    begin
    end;

    trigger CalloutRelationshipDeleted(ShapePair: Automation)
    begin
    end;

    trigger QueryCancelReplaceShapes(replaceShapes: Automation; var lpboolRet: Boolean)
    begin
    end;

    trigger ReplaceShapesCanceled(replaceShapes: Automation)
    begin
    end;

    trigger BeforeReplaceShapes(replaceShapes: Automation)
    begin
    end;

    trigger AfterReplaceShapes(sel: Automation)
    begin
    end;

    trigger DocumentOpened(doc: Automation)
    begin
    end;

    trigger DocumentCreated(doc: Automation)
    begin
    end;

    trigger DocumentSaved(doc: Automation)
    begin
    end;

    trigger DocumentSavedAs(doc: Automation)
    begin
    end;

    trigger DocumentChanged(doc: Automation)
    begin
    end;

    trigger BeforeDocumentClose(doc: Automation)
    begin
    end;

    trigger StyleAdded(Style: Automation)
    begin
    end;

    trigger StyleChanged(Style: Automation)
    begin
    end;

    trigger BeforeStyleDelete(Style: Automation)
    begin
    end;

    trigger MasterAdded(Master: Automation)
    begin
    end;

    trigger MasterChanged(Master: Automation)
    begin
    end;

    trigger BeforeMasterDelete(Master: Automation)
    begin
    end;

    trigger PageAdded("Page": Automation)
    begin
    end;

    trigger PageChanged("Page": Automation)
    begin
    end;

    trigger BeforePageDelete("Page": Automation)
    begin
    end;

    trigger ShapeAdded(Shape: Automation)
    begin
    end;

    trigger BeforeSelectionDelete(Selection: Automation)
    begin
    end;

    trigger RunModeEntered(doc: Automation)
    begin
    end;

    trigger DesignModeEntered(doc: Automation)
    begin
    end;

    trigger BeforeDocumentSave(doc: Automation)
    begin
    end;

    trigger BeforeDocumentSaveAs(doc: Automation)
    begin
    end;

    trigger QueryCancelDocumentClose(doc: Automation; var lpboolRet: Boolean)
    begin
    end;

    trigger DocumentCloseCanceled(doc: Automation)
    begin
    end;

    trigger QueryCancelStyleDelete(Style: Automation; var lpboolRet: Boolean)
    begin
    end;

    trigger StyleDeleteCanceled(Style: Automation)
    begin
    end;

    trigger QueryCancelMasterDelete(Master: Automation; var lpboolRet: Boolean)
    begin
    end;

    trigger MasterDeleteCanceled(Master: Automation)
    begin
    end;

    trigger QueryCancelPageDelete("Page": Automation; var lpboolRet: Boolean)
    begin
    end;

    trigger PageDeleteCanceled("Page": Automation)
    begin
    end;

    trigger ShapeParentChanged(Shape: Automation)
    begin
    end;

    trigger BeforeShapeTextEdit(Shape: Automation)
    begin
    end;

    trigger ShapeExitedTextEdit(Shape: Automation)
    begin
    end;

    trigger QueryCancelSelectionDelete(Selection: Automation; var lpboolRet: Boolean)
    begin
    end;

    trigger SelectionDeleteCanceled(Selection: Automation)
    begin
    end;

    trigger QueryCancelUngroup(Selection: Automation; var lpboolRet: Boolean)
    begin
    end;

    trigger UngroupCanceled(Selection: Automation)
    begin
    end;

    trigger QueryCancelConvertToGroup(Selection: Automation; var lpboolRet: Boolean)
    begin
    end;

    trigger ConvertToGroupCanceled(Selection: Automation)
    begin
    end;

    trigger QueryCancelGroup(Selection: Automation; var lpboolRet: Boolean)
    begin
    end;

    trigger GroupCanceled(Selection: Automation)
    begin
    end;

    trigger ShapeDataGraphicChanged(Shape: Automation)
    begin
    end;

    trigger BeforeDataRecordsetDelete(DataRecordset: Automation)
    begin
    end;

    trigger DataRecordsetAdded(DataRecordset: Automation)
    begin
    end;

    trigger AfterRemoveHiddenInformation(doc: Automation)
    begin
    end;

    trigger RuleSetValidated(RuleSet: Automation)
    begin
    end;

    trigger AfterDocumentMerge(coauthMergeObjects: Automation)
    begin
    end;

    trigger AppActivated(app: Automation)
    begin
    end;

    trigger AppDeactivated(app: Automation)
    begin
    end;

    trigger AppObjActivated(app: Automation)
    begin
    end;

    trigger AppObjDeactivated(app: Automation)
    begin
    end;

    trigger BeforeQuit(app: Automation)
    begin
    end;

    trigger BeforeModal(app: Automation)
    begin
    end;

    trigger AfterModal(app: Automation)
    begin
    end;

    trigger WindowOpened(Window: Automation)
    begin
    end;

    trigger SelectionChanged(Window: Automation)
    begin
    end;

    trigger BeforeWindowClosed(Window: Automation)
    begin
    end;

    trigger WindowActivated(Window: Automation)
    begin
    end;

    trigger BeforeWindowSelDelete(Window: Automation)
    begin
    end;

    trigger BeforeWindowPageTurn(Window: Automation)
    begin
    end;

    trigger WindowTurnedToPage(Window: Automation)
    begin
    end;

    trigger DocumentOpened(doc: Automation)
    begin
    end;

    trigger DocumentCreated(doc: Automation)
    begin
    end;

    trigger DocumentSaved(doc: Automation)
    begin
    end;

    trigger DocumentSavedAs(doc: Automation)
    begin
    end;

    trigger DocumentChanged(doc: Automation)
    begin
    end;

    trigger BeforeDocumentClose(doc: Automation)
    begin
    end;

    trigger StyleAdded(Style: Automation)
    begin
    end;

    trigger StyleChanged(Style: Automation)
    begin
    end;

    trigger BeforeStyleDelete(Style: Automation)
    begin
    end;

    trigger MasterAdded(Master: Automation)
    begin
    end;

    trigger MasterChanged(Master: Automation)
    begin
    end;

    trigger BeforeMasterDelete(Master: Automation)
    begin
    end;

    trigger PageAdded("Page": Automation)
    begin
    end;

    trigger PageChanged("Page": Automation)
    begin
    end;

    trigger BeforePageDelete("Page": Automation)
    begin
    end;

    trigger ShapeAdded(Shape: Automation)
    begin
    end;

    trigger BeforeSelectionDelete(Selection: Automation)
    begin
    end;

    trigger ShapeChanged(Shape: Automation)
    begin
    end;

    trigger SelectionAdded(Selection: Automation)
    begin
    end;

    trigger BeforeShapeDelete(Shape: Automation)
    begin
    end;

    trigger TextChanged(Shape: Automation)
    begin
    end;

    trigger CellChanged(Cell: Automation)
    begin
    end;

    trigger MarkerEvent(app: Automation; SequenceNum: Integer; ContextString: Text)
    begin
    end;

    trigger NoEventsPending(app: Automation)
    begin
    end;

    trigger VisioIsIdle(app: Automation)
    begin
    end;

    trigger MustFlushScopeBeginning(app: Automation)
    begin
    end;

    trigger MustFlushScopeEnded(app: Automation)
    begin
    end;

    trigger RunModeEntered(doc: Automation)
    begin
    end;

    trigger DesignModeEntered(doc: Automation)
    begin
    end;

    trigger BeforeDocumentSave(doc: Automation)
    begin
    end;

    trigger BeforeDocumentSaveAs(doc: Automation)
    begin
    end;

    trigger FormulaChanged(Cell: Automation)
    begin
    end;

    trigger ConnectionsAdded(Connects: Automation)
    begin
    end;

    trigger ConnectionsDeleted(Connects: Automation)
    begin
    end;

    trigger EnterScope(app: Automation; nScopeID: Integer; bstrDescription: Text)
    begin
    end;

    trigger ExitScope(app: Automation; nScopeID: Integer; bstrDescription: Text; bErrOrCancelled: Boolean)
    begin
    end;

    trigger QueryCancelQuit(app: Automation; var lpboolRet: Boolean)
    begin
    end;

    trigger QuitCanceled(app: Automation)
    begin
    end;

    trigger WindowChanged(Window: Automation)
    begin
    end;

    trigger ViewChanged(Window: Automation)
    begin
    end;

    trigger QueryCancelWindowClose(Window: Automation; var lpboolRet: Boolean)
    begin
    end;

    trigger WindowCloseCanceled(Window: Automation)
    begin
    end;

    trigger QueryCancelDocumentClose(doc: Automation; var lpboolRet: Boolean)
    begin
    end;

    trigger DocumentCloseCanceled(doc: Automation)
    begin
    end;

    trigger QueryCancelStyleDelete(Style: Automation; var lpboolRet: Boolean)
    begin
    end;

    trigger StyleDeleteCanceled(Style: Automation)
    begin
    end;

    trigger QueryCancelMasterDelete(Master: Automation; var lpboolRet: Boolean)
    begin
    end;

    trigger MasterDeleteCanceled(Master: Automation)
    begin
    end;

    trigger QueryCancelPageDelete("Page": Automation; var lpboolRet: Boolean)
    begin
    end;

    trigger PageDeleteCanceled("Page": Automation)
    begin
    end;

    trigger ShapeParentChanged(Shape: Automation)
    begin
    end;

    trigger BeforeShapeTextEdit(Shape: Automation)
    begin
    end;

    trigger ShapeExitedTextEdit(Shape: Automation)
    begin
    end;

    trigger QueryCancelSelectionDelete(Selection: Automation; var lpboolRet: Boolean)
    begin
    end;

    trigger SelectionDeleteCanceled(Selection: Automation)
    begin
    end;

    trigger QueryCancelUngroup(Selection: Automation; var lpboolRet: Boolean)
    begin
    end;

    trigger UngroupCanceled(Selection: Automation)
    begin
    end;

    trigger QueryCancelConvertToGroup(Selection: Automation; var lpboolRet: Boolean)
    begin
    end;

    trigger ConvertToGroupCanceled(Selection: Automation)
    begin
    end;

    trigger QueryCancelSuspend(app: Automation; var lpboolRet: Boolean)
    begin
    end;

    trigger SuspendCanceled(app: Automation)
    begin
    end;

    trigger BeforeSuspend(app: Automation)
    begin
    end;

    trigger AfterResume(app: Automation)
    begin
    end;

    trigger OnKeystrokeMessageForAddon(MSG: Automation; var lpboolRet: Boolean)
    begin
    end;

    trigger MouseDown(Button: Integer; KeyButtonState: Integer; x: Decimal; y: Decimal; var CancelDefault: Boolean)
    begin
    end;

    trigger MouseMove(Button: Integer; KeyButtonState: Integer; x: Decimal; y: Decimal; var CancelDefault: Boolean)
    begin
    end;

    trigger MouseUp(Button: Integer; KeyButtonState: Integer; x: Decimal; y: Decimal; var CancelDefault: Boolean)
    begin
    end;

    trigger KeyDown(KeyCode: Integer; KeyButtonState: Integer; var CancelDefault: Boolean)
    begin
    end;

    trigger KeyPress(KeyAscii: Integer; var CancelDefault: Boolean)
    begin
    end;

    trigger KeyUp(KeyCode: Integer; KeyButtonState: Integer; var CancelDefault: Boolean)
    begin
    end;

    trigger QueryCancelSuspendEvents(app: Automation; var lpboolRet: Boolean)
    begin
    end;

    trigger SuspendEventsCanceled(app: Automation)
    begin
    end;

    trigger BeforeSuspendEvents(app: Automation)
    begin
    end;

    trigger AfterResumeEvents(app: Automation)
    begin
    end;

    trigger QueryCancelGroup(Selection: Automation; var lpboolRet: Boolean)
    begin
    end;

    trigger GroupCanceled(Selection: Automation)
    begin
    end;

    trigger ShapeDataGraphicChanged(Shape: Automation)
    begin
    end;

    trigger BeforeDataRecordsetDelete(DataRecordset: Automation)
    begin
    end;

    trigger DataRecordsetChanged(DataRecordsetChanged: Automation)
    begin
    end;

    trigger DataRecordsetAdded(DataRecordset: Automation)
    begin
    end;

    trigger ShapeLinkAdded(Shape: Automation; DataRecordsetID: Integer; DataRowID: Integer)
    begin
    end;

    trigger ShapeLinkDeleted(Shape: Automation; DataRecordsetID: Integer; DataRowID: Integer)
    begin
    end;

    trigger AfterRemoveHiddenInformation(doc: Automation)
    begin
    end;

    trigger ContainerRelationshipAdded(ShapePair: Automation)
    begin
    end;

    trigger ContainerRelationshipDeleted(ShapePair: Automation)
    begin
    end;

    trigger CalloutRelationshipAdded(ShapePair: Automation)
    begin
    end;

    trigger CalloutRelationshipDeleted(ShapePair: Automation)
    begin
    end;

    trigger RuleSetValidated(RuleSet: Automation)
    begin
    end;

    trigger QueryCancelReplaceShapes(replaceShapes: Automation; var lpboolRet: Boolean)
    begin
    end;

    trigger ReplaceShapesCanceled(replaceShapes: Automation)
    begin
    end;

    trigger BeforeReplaceShapes(replaceShapes: Automation)
    begin
    end;

    trigger AfterReplaceShapes(sel: Automation)
    begin
    end;

    //Unsupported feature: Variable Insertion (Variable: LiCountEmpl) (VariableCollection) on "VarRecCreate(PROCEDURE 1113500001)".


    //Unsupported feature: Variable Insertion (Variable: LiCountApprentice) (VariableCollection) on "VarRecCreate(PROCEDURE 1113500001)".


    //Unsupported feature: Variable Insertion (Variable: LiCountSubContractor) (VariableCollection) on "VarRecCreate(PROCEDURE 1113500001)".


    //Unsupported feature: Variable Insertion (Variable: LiCountLeasedLabourer) (VariableCollection) on "VarRecCreate(PROCEDURE 1113500001)".


    //Unsupported feature: Variable Insertion (Variable: LiCountServiceProvider) (VariableCollection) on "VarRecCreate(PROCEDURE 1113500001)".


    //Unsupported feature: Variable Insertion (Variable: LiCountTrainee) (VariableCollection) on "VarRecCreate(PROCEDURE 1113500001)".


    //Unsupported feature: Variable Insertion (Variable: LiCountStudent) (VariableCollection) on "VarRecCreate(PROCEDURE 1113500001)".


    //Unsupported feature: Property Modification (Name) on "VarRecCreate1(PROCEDURE 1113500001)".



    //Unsupported feature: Code Modification on "VarRecCreate1(PROCEDURE 1113500001)".

    //procedure VarRecCreate1();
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

    GvProperty.Reset;
    if GvProperty.Find('-') then begin
      repeat
        GvProperty.DeleteAll;
      until GvProperty.Next = 0;
    end;

    GiRecCount := 100000;
    GrProperty.Reset;
    GrProperty.SetRange(GrProperty.PropertyType,GrProperty.PropertyType::Job);
    GrProperty.SetRange(GrProperty.JobType,GrProperty.JobType::"Job Description");
    if GcFilterJob <> '' then begin
      GrProperty.SetRange(GrProperty."No.",GcFilterJob);
    end;
    if GrProperty.Find('-') then begin
      repeat
        GwWindowVarRec.Update(1,GrProperty."No.");
        GwWindowVarRec.Update(2,GrProperty.PropertyDescription2);
        LbLoop := false;
        if (GcDimensionCode <> '') and (GtFilterDimensionValue <> '') then begin
          LbLoop := true;
          if (GrProperty.PropertyDimensionCode <> '') and (GrProperty.PropertyDimensionValue <> '') then begin
            LbFlag := false;
            if (GrProperty.PropertyDimensionFromDate = 0D) and (GrProperty.PropertyDimensionToDate = 0D) then begin
              LbFlag := true;
            end;
            if (GrProperty.PropertyDimensionFromDate <> 0D) and (GrProperty.PropertyDimensionToDate = 0D) then begin
              if GrProperty.PropertyDimensionFromDate <= Today then begin
                LbFlag := true;
              end;
            end;
            if (GrProperty.PropertyDimensionFromDate <> 0D) and (GrProperty.PropertyDimensionToDate <> 0D) then begin
              if (GrProperty.PropertyDimensionFromDate <= Today) and (GrProperty.PropertyDimensionToDate >= Today) then begin
                LbFlag := true;
              end;
            end;
            if LbFlag then begin
              LbFlag := false;
              GrDimValue.Reset;
              GrDimValue.SetRange(GrDimValue.DimensionCode,GcDimensionCode);
              GrDimValue.SetFilter(GrDimValue.DimensionValue,GtFilterDimensionValue);
              if GrDimValue.Find('-') then begin
                repeat
                  if (GrDimValue.DimensionCode = GrProperty.PropertyDimensionCode) and
                     (GrDimValue.DimensionValue = GrProperty.PropertyDimensionValue) then begin
                    LbFlag := true;
                  end;
                until GrDimValue.Next = 0;
              end;
              if LbFlag then begin
                LbLoop := false;
              end;
            end;
          end;
        end;
        GrProp.Reset;
        GrProp.SetRange(GrProp."No.",GrProperty."No.");
        GrProp.SetRange(GrProp.JobType,GrProp.JobType::"Job Matrix");
        if not GrProp.Find('-') then begin
          LbLoop := true;
        end;
        if not LbLoop then begin
          GrProp.Reset;
          GrProp.SetRange(GrProp."No.",GrProperty."No.");
          GrProp.SetRange(GrProp.JobType,GrProp.JobType::"Job Matrix");
          GrProp.SetRange(GrProp.JobMatrixJobStructureType,GrProp.JobMatrixJobStructureType::"inferior to");
          GrProp.SetFilter(GrProp.JobMatrixJobNoRelated,'<>%1','');
          if not GrProp.Find('-') then begin
            GiRecCount := GiRecCount + 1;
            GvVarRec.Init;
            GvVarRec."Code 1" := Format(GiRecCount);
            GvVarRec.Insert;
            GvVarRec."Code 2" := GrProperty."No.";
            FillDescription(GrProperty.PropertyDescription);
            GvVarRec."Date 1" := GrProp.PropertyDimensionFromDate;
            GvVarRec."Date 2" := GrProp.PropertyDimensionToDate;
            GvVarRec.Indentation := 1;
            GvVarRec.Modify;
            if not GvProperty.Get(GrProperty."No.",1) then begin
              GvProperty.Init;
              GvProperty."No." := GrProperty."No.";
              GvProperty."Line No." := 1;
              GvProperty.Insert;
            end;
            if (GrSetupTM.JobChartNumStructureLevels = 0) or
               (GrSetupTM.JobChartNumStructureLevels > 1) then begin
              GrProp.Reset;
              GrProp.SetRange(GrProp.JobType,GrProp.JobType::"Job Matrix");
              GrProp.SetRange(GrProp.JobMatrixJobStructureType,GrProp.JobMatrixJobStructureType::"inferior to");
              GrProp.SetRange(GrProp.JobMatrixJobNoRelated,GrProperty."No.");
              if GrProp.Find('-') then begin
                repeat
                  GrProperty1.Reset;
                  GrProperty1.SetRange(GrProperty1."No.",GrProp."No.");
                  GrProperty1.SetRange(GrProperty1.JobType,GrProperty1.JobType::"Job Matrix");
                  if GrProperty1.Find('-') then begin
                    GiRecCount := GiRecCount + 1;
                    GvVarRec.Init;
                    GvVarRec."Code 1" := Format(GiRecCount);
                    GvVarRec.Insert;
                    GvVarRec."Code 2" := GrProperty1."No.";
                    FillDescription(GrProperty1.PropertyDescription);
                    GvVarRec."Date 1" := GrProp.PropertyDimensionFromDate;
                    GvVarRec."Date 2" := GrProp.PropertyDimensionToDate;
                    GvVarRec."Code 3" := GrProp.JobMatrixJobNoRelated;
                    GrProp.CalcFields(GrProp.JobMatrixJobDescrRelated);
                    GvVarRec."Longtext 2" := GrProp.JobMatrixJobDescrRelated;
                    GvVarRec.JobMatrixJobStructureType := GrProp.JobMatrixJobStructureType;
                    GvVarRec.Indentation := 3;
                    GvVarRec.Modify;
                    if not GvProperty.Get(GrProperty1."No.",1) then begin
                      GvProperty.Init;
                      GvProperty."No." := GrProperty1."No.";
                      GvProperty."Line No." := 1;
                      GvProperty.Insert;
                      if (GrSetupTM.JobChartNumStructureLevels = 0) or
                         (GrSetupTM.JobChartNumStructureLevels > 2) then begin
                        GrProp1.Reset;
                        GrProp1.SetRange(GrProp1.JobType,GrProp1.JobType::"Job Matrix");
                        GrProp1.SetRange(GrProp1.JobMatrixJobStructureType,GrProp1.JobMatrixJobStructureType::"inferior to");
                        GrProp1.SetRange(GrProp1.JobMatrixJobNoRelated,GrProperty1."No.");
                        if GrProp1.Find('-') then begin
                          repeat
                            GrProperty1.Reset;
                            GrProperty1.SetRange(GrProperty1."No.",GrProp1."No.");
                            GrProperty1.SetRange(GrProperty1.JobType,GrProperty1.JobType::"Job Matrix");
                            if GrProperty1.Find('-') then begin
                              GiRecCount := GiRecCount + 1;
                              GvVarRec.Init;
                              GvVarRec."Code 1" := Format(GiRecCount);
                              GvVarRec.Insert;
                              GvVarRec."Code 2" := GrProperty1."No.";
                              FillDescription(GrProperty1.PropertyDescription);
                              GvVarRec."Date 1" := GrProp1.PropertyDimensionFromDate;
                              GvVarRec."Date 2" := GrProp1.PropertyDimensionToDate;
                              GvVarRec."Code 3" := GrProp1.JobMatrixJobNoRelated;
                              GrProp1.CalcFields(GrProp1.JobMatrixJobDescrRelated);
                              GvVarRec."Longtext 2" := GrProp1.JobMatrixJobDescrRelated;
                              GvVarRec.JobMatrixJobStructureType := GrProp1.JobMatrixJobStructureType;
                              GvVarRec.Indentation := 5;
                              GvVarRec.Modify;
                              if not GvProperty.Get(GrProperty1."No.",1) then begin
                                GvProperty.Init;
                                GvProperty."No." := GrProperty1."No.";
                                GvProperty."Line No." := 1;
                                GvProperty.Insert;
                                if (GrSetupTM.JobChartNumStructureLevels = 0) or
                                   (GrSetupTM.JobChartNumStructureLevels > 3) then begin
                                  VarRecCreate2;
                                end;
                              end;
                            end;
                          until GrProp1.Next = 0;
                        end;
                      end;
                    end;
                  end;
                until GrProp.Next = 0;
              end;
            end;
          end;
        end;
      until GrProperty.Next = 0;
    end;

    if GvVarRec.Find('-') then;
    GwWindowVarRec.Close();
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    Clear(GcmCode1);
    Clear(GcmCode2);
    Clear(GtmLongtext);
    Clear(GimIndentation);
    Clear(GtmEmployee);
    Clear(GtmApprentice);
    Clear(GtmSubContractor);
    Clear(GtmLeasedLabourer);
    Clear(GtmServiceProvider);
    Clear(GtmTrainee);
    Clear(GtmStudent);
    #9..12
        GvProperty.Delete;
    #14..16
    GvEmplControl.Reset;
    if GvEmplControl.Find('-') then begin
      repeat
        GvEmplControl.Delete;
      until GvEmplControl.Next = 0;
    end;

    GvEmployee.Reset;
    if GvEmployee.Find('-') then begin
      repeat
        GvEmployee.Delete;
      until GvEmployee.Next = 0;
    end;

    GrProperty.Reset;
    GrProperty.SetRange(GrProperty.PropertyType,GrProperty.PropertyType::Job);
    GrProperty.SetRange(GrProperty.JobType,GrProperty.JobType::"Job Matrix");
    if GrProperty.Find('-') then begin
      repeat
        GvProperty.Copy(GrProperty);
        GvProperty.Insert;
    #172..174
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.ProcessingType,GrEmplControl.ProcessingType::"Employee Property");
    GrEmplControl.SetRange(GrEmplControl.PropertyType,GrEmplControl.PropertyType::Job);
    if GrEmplControl.Find('-') then begin
      repeat
        GvEmplControl.Copy(GrEmplControl);
        GvEmplControl.Insert;
      until GrEmplControl.Next = 0;
    end;

    GrEmployee.Reset;
    if GrEmployee.Find('-') then begin
      repeat
        GvEmployee.Copy(GrEmployee);
        GvEmployee.Insert;
      until GrEmployee.Next = 0;
    end;

    GiRecCount := 0;
    GiLevel := 0;
    GiIndentation := 1;

    GvProperty.Reset;
    GvProperty.SetRange(GvProperty.PropertyType,GvProperty.PropertyType::Job);
    GvProperty.SetRange(GvProperty.JobType,GvProperty.JobType::"Job Matrix");
    if GcFilterJob <> '' then begin
      GvProperty.SetRange(GvProperty."No.",GcFilterJob);
    end else begin
      GvProperty.SetRange(GvProperty.JobMatrixJobStructureType,GvProperty.JobMatrixJobStructureType::"Top Level");
    end;
    if GvProperty.Find('-') then begin
      repeat
    #28..30
          if (GvProperty.PropertyDimensionCode <> '') and (GvProperty.PropertyDimensionValue <> '') then begin
            LbFlag := false;
            if (GvProperty.PropertyDimensionFromDate = 0D) and (GvProperty.PropertyDimensionToDate = 0D) then begin
              LbFlag := true;
            end;
            if (GvProperty.PropertyDimensionFromDate <> 0D) and (GvProperty.PropertyDimensionToDate = 0D) then begin
              if GvProperty.PropertyDimensionFromDate <= Today then begin
    #38..40
            if (GvProperty.PropertyDimensionFromDate <> 0D) and (GvProperty.PropertyDimensionToDate <> 0D) then begin
              if (GvProperty.PropertyDimensionFromDate <= Today) and (GvProperty.PropertyDimensionToDate >= Today) then begin
    #43..45

            if LbFlag then begin
              if (GvProperty.PropertyDimensionCode = GcDimensionCode) and (GvProperty.PropertyDimensionValue = GtFilterDimensionValue) then begin
    #60..62

    #46..52
                  if (GrDimValue.DimensionCode = GvProperty.PropertyDimensionCode) and
                     (GrDimValue.DimensionValue = GvProperty.PropertyDimensionValue) then begin
    #55..62

          end;
        end;

        if not LbLoop then begin
          GiRecCount := GiRecCount + 1;
          GcmCode1[GiRecCount] := Format(GiRecCount);
          GcmCode2[GiRecCount] := GvProperty."No.";
          if StrLen(GvProperty.PropertyDescription) > 80 then begin
            GtmLongtext[GiRecCount] := PadStr(GvProperty.PropertyDescription,80)
          end else begin
            GtmLongtext[GiRecCount] := GvProperty.PropertyDescription
          end;

          LiCountEmpl := 0;
          LiCountApprentice := 0;
          LiCountStudent := 0;
          LiCountLeasedLabourer := 0;
          LiCountSubContractor := 0;
          LiCountTrainee := 0;
          LiCountServiceProvider := 0;

          GvEmplControl.Reset;
          GvEmplControl.SetRange(GvEmplControl.PropertyNo,GvProperty."No.");
          GvEmplControl.SetRange(GvEmplControl.PropertyLineNo,1);
          if GvEmplControl.Find('-') then begin
            repeat
              GvEmployee.Reset;
              GvEmployee.SetRange(GvEmployee."No.",GvEmplControl."Employee No.");
              if GvEmployee.Find('-') then begin
                if GvEmployee.ProcessingStatus = GvEmployee.ProcessingStatus::Employee then begin
                  if (GvEmplControl.DimensionFromDate <= Today) and (GvEmplControl.DimensionToDate >= Today) or
                    (GvEmplControl.DimensionFromDate <= Today) and (GvEmplControl.DimensionToDate = 0D) then begin
                    GvEmplControl.CalcFields(GvEmplControl.Name);
                    LiCountEmpl := LiCountEmpl + 1;
                    GtmEmployee[GiRecCount,LiCountEmpl] := GvEmplControl.Name;
                  end;
                end;
                if GvEmployee.ProcessingStatus = GvEmployee.ProcessingStatus::Apprentice then begin
                  if (GvEmplControl.DimensionFromDate <= Today) and (GvEmplControl.DimensionToDate >= Today) or
                    (GvEmplControl.DimensionFromDate <= Today) and (GvEmplControl.DimensionToDate = 0D) then begin
                    GvEmplControl.CalcFields(GvEmplControl.Name);
                    LiCountApprentice := LiCountApprentice + 1;
                    GtmApprentice[GiRecCount,LiCountApprentice] := GvEmplControl.Name;
                  end;
                end;
                if GvEmployee.ProcessingStatus = GvEmployee.ProcessingStatus::"Leased Labourer" then begin
                  if (GvEmplControl.DimensionFromDate <= Today) and (GvEmplControl.DimensionToDate >= Today) or
                    (GvEmplControl.DimensionFromDate <= Today) and (GvEmplControl.DimensionToDate = 0D) then begin
                    GvEmplControl.CalcFields(GvEmplControl.Name);
                    LiCountLeasedLabourer := LiCountLeasedLabourer + 1;
                    GtmLeasedLabourer[GiRecCount,LiCountLeasedLabourer] := GvEmplControl.Name;
                  end;
                end;
                if GvEmployee.ProcessingStatus = GvEmployee.ProcessingStatus::"Sub Contractor" then begin
                  if (GvEmplControl.DimensionFromDate <= Today) and (GvEmplControl.DimensionToDate >= Today) or
                    (GvEmplControl.DimensionFromDate <= Today) and (GvEmplControl.DimensionToDate = 0D) then begin
                    GvEmplControl.CalcFields(GvEmplControl.Name);
                    LiCountSubContractor := LiCountSubContractor + 1;
                    GtmSubContractor[GiRecCount,LiCountSubContractor] := GvEmplControl.Name;
                  end;
                end;
                if GvEmployee.ProcessingStatus = GvEmployee.ProcessingStatus::"Service Provider" then begin
                  if (GvEmplControl.DimensionFromDate <= Today) and (GvEmplControl.DimensionToDate >= Today) or
                    (GvEmplControl.DimensionFromDate <= Today) and (GvEmplControl.DimensionToDate = 0D) then begin
                    GvEmplControl.CalcFields(GvEmplControl.Name);
                    LiCountServiceProvider := LiCountServiceProvider + 1;
                    GtmServiceProvider[GiRecCount,LiCountServiceProvider] := GvEmplControl.Name;
                  end;
                end;
                if GvEmployee.ProcessingStatus = GvEmployee.ProcessingStatus::Trainee then begin
                  if (GvEmplControl.DimensionFromDate <= Today) and (GvEmplControl.DimensionToDate >= Today) or
                    (GvEmplControl.DimensionFromDate <= Today) and (GvEmplControl.DimensionToDate = 0D) then begin
                    GvEmplControl.CalcFields(GvEmplControl.Name);
                    LiCountTrainee := LiCountTrainee + 1;
                    GtmTrainee[GiRecCount,LiCountTrainee] := GvEmplControl.Name;
                  end;
                end;
                if GvEmployee.ProcessingStatus = GvEmployee.ProcessingStatus::Student then begin
                  if (GvEmplControl.DimensionFromDate <= Today) and (GvEmplControl.DimensionToDate >= Today) or
                    (GvEmplControl.DimensionFromDate <= Today) and (GvEmplControl.DimensionToDate = 0D) then begin
                    GvEmplControl.CalcFields(GvEmplControl.Name);
                    LiCountStudent := LiCountStudent + 1;
                    GtmStudent[GiRecCount,LiCountStudent] := GvEmplControl.Name;
                  end;
                end;
              end;
            until GvEmplControl.Next = 0;
          end;
          GimIndentation[GiRecCount] := GiIndentation;
        end;

        NextLevel(GvProperty);
      until GvProperty.Next = 0;
    end;


    GiRecCount := GiRecCount + 1;
    Rec.SetRange(Rec.Number,1,GiRecCount);
    if Rec.Find('-') then;
    */
    //end;

    procedure VisioChartCreate()
    var
        LtTempFileName: Text[260];
        LtText: Text[1024];
        LiLastIndentation: Integer;
        LiI: Integer;
        LiJ: Integer;
        LiK: Integer;
        LbExit: Boolean;
        LiCharCountBegin: Integer;
        LiCharCountEnd: Integer;
    begin

        GrProperty.Reset;
        GrProperty.SetRange(GrProperty."No.", 'VO_SYSVI');
        GrProperty.SetRange(GrProperty.PropertyType, GrProperty.PropertyType::Template);
        if GrProperty.Find('-') then begin
            Clear(GrBLOBRef);
            GrProperty.CalcFields(GrProperty.AttachmentTemplateBLOB);
            if (GrProperty.AttachmentTemplateFilename <> '') and (GrProperty.AttachmentTemplateBLOB.HasValue) then begin
                LtTempFileName := GrProperty.AttachmentTemplateFilename;
                GrBLOBRef.Blob := GrProperty.AttachmentTemplateBLOB;
                LtTempFileName := Gu3TAutoMgt.BLOBExport(GrBLOBRef, LtTempFileName, false);
            end else begin
                Error(TgError001);
            end;
        end else begin
            Error(TgError001);
        end;

        VarRecCreate;

        GwWindow.Open(TgField001);

        if not IsClear(VisioApp) then begin
            Clear(VisioApp);
        end;

        Create(VisioApp, true, true);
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
                    VisioShape := VisioPage.Drop(VisioMasterShape, 0, 0);
                    VisioShape.Name := Format(GcmCode1[LiI]);
                    //RL01
                    VisioShape.Shapes.Item(1).Text := GcmCode2[LiI] + NewLine + GtmLongtext[LiI];
                    //RL01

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


                    for LiJ := 1 to 1000 do begin
                        if GtmEmployee[LiI, 1] <> '' then begin
                            LtText := LtText + NewLine;
                            LtText := LtText + TgText020 + NewLine;
                        end;
                        for LiJ := 1 to 1000 do begin
                            if GtmEmployee[LiI, LiJ] <> '' then begin
                                LiCharCountBegin := StrLen(LtText);
                                LtText := LtText + Format(GtmEmployee[LiI, LiJ]) + NewLine;
                                LiCharCountEnd := StrLen(LtText);
                                LiK := LiK + 1;
                                GimFormatPos[LiK, 1] := LiCharCountBegin;
                                GimFormatPos[LiK, 2] := LiCharCountEnd;
                                GimFormat[LiK] := 0 + 0 + 0;
                            end;
                        end;

                        if GtmApprentice[LiI, 1] <> '' then begin
                            LtText := LtText + NewLine;
                            LtText := LtText + TgText021 + NewLine;
                        end;
                        for LiJ := 1 to 1000 do begin
                            if GtmApprentice[LiI, LiJ] <> '' then begin
                                LiCharCountBegin := StrLen(LtText);
                                LtText := LtText + Format(GtmApprentice[LiI, LiJ]) + NewLine;
                                LiCharCountEnd := StrLen(LtText);
                                LiK := LiK + 1;
                                GimFormatPos[LiK, 1] := LiCharCountBegin;
                                GimFormatPos[LiK, 2] := LiCharCountEnd;
                                GimFormat[LiK] := 0 + 0 + 0;
                            end;
                        end;

                        if GtmLeasedLabourer[LiI, 1] <> '' then begin
                            LtText := LtText + NewLine;
                            LtText := LtText + TgText022 + NewLine;
                        end;
                        for LiJ := 1 to 1000 do begin
                            if GtmLeasedLabourer[LiI, LiJ] <> '' then begin
                                LiCharCountBegin := StrLen(LtText);
                                LtText := LtText + Format(GtmLeasedLabourer[LiI, LiJ]) + NewLine;
                                LiCharCountEnd := StrLen(LtText);
                                LiK := LiK + 1;
                                GimFormatPos[LiK, 1] := LiCharCountBegin;
                                GimFormatPos[LiK, 2] := LiCharCountEnd;
                                GimFormat[LiK] := 0 + 0 + 0;
                            end;
                        end;

                        if GtmSubContractor[LiI, 1] <> '' then begin
                            LtText := LtText + NewLine;
                            LtText := LtText + TgText023 + NewLine;
                        end;
                        for LiJ := 1 to 1000 do begin
                            if GtmSubContractor[LiI, LiJ] <> '' then begin
                                LiCharCountBegin := StrLen(LtText);
                                LtText := LtText + Format(GtmSubContractor[LiI, LiJ]) + NewLine;
                                LiCharCountEnd := StrLen(LtText);
                                LiK := LiK + 1;
                                GimFormatPos[LiK, 1] := LiCharCountBegin;
                                GimFormatPos[LiK, 2] := LiCharCountEnd;
                                GimFormat[LiK] := 0 + 0 + 0;
                            end;
                        end;

                        if GtmServiceProvider[LiI, 1] <> '' then begin
                            LtText := LtText + NewLine;
                            LtText := LtText + TgText024 + NewLine;
                        end;
                        for LiJ := 1 to 1000 do begin
                            if GtmServiceProvider[LiI, LiJ] <> '' then begin
                                LiCharCountBegin := StrLen(LtText);
                                LtText := LtText + Format(GtmServiceProvider[LiI, LiJ]) + NewLine;
                                LiCharCountEnd := StrLen(LtText);
                                LiK := LiK + 1;
                                GimFormatPos[LiK, 1] := LiCharCountBegin;
                                GimFormatPos[LiK, 2] := LiCharCountEnd;
                                GimFormat[LiK] := 0 + 0 + 0;
                            end;
                        end;

                        if GtmTrainee[LiI, 1] <> '' then begin
                            LtText := LtText + NewLine;
                            LtText := LtText + TgText025 + NewLine;
                        end;
                        for LiJ := 1 to 1000 do begin
                            if GtmTrainee[LiI, LiJ] <> '' then begin
                                LiCharCountBegin := StrLen(LtText);
                                LtText := LtText + Format(GtmTrainee[LiI, LiJ]) + NewLine;
                                LiCharCountEnd := StrLen(LtText);
                                LiK := LiK + 1;
                                GimFormatPos[LiK, 1] := LiCharCountBegin;
                                GimFormatPos[LiK, 2] := LiCharCountEnd;
                                GimFormat[LiK] := 0 + 0 + 0;
                            end;
                        end;

                        if GtmStudent[LiI, 1] <> '' then begin
                            LtText := LtText + NewLine;
                            LtText := LtText + TgText026 + NewLine;
                        end;
                        for LiJ := 1 to 1000 do begin
                            if GtmStudent[LiI, LiJ] <> '' then begin
                                LiCharCountBegin := StrLen(LtText);
                                LtText := LtText + Format(GtmStudent[LiI, LiJ]) + NewLine;
                                LiCharCountEnd := StrLen(LtText);
                                LiK := LiK + 1;
                                GimFormatPos[LiK, 1] := LiCharCountBegin;
                                GimFormatPos[LiK, 2] := LiCharCountEnd;
                                GimFormat[LiK] := 0 + 0 + 0;
                            end;
                        end;
                        LtText := LtText + NewLine;

                    end;

                    VisioShape.Shapes.Item(2).Text := LtText;

                    for LiK := 1 to 1000 do begin
                        if (GimFormatPos[LiK, 2] > 0) then begin
                            ShapeChars := VisioShape.Shapes.Item(2).Characters;
                            ShapeChars."Begin" := GimFormatPos[LiK, 1];
                            ShapeChars."End" := GimFormatPos[LiK, 2];
                            ShapeChars.CharProps(2, GimFormat[LiK]);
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

                                        VisioShape := VisioPage.Drop(VisioMasterLine, 0, 0);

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
                                    VisioShape := VisioPage.Drop(VisioMasterLine, 0, 0);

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
    end;

    procedure NextLevel(PrProperty: Record "Property/TM")
    var
        LrProperty: Record "Property/TM";
        LbLoop: Boolean;
        LbFlag: Boolean;
        LiCountEmpl: Integer;
        LiCountApprentice: Integer;
        LiCountSubContractor: Integer;
        LiCountLeasedLabourer: Integer;
        LiCountServiceProvider: Integer;
        LiCountTrainee: Integer;
        LiCountStudent: Integer;
    begin
        GiLevel := GiLevel + 1;
        GiIndentation := GiIndentation + 2;

        if (GrSetupTM.JobChartNumStructureLevels = 0) or (GrSetupTM.JobChartNumStructureLevels > GiLevel) then begin
            LrProperty.Reset;
            LrProperty.SetRange(LrProperty.PropertyType, LrProperty.PropertyType::Job);
            LrProperty.SetRange(LrProperty.JobType, LrProperty.JobType::"Job Matrix");
            LrProperty.SetRange(LrProperty.JobMatrixJobStructureType, LrProperty.JobMatrixJobStructureType::"inferior to");
            LrProperty.SetRange(LrProperty.JobMatrixJobNoRelated, PrProperty."No.");
            LrProperty.SetRange(LrProperty.JobMatrixJobLineNoRelated, PrProperty."Line No.");

            if LrProperty.Find('-') then begin
                repeat
                    LbLoop := false;
                    if (GcDimensionCode <> '') and (GtFilterDimensionValue <> '') then begin
                        LbLoop := true;

                        LbFlag := true;
                        if (LrProperty.PropertyDimensionCode <> '') and (LrProperty.PropertyDimensionValue <> '') then begin
                            LbFlag := false;
                            if (LrProperty.PropertyDimensionFromDate = 0D) and (LrProperty.PropertyDimensionToDate = 0D) then begin
                                LbFlag := true;
                            end;
                            if (LrProperty.PropertyDimensionFromDate <> 0D) and (LrProperty.PropertyDimensionToDate = 0D) then begin
                                if LrProperty.PropertyDimensionFromDate <= Today then begin
                                    LbFlag := true;
                                end;
                            end;
                            if (LrProperty.PropertyDimensionFromDate <> 0D) and (LrProperty.PropertyDimensionToDate <> 0D) then begin
                                if (LrProperty.PropertyDimensionFromDate <= Today) and (LrProperty.PropertyDimensionToDate >= Today) then begin
                                    LbFlag := true;
                                end;
                            end;

                            if LbFlag then begin
                                if (LrProperty.PropertyDimensionCode = GcDimensionCode) and (LrProperty.PropertyDimensionValue = GtFilterDimensionValue) then begin
                                    LbLoop := false;
                                end;
                            end;


                            if LbFlag then begin
                                LbFlag := false;
                                GrDimValue.Reset;
                                GrDimValue.SetRange(GrDimValue.DimensionCode, GcDimensionCode);
                                GrDimValue.SetFilter(GrDimValue.DimensionValue, GtFilterDimensionValue);
                                if GrDimValue.Find('-') then begin
                                    repeat
                                        if (GrDimValue.DimensionCode = LrProperty.PropertyDimensionCode) and
                                           (GrDimValue.DimensionValue = LrProperty.PropertyDimensionValue) then begin
                                            LbFlag := true;
                                        end;
                                    until GrDimValue.Next = 0;
                                end;
                                if LbFlag then begin
                                    LbLoop := false;
                                end;
                            end;
                        end;
                    end;
                    if not LbLoop then begin
                        GiRecCount := GiRecCount + 1;
                        GcmCode1[GiRecCount] := Format(GiRecCount);
                        GcmCode2[GiRecCount] := LrProperty."No.";
                        if StrLen(LrProperty.PropertyDescription) > 80 then begin
                            GtmLongtext[GiRecCount] := PadStr(LrProperty.PropertyDescription, 80);
                        end else begin
                            GtmLongtext[GiRecCount] := LrProperty.PropertyDescription;
                        end;

                        GimIndentation[GiRecCount] := GiIndentation;

                        LiCountEmpl := 0;
                        LiCountApprentice := 0;
                        LiCountStudent := 0;
                        LiCountLeasedLabourer := 0;
                        LiCountSubContractor := 0;
                        LiCountTrainee := 0;
                        LiCountServiceProvider := 0;

                        GvEmplControl.Reset;
                        GvEmplControl.SetRange(GvEmplControl.PropertyNo, LrProperty."No.");
                        GvEmplControl.SetRange(GvEmplControl.PropertyLineNo, 1);
                        if GvEmplControl.Find('-') then begin
                            repeat
                                GvEmployee.Reset;
                                GvEmployee.SetRange(GvEmployee."No.", GvEmplControl."Employee No.");
                                if GvEmployee.Find('-') then begin

                                    if GvEmployee.ProcessingStatus = GvEmployee.ProcessingStatus::Employee then begin
                                        if (GvEmplControl.DimensionFromDate <= Today) and (GvEmplControl.DimensionToDate >= Today) or
                                          (GvEmplControl.DimensionFromDate <= Today) and (GvEmplControl.DimensionToDate = 0D) then begin
                                            GvEmplControl.CalcFields(GvEmplControl.Name);
                                            LiCountEmpl := LiCountEmpl + 1;
                                            GtmEmployee[GiRecCount, LiCountEmpl] := GvEmplControl.Name;
                                        end;
                                    end;
                                    if GvEmployee.ProcessingStatus = GvEmployee.ProcessingStatus::Apprentice then begin
                                        if (GvEmplControl.DimensionFromDate <= Today) and (GvEmplControl.DimensionToDate >= Today) or
                                          (GvEmplControl.DimensionFromDate <= Today) and (GvEmplControl.DimensionToDate = 0D) then begin
                                            GvEmplControl.CalcFields(GvEmplControl.Name);
                                            LiCountApprentice := LiCountApprentice + 1;
                                            GtmApprentice[GiRecCount, LiCountApprentice] := GvEmplControl.Name;
                                        end;
                                    end;
                                    if GvEmployee.ProcessingStatus = GvEmployee.ProcessingStatus::"Leased Labourer" then begin
                                        if (GvEmplControl.DimensionFromDate <= Today) and (GvEmplControl.DimensionToDate >= Today) or
                                          (GvEmplControl.DimensionFromDate <= Today) and (GvEmplControl.DimensionToDate = 0D) then begin
                                            GvEmplControl.CalcFields(GvEmplControl.Name);
                                            LiCountLeasedLabourer := LiCountLeasedLabourer + 1;
                                            GtmLeasedLabourer[GiRecCount, LiCountLeasedLabourer] := GvEmplControl.Name;
                                        end;
                                    end;
                                    if GvEmployee.ProcessingStatus = GvEmployee.ProcessingStatus::"Sub Contractor" then begin
                                        if (GvEmplControl.DimensionFromDate <= Today) and (GvEmplControl.DimensionToDate >= Today) or
                                          (GvEmplControl.DimensionFromDate <= Today) and (GvEmplControl.DimensionToDate = 0D) then begin
                                            GvEmplControl.CalcFields(GvEmplControl.Name);
                                            LiCountSubContractor := LiCountSubContractor + 1;
                                            GtmSubContractor[GiRecCount, LiCountSubContractor] := GvEmplControl.Name;
                                        end;
                                    end;
                                    if GvEmployee.ProcessingStatus = GvEmployee.ProcessingStatus::"Service Provider" then begin
                                        if (GvEmplControl.DimensionFromDate <= Today) and (GvEmplControl.DimensionToDate >= Today) or
                                          (GvEmplControl.DimensionFromDate <= Today) and (GvEmplControl.DimensionToDate = 0D) then begin
                                            GvEmplControl.CalcFields(GvEmplControl.Name);
                                            LiCountServiceProvider := LiCountServiceProvider + 1;
                                            GtmServiceProvider[GiRecCount, LiCountServiceProvider] := GvEmplControl.Name;
                                        end;
                                    end;
                                    if GvEmployee.ProcessingStatus = GvEmployee.ProcessingStatus::Trainee then begin
                                        if (GvEmplControl.DimensionFromDate <= Today) and (GvEmplControl.DimensionToDate >= Today) or
                                          (GvEmplControl.DimensionFromDate <= Today) and (GvEmplControl.DimensionToDate = 0D) then begin
                                            GvEmplControl.CalcFields(GvEmplControl.Name);
                                            LiCountTrainee := LiCountTrainee + 1;
                                            GtmTrainee[GiRecCount, LiCountTrainee] := GvEmplControl.Name;
                                        end;
                                    end;
                                    if GvEmployee.ProcessingStatus = GvEmployee.ProcessingStatus::Student then begin
                                        if (GvEmplControl.DimensionFromDate <= Today) and (GvEmplControl.DimensionToDate >= Today) or
                                          (GvEmplControl.DimensionFromDate <= Today) and (GvEmplControl.DimensionToDate = 0D) then begin
                                            GvEmplControl.CalcFields(GvEmplControl.Name);
                                            LiCountStudent := LiCountStudent + 1;
                                            GtmStudent[GiRecCount, LiCountStudent] := GvEmplControl.Name;
                                        end;
                                    end;
                                end;
                            until GvEmplControl.Next = 0;
                        end;
                    end;
                    NextLevel(LrProperty);
                until LrProperty.Next = 0;
            end;
        end;

        GiLevel := GiLevel - 1;
        GiIndentation := GiIndentation - 2;
    end;

    //Unsupported feature: Property Modification (Id) on "VarRecCreate1(PROCEDURE 1113500001).LbLoop(Variable 1113500000)".


    //Unsupported feature: Property Modification (Id) on "VarRecCreate1(PROCEDURE 1113500001).LbFlag(Variable 1113500005)".


    //Unsupported feature: Property Modification (Id) on "VarRecCreate1(PROCEDURE 1113500001).LiI(Variable 1113500001)".


    //Unsupported feature: Property Modification (Id) on "VarRecCreate1(PROCEDURE 1113500001).LiJ(Variable 1113500002)".


    //Unsupported feature: Deletion (VariableCollection) on "VarRecCreate1(PROCEDURE 1113500001).LdFrDate(Variable 1113500003)".


    //Unsupported feature: Deletion (VariableCollection) on "VarRecCreate1(PROCEDURE 1113500001).LdToDate(Variable 1113500004)".

}

