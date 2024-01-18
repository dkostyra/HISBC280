page 50058 "HISEPlan BOM Import"
{
    PageType = List;
    SourceTable = "EPlan BOM Import";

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
                field(ExternalMainName; ExternalMainName)
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                    end;
                }
                field(ExternalGroupName; ExternalGroupName)
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                    end;
                }
                field("Starting Date"; "Starting Date")
                {
                }
                field("Function Group"; "Function Group")
                {
                }
                field("Work Package Code"; "Work Package Code")
                {
                    TableRelation = "Work Package".Code;

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                    end;
                }
                field("Work Package Mapped"; "Work Package Mapped")
                {
                }
                field(PartNumber; PartNumber)
                {
                }
                field(ErpNumber; ErpNumber)
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                    end;
                }
                field("Item Description"; "Item Description")
                {
                }
                field("Variant Code"; "Variant Code")
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                    end;
                }
                field(Amount; Amount)
                {
                }
                field("Group Amount"; "Group Amount")
                {
                }
                field("Total Group Quantity"; "Total Group Quantity")
                {
                }
                field("Qty. Available"; "Qty. Available")
                {
                }
                field("Take Over Qty."; "Take Over Qty.")
                {
                    Editable = false;
                }
                field(Length; Length)
                {
                }
                field(DeviceName; DeviceName)
                {
                }
                field(Discontinued; Discontinued)
                {
                }
                field(Direction; Direction)
                {
                }
                field(Treated; Treated)
                {
                }
                field("Creation DateTime"; "Creation DateTime")
                {
                    Visible = false;
                }
                field("Creation UserID"; "Creation UserID")
                {
                    Visible = false;
                }
                field("PSP RecordID"; "PSP RecordID")
                {
                    Visible = false;
                }
                field("Ship-to Vendor No."; "Ship-to Vendor No.")
                {
                }
                field("Ship-to Vendor Address"; "Ship-to Vendor Address")
                {
                }
                field("Ship-to Customer No."; "Ship-to Customer No.")
                {
                }
                field("Ship-to Customer Address"; "Ship-to Customer Address")
                {
                }
                field("Ship-to Job Address"; "Ship-to Job Address")
                {
                }
                field("Matching Budget Line found"; "Matching Budget Line found")
                {
                    Editable = false;
                }
                field("No. of Check Entries"; "No. of Check Entries")
                {
                }
                field("No. of Errors"; "No. of Errors")
                {
                }
                field("Ignore Error"; "Ignore Error")
                {
                    Visible = false;
                }
                field("Last Error"; "Last Error")
                {
                }
            }
        }
    }

    actions
    {
        area(creation)
        {
            action("Import EPlan BOM")
            {
                Caption = 'Import EPlan BOM';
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
                        EplanMgt.ImportEPlanItemBOMFile(tFilename);
                    Commit;
                    EplanMgt.CheckBOM(false);
                end;
            }
            action("Check Eplan BOM")
            {
                Caption = 'Check Eplan Import';
                Image = Check;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    EplanMgt.CheckBOM(true);
                end;
            }
            action("Update Eplan BOM")
            {
                Caption = 'Update EPlan BOM';
                Image = UpdateDescription;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    EplanMgt.CheckBOM(true);
                    Commit;
                    EplanMgt.CreateBOM;
                    EplanMgt.CheckBOM(true);
                end;
            }
            action("View Log")
            {
                Caption = 'View Log';
                Image = Log;
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;
                RunObject = Page "EPlan Log Entries";
                RunPageView = SORTING ("Entry No.")
                              ORDER(Ascending);
            }
            action("Eplan Field Mapping")
            {
                Caption = 'EPlan Fieldmapping';
                Image = Map;

                trigger OnAction()
                var
                    rMap: Record "EPlan Mapping";
                    pMap: Page "EPlan Mapping Entries";
                begin
                    //FILTERGROUP(2);
                    rMap.SetRange(Type, rMap.Type::BOM);
                    //FILTERGROUP(0);
                    pMap.Set(1);
                    pMap.SetTableView(rMap);
                    pMap.RunModal;
                end;
            }
            action("Copy Line")
            {
                Caption = 'Copy Line';
                Image = CopyBOM;

                trigger OnAction()
                var
                    lrEPlanBOM: Record "EPlan BOM Import";
                    NextEntryNo: Integer;
                begin
                    lrEPlanBOM.FindLast;
                    NextEntryNo := lrEPlanBOM."Entry No." + 1;
                    lrEPlanBOM.Init;
                    lrEPlanBOM.TransferFields(Rec, false);
                    lrEPlanBOM."Entry No." := NextEntryNo;
                    lrEPlanBOM.Treated := false;
                    lrEPlanBOM.Insert(true);
                end;
            }
        }
    }

    var
        EplanMgt: Codeunit "EPlan Mgt";
        FileMgt: Codeunit "File Management";
}

