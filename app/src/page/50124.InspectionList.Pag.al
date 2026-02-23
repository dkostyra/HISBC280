page 50124 HISInspectionList
{
    PageType = List;
    SourceTable = HISInspection;
    Caption = 'Inspection List';
    Editable = false;
    DeleteAllowed = true;
    UsageCategory = Lists;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Equipment No."; Rec."Equipment No.")
                {
                    ApplicationArea = All;
                }
                field("Test Object"; Rec."Test Object")
                {
                    ApplicationArea = All;
                }
                field("Serial Number"; Rec."Serial Number")
                {
                    ApplicationArea = All;
                }
                field("Inspection Date"; Rec."Inspection Date")
                {
                    ApplicationArea = All;
                }
                field("Inspection Passed"; Rec."Inspection Passed")
                {
                    ApplicationArea = All;
                }
                field("Processing Status"; Rec."Processing Status")
                {
                    ApplicationArea = All;
                    StyleExpr = StatusStyle;
                }
                field(Department; Rec.Department)
                {
                    ApplicationArea = All;
                }
                field("Device Manufacturer"; Rec."Device Manufacturer")
                {
                    ApplicationArea = All;
                }
                field("Test Type"; Rec."Test Type")
                {
                    ApplicationArea = All;
                    TableRelation = "HISEquipment Test Type".Code;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Process)
            {
                ApplicationArea = All;
                Caption = 'Process';
                Image = Process;

                trigger OnAction()
                var
                    InspectionProcessor: Codeunit HISInspectionProcessor;
                begin
                    InspectionProcessor.ProcessInspections();
                    CurrPage.Update(false);
                end;
            }
            action(ProcessSelected)
            {
                ApplicationArea = All;
                Caption = 'Process Selected';
                Image = PostDocument;

                trigger OnAction()
                var
                    InspectionProcessor: Codeunit HISInspectionProcessor;
                    Result: Integer;
                begin
                    Result := InspectionProcessor.ProcessSingleInspectionPublic(Rec);
                    InspectionProcessor.UpdateInspectionStatusPublic(Rec, Result);
                    CurrPage.Update(false);
                    case Result of
                        1:
                            Message('Inspection processed successfully.');
                        2:
                            Message('Test entry not found.');
                        3:
                            Message('Equipment not found.');
                        4:
                            Message('Test entry already passed.');
                    end;
                end;
            }
            action(AssignTestType)
            {
                ApplicationArea = All;
                Caption = 'Assign Test Type to Equipment';
                Image = Allocate;

                trigger OnAction()
                var
                    Equipment: Record HISEquipment;
                    EquipmentCheckEntry: Record "HISEquipment Check Entry";
                    EquipmentTestType: Record "HISEquipment Test Type";
                    EquipmentTestTypePage: Page "HISEquipment Test Types";
                begin
                    if not Equipment.Get(Rec."Equipment No.") then
                        Error('Equipment %1 not found.', Rec."Equipment No.");

                    EquipmentTestTypePage.LookupMode(true);
                    if EquipmentTestTypePage.RunModal() = Action::LookupOK then begin
                        EquipmentTestTypePage.GetRecord(EquipmentTestType);
                        Rec."Test Type" := EquipmentTestType.Code;
                        Rec.Modify();

                        EquipmentCheckEntry.SetRange("Equipment No.", Rec."Equipment No.");
                        EquipmentCheckEntry.SetRange("Test Type", Rec."Test Type");
                        if not EquipmentCheckEntry.IsEmpty then
                            Error('Test Type %1 already assigned to Equipment %2.', Rec."Test Type", Rec."Equipment No.");

                        EquipmentCheckEntry.Init();
                        EquipmentCheckEntry."Equipment No." := Rec."Equipment No.";
                        EquipmentCheckEntry."Entry Type" := EquipmentCheckEntry."Entry Type"::Test;
                        EquipmentCheckEntry."Entry Date" := Today;
                        EquipmentCheckEntry."Test Type" := Rec."Test Type";
                        EquipmentCheckEntry.Date := Rec."Inspection Date";
                        EquipmentCheckEntry.Open := true;
                        EquipmentCheckEntry."Internal Test" := EquipmentTestType."Internal Test";
                        EquipmentCheckEntry."Test Responsibility" := EquipmentTestType."Test Responsibility";
                        if EquipmentCheckEntry."Test Responsibility" = '' then
                            EquipmentCheckEntry."Test Responsibility" := Equipment."Test Responsibility";
                        EquipmentCheckEntry.Insert(true);
                        if Rec."Inspection Date" <> 0D then begin
                            EquipmentCheckEntry.Validate(Date, Rec."Inspection Date");
                            EquipmentCheckEntry.Modify();
                        end;

                        Message('Test Type %1 assigned to Equipment %2.', Rec."Test Type", Rec."Equipment No.");
                    end;
                end;
            }
            action("DeleteAll")
            {
                ApplicationArea = All;
                Caption = 'Delete All';
                Image = Delete;

                trigger OnAction()
                var
                    Inspection: Record HISInspection;
                begin
                    if Confirm('Do you want to delete all inspection records?', false) then begin
                        Inspection.DeleteAll();
                        Message('All inspection records deleted.');
                        CurrPage.Update(false);
                    end;
                end;
            }
        }
        area(Navigation)
        {
            action(ShowEquipmentCard)
            {
                ApplicationArea = All;
                Caption = 'Equipment Card';
                Image = Card;

                trigger OnAction()
                var
                    Equipment: Record HISEquipment;
                begin
                    if Equipment.Get(Rec."Equipment No.") then
                        Page.Run(Page::"HISEquipment Card", Equipment);
                end;
            }
            action(ShowCheckEntries)
            {
                ApplicationArea = All;
                Caption = 'Check Entries';
                Image = Entries;

                trigger OnAction()
                var
                    EquipmentCheckEntry: Record "HISEquipment Check Entry";
                begin
                    EquipmentCheckEntry.SetRange("Equipment No.", Rec."Equipment No.");
                    Page.Run(Page::"HISEquipment Entry List", EquipmentCheckEntry);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(Process_Promoted; Process) { }
                actionref(ProcessSelected_Promoted; ProcessSelected) { }
                actionref(AssignTestType_Promoted; AssignTestType) { }
                actionref(DeleteAll_Promoted; DeleteAll) { }
                actionref(ShowEquipmentCard_Promoted; ShowEquipmentCard) { }
                actionref(ShowCheckEntries_Promoted; ShowCheckEntries) { }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetStatusStyle();
    end;

    local procedure SetStatusStyle()
    begin
        case Rec."Processing Status" of
            Rec."Processing Status"::Processed:
                StatusStyle := 'Favorable';
            Rec."Processing Status"::"Equipment Not Found",
            Rec."Processing Status"::"Test Entry Not Found":
                StatusStyle := 'Unfavorable';
            else
                StatusStyle := 'Standard';
        end;
    end;

    var
        StatusStyle: Text;
}
