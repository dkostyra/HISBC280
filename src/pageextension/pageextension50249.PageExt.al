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
                ApplicationArea = All;
                Caption = 'No. Filter';
                Description = 'KVS New';

                trigger OnLookup(var Text: Text): Boolean
                var
                    GLAccountLoc: Record "G/L Account";
                    ItemLoc: Record Item;
                    ResourceLoc: Record Resource;
                begin
                    // START KVS001.stw
                    case Rec.Type of  //TypeFilter of
                        1:

                            if Page.RunModal(Page::"Resource List", ResourceLoc) = Action::LookupOK then
                                NumberFilter := Text + ResourceLoc."No.";
                        2:

                            if Page.RunModal(Page::"Item List", ItemLoc) = Action::LookupOK then
                                NumberFilter := Text + ItemLoc."No.";
                        3:

                            if Page.RunModal(Page::"G/L Account List", GLAccountLoc) = Action::LookupOK then
                                NumberFilter := Text + GLAccountLoc."No.";
                    end;
                    SetNumberFilter();
                    // STOP KVS001.stw
                end;

                trigger OnValidate()
                begin
                    // START KVS001.stw
                    SetNumberFilter();
                    // STOP KVS001.stw
                end;
            }
            field(HISQtyInUnpJobShptFilter; QtyInUnpJobShptFilter)
            {
                ApplicationArea = All;
                Caption = 'Qty. in unp. Job Shipment Filter';
                Description = 'KVS New';

                trigger OnValidate()
                begin
                    // START KVS001.stw
                    SetQtyInUnpJobShptFilter();
                    // STOP KVS001.stw
                end;
            }
            field(HISQtyInPostJobShptFilter; QtyInPostJobShptFilter)
            {
                ApplicationArea = All;
                Caption = 'Qty. in post. Job Shipment Filter';
                Description = 'KVS New';

                trigger OnValidate()
                begin
                    // START KVS001.stw
                    SetQtyInPostJobShptFilter();
                    // STOP KVS001.stw
                end;
            }
        }
        addafter(TotalCostLCY)
        {
            field("HISBudget Overhead Level 1 (LCY)"; Rec."HISBudgetOverheadLevel 1 (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISBudget Overhead Level 2 (LCY)"; Rec."HISBudgetOverheadLevel 2 (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISBudget Administr. Oh. (LCY)"; Rec."HISBudget Administr. Oh. (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISBudget Sales Overhead (LCY)"; Rec."HISBudget Sales Overhead (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISBudget Risk Overhead (LCY)"; Rec."HISBudget Risk Overhead (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISBudget Interest Overhead (LCY)"; Rec."HISBudgetInterestOverhead(LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISBudget Total Cost w. Oh. (LCY)"; Rec."HISBudgetTotalCost w Oh (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISUsg. Overhead Level 1 (LCY)"; Rec."HISUsg. Overhead Level 1 (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISUsg. Overhead Level 2 (LCY)"; Rec."HISUsg. Overhead Level 2 (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISUsgAdministrationOh(LCY)"; Rec."HISUsgAdministration Oh (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISUsg. Sales Overhead (LCY)"; Rec."HISUsg. Sales Overhead (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISUsg. Risk Overhead (LCY)"; Rec."HISUsg. Risk Overhead (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISUsgInterestOverhead(LCY)"; Rec."HISUsgInterest Overhead (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISUsgTotalCostwithOh(LCY)"; Rec."HISUsgTotalCost with Oh. (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
        }
        addafter(TotalPriceLCY)
        {
            field("HISEffort Type Code"; Rec."HISEffort Type Code")
            {
                ApplicationArea = All;
                Description = 'KVS New';
                Visible = false;
            }
        }
    }

    var
        NumberFilter: Text;
        QtyInPostJobShptFilter: Text[30];
        QtyInUnpJobShptFilter: Text[30];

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
        CurrPage.Update();
        // stop kvs003.nu
    end;

    local procedure SetQtyInUnpJobShptFilter()
    begin
        // start kvs004.nu
        Rec.SetFilter("Qty. in unp. Job Shipment (B)", QtyInUnpJobShptFilter);
        CurrPage.Update();
        // stop kvs004.nu
    end;

    local procedure SetQtyInPostJobShptFilter()
    begin
        // start kvs004.nu
        Rec.SetFilter("Qty. in post. Job Shipment (B)", QtyInPostJobShptFilter);
        CurrPage.Update();
        // stop kvs004.nu
    end;
}

#pragma implicitwith restore
