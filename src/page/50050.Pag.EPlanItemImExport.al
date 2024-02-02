#pragma implicitwith disable
page 50050 "HISEPlan Item Im-/Export"
{
    PageType = List;
    SourceTable = "HISEPlan Item Im-/Export";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    Visible = false;
                }
                field("EPlan No."; Rec."EPlan No.")
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                    end;
                }
                field("Item No."; Rec."Item No.")
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                    end;
                }
                field("Vendor Item No."; Rec."Vendor Item No.") { }
                field("Description 2"; Rec."Description 2") { }
                field("Vendor Short"; Rec."Vendor Short") { }
                field(Vendor; Rec.Vendor)
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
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
                        CurrPage.Update;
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
                    //tFilename := FileMgt.OpenFileDialog('Select Eplan Item File', '', 'xml Files (*.xml)|*.xml');
                    //if tFilename <> '' then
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
                    tFilename := 'NavItems.XML'; //FileMgt.SaveFileDialog('Save Eplan Item File', '', 'xml Files (*.xml)|*.xml');
                    EplanMgt.WriteEplanXmlFile(tFilename);
                end;
            }
            action("View Log")
            {
                Caption = 'View Log';
                Image = Log;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Category4;
                RunObject = Page "HISEPlan Log Entries";
                RunPageView = SORTING("Entry No.")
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
                    rMap: Record "HISEPlan Mapping";
                    pMap: Page "HISEPlan Mapping Entries";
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
        EplanMgt: Codeunit "HISEPlan Mgt";
        FileMgt: Codeunit "File Management";
}

#pragma implicitwith restore

