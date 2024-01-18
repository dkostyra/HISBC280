page 50114 "HISEquipment Missing Resources"
{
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
        area(content)
        {
            repeater(Group)
            {
                field("No."; "No.")
                {
                }
                field(Type; Type)
                {
                }
                field(Name; Name)
                {
                }
                field("Job Title"; "Job Title")
                {
                }
                field("Employment Date"; "Employment Date")
                {
                }
                field("Vendor No."; "Vendor No.")
                {
                }
                field(Blocked; Blocked)
                {
                }
            }
        }
    }

    actions
    {
        area(creation)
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
                    rRes: Record Resource;
                    rEq: Record Equipment;
                    i: Integer;
                begin
                    CurrPage.SetSelectionFilter(rRes);
                    if rRes.FindSet then
                        repeat
                            rEq.Init;
                            rEq.Type := rEq.Type::"Occupational safety";
                            rEq.Validate("No.", rRes."No.");
                            rEq."Equipment No." := '';
                            rEq.Insert(true);
                            i += 1;
                            Get(rRes."No.");
                            Delete;
                        until rRes.Next = 0;
                    Message(Text001, i);
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        SearchMissingResources;
    end;

    var
        Text001: Label '%1 Equipment Cards created.';

    local procedure SearchMissingResources()
    var
        rEq: Record Equipment;
        rRes: Record Resource;
    begin
        DeleteAll;
        rRes.SetRange(Blocked, false);
        rRes.SetFilter("Resource Group No.", '<>%1', '');
        if rRes.FindSet then
            repeat
                rEq.SetRange(Type, rEq.Type::"Occupational safety");
                rEq.SetRange("No.", rRes."No.");
                if not rEq.FindFirst then begin
                    Init;
                    TransferFields(rRes);
                    Insert;
                end;
            until rRes.Next = 0;
    end;
}

