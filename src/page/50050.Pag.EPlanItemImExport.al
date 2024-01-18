page 50050 "HISEPlan Item Im-/Export"
{
    PageType = List;
    SourceTable = "EPlan Item Im-/Export";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Entry No."; "Entry No.")
                {
                    Visible = false;
                }
                field("EPlan No."; "EPlan No.")
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                    end;
                }
                field("Item No."; "Item No.")
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                    end;
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                }
                field("Description 2"; "Description 2")
                {
                }
                field("Vendor Short"; "Vendor Short")
                {
                }
                field(Vendor; Vendor)
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                    end;
                }
                field("EPlan Description"; "EPlan Description")
                {
                }
                field("EPlan Description ENU"; "EPlan Description ENU")
                {
                }
                field("Eplan Description 2"; "Eplan Description 2")
                {
                }
                field("Eplan Description 2 ENU"; "Eplan Description 2 ENU")
                {
                }
                field("Spare Part"; "Spare Part")
                {
                }
                field("Unit of Measure"; "Unit of Measure")
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                    end;
                }
                field(Blocked; Blocked)
                {
                }
                field("No. of Errors"; "No. of Errors")
                {
                }
                field("Ignore Error"; "Ignore Error")
                {
                }
                field(Direction; Direction)
                {
                }
                field(Treated; Treated)
                {
                }
            }
        }
    }

    actions
    {
        area(creation)
        {
            action("Import EPlan Items")
            {
                Caption = 'Import EPlan Items';
                Image = Import;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    tFilename: Text[250];
                begin
                    tFilename := FileMgt.OpenFileDialog('Select Eplan Item File', '', 'xml Files (*.xml)|*.xml');
                    if tFilename <> '' then
                        EplanMgt.ImportEPlanItemXMLFile(tFilename);
                end;
            }
            action("Check Eplan Items")
            {
                Caption = 'Check Eplan Import';
                Image = Check;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    EplanMgt.CheckItems;
                end;
            }
            action("Create Eplan Items")
            {
                Caption = 'Create EPlan Items';
                Image = UpdateDescription;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    EplanMgt.CreateItems;
                end;
            }
            action("Export all EPlan Items")
            {
                Caption = 'All EPlan Items';
                Image = ExportFile;
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;

                trigger OnAction()
                var
                    tFilename: Text[250];
                begin
                    //tFilename := FileMgt.SaveFileDialog('Save Eplan Item File','','xml Files (*.xml)|*.xml');
                    EplanMgt.CreateEplanItemXMLFile('');
                end;
            }
            action("Export changed EPlan Items")
            {
                Caption = 'Changed EPlan Items';
                Image = Export;
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    //tFilename := FileMgt.SaveFileDialog('Save Eplan Item File','','xml Files (*.xml)|*.xml');
                    EplanMgt.BuildChangedEPlanItemXMLFile('');
                end;
            }
            action("Create Export xml File")
            {
                Caption = 'Create XML File';
                Image = Save;
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;

                trigger OnAction()
                var
                    tFilename: Text[250];
                begin
                    tFilename := FileMgt.SaveFileDialog('Save Eplan Item File', '', 'xml Files (*.xml)|*.xml');
                    EplanMgt.WriteEplanXmlFile(tFilename);
                end;
            }
            action("View Log")
            {
                Caption = 'View Log';
                Image = Log;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Category4;
                RunObject = Page "EPlan Log Entries";
                RunPageView = SORTING ("Entry No.")
                              ORDER(Ascending);
            }
            action("Eplan Field Mapping")
            {
                Caption = 'EPlan Fieldmapping';
                Image = Map;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Category4;

                trigger OnAction()
                var
                    rMap: Record "EPlan Mapping";
                    pMap: Page "EPlan Mapping Entries";
                begin

                    rMap.SetRange(Type, rMap.Type::Item);
                    pMap.Set(0);
                    pMap.SetTableView(rMap);
                    pMap.RunModal;
                end;
            }
        }
    }

    var
        EplanMgt: Codeunit "EPlan Mgt";
        FileMgt: Codeunit "File Management";
}

