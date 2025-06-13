page 50050 "HISEPlan Item Im-/Export"
{
    ApplicationArea = All;
    Caption = 'EPlan Item Im-/Export';
    PageType = List;
    SourceTable = "HISEPlan Item Im-/Export";
    UsageCategory = Tasks;
    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    Visible = false;
                }
                field("EPlan No."; Rec."EPlan No.")
                {
                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Item No."; Rec."Item No.")
                {
                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Vendor Item No."; Rec."Vendor Item No.") { }
                field("Description 2"; Rec."Description 2") { }
                field("Vendor Short"; Rec."Vendor Short") { }
                field(Vendor; Rec.Vendor)
                {
                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("EPlan Description"; Rec."EPlan Description") { }
                field("EPlan Description ENU"; Rec."EPlan Description ENU") { }
                field("Eplan Description 2"; Rec."Eplan Description 2") { }
                field("Eplan Description 2 ENU"; Rec."Eplan Description 2 ENU") { }
                field("Spare Part"; Rec."Spare Part") { }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(Blocked; Rec.Blocked) { }
                field("No. of Errors"; Rec."No. of Errors") { }
                field("Ignore Error"; Rec."Ignore Error") { }
                field(Direction; Rec.Direction) { }
                field(Treated; Rec.Treated) { }
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action(ImportEPlanItems)
            {
                Caption = 'Import EPlan Items';
                Image = Import;

                trigger OnAction()
                var
                    tFilename: Text[250];
                begin
                    EplanMgt.ImportEPlanItemXMLFile(tFilename);
                end;
            }
            action(CheckEplanItems)
            {
                Caption = 'Check Eplan Import';
                Image = Check;

                trigger OnAction()
                begin
                    EplanMgt.CheckItems();
                end;
            }
            action(CreateEplanItems)
            {
                Caption = 'Create EPlan Items';
                Image = UpdateDescription;

                trigger OnAction()
                begin
                    EplanMgt.CreateItems();
                end;
            }
            action(ExportAllEPlanItems)
            {
                Caption = 'All EPlan Items';
                Image = ExportFile;

                trigger OnAction()
                begin
                    EplanMgt.CreateEplanItemXMLFile();
                end;
            }
            action(ExportChangedEPlanItems)
            {
                Caption = 'Changed EPlan Items';
                Image = Export;

                trigger OnAction()
                begin
                    EplanMgt.BuildChangedEPlanItemXMLFile('');
                end;
            }
            action(CreateExportXmlFile)
            {
                Caption = 'Create XML File';
                Image = Save;

                trigger OnAction()
                var
                    tFilename: Text[250];
                begin
                    tFilename := 'NavItems.XML';
                    EplanMgt.WriteEplanXmlFile(tFilename);
                end;
            }
            action(ViewLog)
            {
                Caption = 'View Log';
                Image = Log;
                RunObject = page "HISEPlan Log Entries";
                RunPageView = sorting("Entry No.")
                              order(ascending);
            }
            action(EplanFieldMapping)
            {
                Caption = 'EPlan Fieldmapping';
                Image = Map;

                trigger OnAction()
                var
                    rMap: Record "HISEPlan Mapping";
                    pMap: Page "HISEPlan Mapping Entries";
                begin

                    rMap.SetRange(Type, rMap.Type::Item);
                    pMap.Set(0);
                    pMap.SetTableView(rMap);
                    pMap.RunModal();
                end;
            }
            action(DeleteTreatedEntries)
            {
                Caption = 'Delete treated Entries';
                Image = Delete;
                trigger OnAction()

                var
                    EplanImport: Record "HISEPlan Item Im-/Export";
                begin
                    EplanImport.SetRange(Treated, true);
                    EplanImport.DeleteAll();
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Item Import';
                actionref(ImportEPlanItems_Promoted; ImportEPlanItems) { }
                actionref(CheckEplanItems_Promoted; CheckEplanItems) { }
                actionref(CreateEplanItems_Promoted; CreateEplanItems) { }
                actionref(EPlanFieldMapping_Promoted; EPlanFieldMapping) { }
            }
            group(Category_Report)
            {
                Caption = 'Item Export';
                actionref(ExportAllEPlanItems_Promoted; ExportAllEPlanItems) { }
                actionref(ExportChangedEPlanItems_Promoted; ExportChangedEPlanItems) { }
                actionref(CreateExportXmlFile_Promoted; CreateExportXmlFile) { }
            }
        }
    }

    var
        EplanMgt: Codeunit "HISEPlan Mgt";
}
