#pragma implicitwith disable
page 50058 "HISEPlan BOM Import"
{
    ApplicationArea = All;
    Caption = 'HISEPlan BOM Import';
    PageType = List;
    SourceTable = "HISEPlan BOM Import";
    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    Visible = false;
                }
                field(ExternalMainName; Rec.ExternalMainName)
                {
                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(ExternalGroupName; Rec.ExternalGroupName)
                {
                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Starting Date"; Rec."Starting Date") { }
                field("Function Group"; Rec."Function Group") { }
                field("Work Package Code"; Rec."Work Package Code")
                {
                    TableRelation = "KVSPSAWork Package".Code;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Work Package Mapped"; Rec."Work Package Mapped") { }
                field(PartNumber; Rec.PartNumber) { }
                field(ErpNumber; Rec.ErpNumber)
                {
                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Item Description"; Rec."Item Description") { }
                field("Variant Code"; Rec."Variant Code")
                {
                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(Amount; Rec.Amount) { }
                field("Group Amount"; Rec."Group Amount") { }
                field("Total Group Quantity"; Rec."Total Group Quantity") { }
                field("Qty. Available"; Rec."Qty. Available") { }
                field("Take Over Qty."; Rec."Take Over Qty.")
                {
                    Editable = false;
                }
                field(Length; Rec.Length) { }
                field(DeviceName; Rec.DeviceName) { }
                field(Discontinued; Rec.Discontinued) { }
                field(Direction; Rec.Direction) { }
                field(Treated; Rec.Treated) { }
                field("Creation DateTime"; Rec."Creation DateTime")
                {
                    Visible = false;
                }
                field("Creation UserID"; Rec."Creation UserID")
                {
                    Visible = false;
                }
                field("PSP RecordID"; Rec."PSP RecordID")
                {
                    Visible = false;
                }
                field("Ship-to Vendor No."; Rec."Ship-to Vendor No.") { }
                field("Ship-to Vendor Address"; Rec."Ship-to Vendor Address") { }
                field("Ship-to Customer No."; Rec."Ship-to Customer No.") { }
                field("Ship-to Customer Address"; Rec."Ship-to Customer Address") { }
                field("Ship-to Job Address"; Rec."Ship-to Job Address") { }
                field("Matching Budget Line found"; Rec."Matching Budget Line found")
                {
                    Editable = false;
                }
                field("No. of Check Entries"; Rec."No. of Check Entries") { }
                field("No. of Errors"; Rec."No. of Errors") { }
                field("Ignore Error"; Rec."Ignore Error")
                {
                    Visible = false;
                }
                field("Last Error"; Rec."Last Error") { }
            }
        }
    }

    actions
    {
        area(Creation)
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
                    //tFilename := FileMgt.OpenFileDialog('Select Eplan Item File', '', 'xml Files (*.xml)|*.xml');
                    //if tFilename <> '' then
                    EplanMgt.ImportEPlanItemBOMFile(tFilename);
                    Commit();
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
                    Commit();
                    EplanMgt.CreateBOM();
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
                RunObject = page "HISEPlan Log Entries";
                RunPageView = sorting("Entry No.")
                              order(ascending);
            }
            action("Eplan Field Mapping")
            {
                Caption = 'EPlan Fieldmapping';
                Image = Map;

                trigger OnAction()
                var
                    rMap: Record "HISEPlan Mapping";
                    pMap: Page "HISEPlan Mapping Entries";
                begin
                    //FILTERGROUP(2);
                    rMap.SetRange(Type, rMap.Type::BOM);
                    //FILTERGROUP(0);
                    pMap.Set(1);
                    pMap.SetTableView(rMap);
                    pMap.RunModal();
                end;
            }
            action("Copy Line")
            {
                Caption = 'Copy Line';
                Image = CopyBOM;

                trigger OnAction()
                var
                    lrEPlanBOM: Record "HISEPlan BOM Import";
                    NextEntryNo: Integer;
                begin
                    lrEPlanBOM.FindLast();
                    NextEntryNo := lrEPlanBOM."Entry No." + 1;
                    lrEPlanBOM.Init();
                    lrEPlanBOM.TransferFields(Rec, false);
                    lrEPlanBOM."Entry No." := NextEntryNo;
                    lrEPlanBOM.Treated := false;
                    lrEPlanBOM.Insert(true);
                end;
            }
        }
    }

    var
        EplanMgt: Codeunit "HISEPlan Mgt";
}

#pragma implicitwith restore
