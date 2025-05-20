page 50114 "HISEquipment Missing Resources"
{
    ApplicationArea = All;
    Caption = 'Equipment missing Occ. Safety';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = Resource;
    SourceTableTemporary = true;
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                field("No."; Rec."No.") { }
                field(Type; Rec.Type) { }
                field(Name; Rec.Name) { }
                field("Job Title"; Rec."Job Title") { }
                field("Employment Date"; Rec."Employment Date") { }
                field("Vendor No."; Rec."Vendor No.") { }
                field(Blocked; Rec.Blocked) { }
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action(CreateEquipment)
            {
                Caption = 'Create Equipment';
                Image = CreateForm;

                trigger OnAction()
                var
                    Equipment: Record HISEquipment;
                    Resource: Record Resource;
                    i: Integer;
                begin
                    CurrPage.SetSelectionFilter(Resource);
                    if Resource.FindSet() then
                        repeat
                            Equipment.Init();
                            Equipment.Type := Equipment.Type::"Occupational Safety";
                            Equipment.Validate("No.", Resource."No.");
                            Equipment."Equipment No." := '';
                            Equipment.Insert(true);
                            i += 1;
                            Rec.Get(Resource."No.");
                            Rec.Delete();
                        until Resource.Next() = 0;
                    Message(Text001, i);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Category_Process';
                actionref(CreateEquipment_Promoted; CreateEquipment) { }
            }
        }
    }

    trigger OnOpenPage()
    begin
        SearchMissingResources();
    end;

    var
        Text001: Label '%1 Equipment Cards created.';

    local procedure SearchMissingResources()
    var
        Equipment: Record HISEquipment;
        Resource: Record Resource;
    begin
        Rec.DeleteAll();
        Resource.SetRange(Blocked, false);
        Resource.SetFilter("Resource Group No.", '<>%1', '');
        if Resource.FindSet() then
            repeat
                Equipment.SetRange(Type, Equipment.Type::"Occupational Safety");
                Equipment.SetRange("No.", Resource."No.");
                if Equipment.IsEmpty then begin
                    Rec.Init();
                    Rec.TransferFields(Resource);
                    Rec.Insert();
                end;
            until Resource.Next() = 0;
    end;
}
