#pragma implicitwith disable
pageextension 50249 HISpageextension50249 extends KVSPSACreateJobShipmentFromPSP
{
    // #1..36
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-25  stw     51           New Field Effort Type
    //                         54           Add New Fields for Addition
    //                         932          Set TypeFilter=0 and insert NumberFilter
    //                         1045         Insert QtyInUnpJobShptFilter, QtyInPostJobShptFilter
    Description = 'KVS SaveValues Yes';

    //Unsupported feature: Property Insertion (SaveValues) on ""Create Job Shipment from PSP"(Page 5026229)".

    layout
    {
        addafter(TypeFilterCtrl)
        {
            field(HISNumberFilter; NumberFilter)
            {
                Caption = 'No. Filter';
                Description = 'KVS New';

                trigger OnLookup(var Text: Text): Boolean
                var
                    _KVSLoc_: Boolean;
                    ResourceLoc: Record Resource;
                    ItemLoc: Record Item;
                    GLAccountLoc: Record "G/L Account";
                begin
                    // START KVS001.stw
                    case rec.type of  //TypeFilter of
                        1:
                            begin
                                if PAGE.RunModal(PAGE::"Resource List", ResourceLoc) = ACTION::LookupOK then
                                    NumberFilter := Text + ResourceLoc."No.";
                            end;
                        2:
                            begin
                                if PAGE.RunModal(PAGE::"Item List", ItemLoc) = ACTION::LookupOK then
                                    NumberFilter := Text + ItemLoc."No.";
                            end;
                        3:
                            begin
                                if PAGE.RunModal(PAGE::"G/L Account List", GLAccountLoc) = ACTION::LookupOK then
                                    NumberFilter := Text + GLAccountLoc."No.";
                            end;
                    end;
                    SetNumberFilter;
                    // STOP KVS001.stw
                end;

                trigger OnValidate()
                begin
                    // START KVS001.stw
                    SetNumberFilter;
                    // STOP KVS001.stw
                end;
            }
            field(HISQtyInUnpJobShptFilter; QtyInUnpJobShptFilter)
            {
                Caption = 'Qty. in unp. Job Shipment Filter';
                Description = 'KVS New';

                trigger OnValidate()
                begin
                    // START KVS001.stw
                    SetQtyInUnpJobShptFilter;
                    // STOP KVS001.stw
                end;
            }
            field(HISQtyInPostJobShptFilter; QtyInPostJobShptFilter)
            {
                Caption = 'Qty. in post. Job Shipment Filter';
                Description = 'KVS New';

                trigger OnValidate()
                begin
                    // START KVS001.stw
                    SetQtyInPostJobShptFilter;
                    // STOP KVS001.stw
                end;
            }
        }
        addafter(TotalCostLCY)
        {
            field("HISBudget Overhead Level 1 (LCY)"; Rec."HISBudgetOverheadLevel 1 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Overhead Level 2 (LCY)"; Rec."HISBudgetOverheadLevel 2 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Administr. Oh. (LCY)"; Rec."HISBudget Administr. Oh. (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Sales Overhead (LCY)"; Rec."HISBudget Sales Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Risk Overhead (LCY)"; Rec."HISBudget Risk Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Interest Overhead (LCY)"; Rec."HISBudgetInterestOverhead(LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Total Cost w. Oh. (LCY)"; Rec."HISBudgetTotalCost w Oh (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Overhead Level 1 (LCY)"; Rec."HISUsg. Overhead Level 1 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Overhead Level 2 (LCY)"; Rec."HISUsg. Overhead Level 2 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Administration Oh. (LCY)"; Rec."HISUsgAdministration Oh (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Sales Overhead (LCY)"; Rec."HISUsg. Sales Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Risk Overhead (LCY)"; Rec."HISUsg. Risk Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Interest Overhead (LCY)"; Rec."HISUsgInterest Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Total Cost with Oh. (LCY)"; Rec."HISUsgTotalCost with Oh. (LCY)")
            {
                Description = 'KVS New';
            }
        }
        addafter(TotalPriceLCY)
        {
            field("HISEffort Type Code"; Rec."HISEffort Type Code")
            {
                Description = 'KVS New';
                Visible = false;
            }
        }
    }

    var
        _KVS_: Boolean;
        NumberFilter: Text;
        QtyInUnpJobShptFilter: Text[30];
        QtyInPostJobShptFilter: Text[30];


    //Unsupported feature: Code Modification on "OnOpenPage".

    //trigger OnOpenPage()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    ModifyAll("Transfer to Job Shipment",false);
    TypeFilter := 2;
    TypeFilter2 := TypeFilter -1;
    SetFilter(Type,'%1',TypeFilter2);

    // start psa04.ms
    if DifferentCaption then
      CurrPage.Caption(CaptionText);
    // stop psa04.ms
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    ModifyAll("Transfer to Job Shipment",false);

    // START KVS001.stw
    // TypeFilter := 2;
    // TypeFilter2 := TypeFilter -1;
    // SETFILTER(Type,'%1',TypeFilter2);
    TypeFilter := 0;
    TypeFilter2 := 0;
    NumberFilter := '';
    // STOP KVS001.stw
    #5..9

    // START KVS001.stw
    SetQtyInUnpJobShptFilter;
    SetQtyInPostJobShptFilter;
    // STOP KVS001.stw
    */
    //end;

    local procedure _KVSF_()
    begin
    end;

    local procedure SetNumberFilter()
    begin
        // start kvs003.nu
        Rec.SetFilter("No.", NumberFilter);
        CurrPage.Update;
        // stop kvs003.nu
    end;

    local procedure SetQtyInUnpJobShptFilter()
    begin
        // start kvs004.nu
        Rec.SetFilter("Qty. in unp. Job Shipment (B)", QtyInUnpJobShptFilter);
        CurrPage.Update;
        // stop kvs004.nu
    end;

    local procedure SetQtyInPostJobShptFilter()
    begin
        // start kvs004.nu
        Rec.SetFilter("Qty. in post. Job Shipment (B)", QtyInPostJobShptFilter);
        CurrPage.Update;
        // stop kvs004.nu
    end;
}

#pragma implicitwith restore

