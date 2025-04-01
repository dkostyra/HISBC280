pageextension 50069 "HISJob Journal" extends "Job Journal"
{
    layout
    {
        modify("No.")
        {
            trigger OnAssistEdit()
            var
                Item: Record Item;
                ItemList: Page "Item List";
            begin

                // START HIS015.DAKO
                if Rec.Type <> Rec.Type::Item then
                    exit;
                if Rec."Location Code" <> '' then
                    Item.SetFilter("Location Filter", Rec."Location Code");
                Item.CalcFields(Inventory);
                Item.SetFilter(Inventory, '>%1', 0);
                if not Item.FindFirst() then
                    Message(HISNoInventoryMsg, Rec."Location Code");
                ItemList.SetTableView(Item);
                if ItemList.RunModal() = Action::LookupOK then begin
                    ItemList.GetRecord(Item);
                    Rec.Validate("No.", Item."No.");
                end;
            end;
        }
        modify("Location Code")
        {
            Visible = true;
        }
        addafter("No.")
        {
            field(HISGetObjectName; Rec.GetObjectName())
            {
                ApplicationArea = All;
                Caption = 'Name/Description';
            }
        }
        addafter(Description)
        {
            field("HISDescription 2"; Rec."Description 2")
            {
                ApplicationArea = All;
            }
        }
    }
    actions
    {
        addafter(ItemTrackingLines)
        {
            action("HISCodeunit BOM-Explode Job Journal")
            {
                ApplicationArea = All;
                Caption = 'Explode BOM';
                Image = ExplodeBOM;
                RunObject = codeunit "HISBOM-Explode Job Journal";
            }
        }
        addafter(SuggestLinesFromTimeSheets)
        {
            action(HISCSVImport)
            {
                ApplicationArea = All;
                Caption = 'CSV Import';
                Image = Import;

                trigger OnAction()
                var
                    OPPCSVPortLoc: Record "OPP CSV Port";
                begin
                    OPPCSVPortLoc.SetRange("Table Caption", Rec.TableCaption);
                    Page.Run(Page::"OPP CSV Port List", OPPCSVPortLoc);
                end;
            }
        }
        addlast(Category_Process)
        {
            actionref("HISCodeunit BOM-Explode Job Journal_Promoted"; "HISCodeunit BOM-Explode Job Journal")
            {
            }
            actionref(HISCSVImport_Promoted; HISCSVImport)
            {
            }
        }
    }
    var
        HISNoInventoryMsg: Label 'Location %1 has no inventory.';
}
