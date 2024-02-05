#pragma implicitwith disable
pageextension 50069 HISpageextension50069 extends "Job Journal"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-26  stw     Tel          Show Name/Description
    //                                      Add Description 2
    //                         940          Insert new Page Action "CSVImport"
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS015  2019-11-04  DAKO    100045440    Assist Edit Field "No." opens filtered View for Items
    //                                              New Action HISCodeunit BOM-Explode Job Journal
    layout
    {


        //Unsupported feature: Code Insertion on ""No."(Control 10)".

        //trigger OnAssistEdit()
        //var
        //Item: Record Item;
        //ItemList: Page "Item List";
        //begin
        /*
        // START HIS015.DAKO
        if Type <> Type::Item then
          exit;
        if "Location Code" <> '' then
          Item.SetFilter("Location Filter","Location Code");
        Item.CalcFields(Inventory);
        Item.SetFilter(Inventory,'>%1',0);
        if not Item.FindFirst then
          Message(C_HIS_NoInventoryMsg,"Location Code");
        ItemList.SetTableView(Item);
        if ItemList.RunModal = ACTION::LookupOK then begin
          ItemList.GetRecord(Item);
          Validate("No.",Item."No.");
        end;
        // STOP HIS015.DAKO
        */
        //end;
        addafter("No.")
        {
            field(HISGetObjectName; Rec.GetObjectName)
            {
                Caption = 'Name/Description';
                Description = 'KVS New';
                ApplicationArea = All;
            }
        }
        addafter(Description)
        {
            field("HISDescription 2"; Rec."Description 2")
            {
                Description = 'KVS NEw';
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
                Caption = 'E&xplode BOM';
                Image = ExplodeBOM;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Codeunit "HISBOM-Explode Job Journal";
                ApplicationArea = All;
            }
        }
        addafter(SuggestLinesFromTimeSheets)
        {
            action(HISCSVImport)
            {
                Caption = 'CSV Import';
                Image = Import;
                ApplicationArea = All;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;

                trigger OnAction()
                var
                    OPPCSVPortLoc: Record "OPP CSV Port";
                begin
                    // START KVS001.stw
                    OPPCSVPortLoc.SetRange("Table Caption", Rec.TableCaption);
                    PAGE.Run(PAGE::"OPP CSV Port List", OPPCSVPortLoc);
                    // STOP KVS001.stw
                end;
            }
        }
    }

    var
        C_HIS_NoInventoryMsg: Label 'Location %1 has no inventory.';
}

#pragma implicitwith restore

