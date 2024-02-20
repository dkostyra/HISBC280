#pragma implicitwith disable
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

    layout
    {
        area(Content)
        {
            repeater(Group)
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
            action("Create Equipment")
            {
                Caption = 'Create Equipment';
                Image = CreateForm;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                var
                    rEq: Record HISEquipment;
                    rRes: Record Resource;
                    i: Integer;
                begin
                    CurrPage.SetSelectionFilter(rRes);
                    if rRes.FindSet() then
                        repeat
                            rEq.Init();
                            rEq.Type := rEq.Type::"Occupational Safety";
                            rEq.Validate("No.", rRes."No.");
                            rEq."Equipment No." := '';
                            rEq.Insert(true);
                            i += 1;
                            Rec.Get(rRes."No.");
                            Rec.Delete();
                        until rRes.Next() = 0;
                    Message(Text001, i);
                end;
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
        rEq: Record HISEquipment;
        rRes: Record Resource;
    begin
        Rec.DeleteAll();
        rRes.SetRange(Blocked, false);
        rRes.SetFilter("Resource Group No.", '<>%1', '');
        if rRes.FindSet() then
            repeat
                rEq.SetRange(Type, rEq.Type::"Occupational Safety");
                rEq.SetRange("No.", rRes."No.");
                if not rEq.FindFirst() then begin
                    Rec.Init();
                    Rec.TransferFields(rRes);
                    Rec.Insert();
                end;
            until rRes.Next() = 0;
    end;
}

#pragma implicitwith restore
