pageextension 50312 HISpageextension50312 extends "CRK Part Account Lines List"
{
    layout
    {
        addafter("Total Amount (LCY)")
        {
            field("HISVAT %"; "VAT %")
            {
                ApplicationArea = All;
            }
        }
    }
    actions
    {

        addfirst(processing)
        {
            action(HISCustomerGifts)
            {
                ApplicationArea = All;
                Caption = 'Entertainment / Gifts';
                Enabled = EntertainmentEnabled;
                Image = DepositSlip;
                Promoted = true;
                PromotedCategory = Process;
            }
        }
    }

    var
        lPageManagement: Codeunit "CRK Page Management";
        lAccountNo: Code[20];

    var
        PartAccountLineHooks: Codeunit "CRK Part Account Line Hooks";
        EntertainmentEnabled: Boolean;


        //Unsupported feature: Code Insertion on "OnAfterGetRecord".

        //trigger OnAfterGetRecord()
        //var
        //lVoucherType: Record "CRK Voucher Type";
        //begin
        /*
        CalcFields(HasEntertainmentEntry);
        EntertainmentEnabled := lVoucherType.VoucherTypeIsEntertainment(Rec."Voucher Type");
        */
        //end;


        //Unsupported feature: Code Insertion (VariableCollection) on "OnOpenPage".

        //trigger (Variable: lPageManagement)()
        //Parameters and return type have not been exported.
        //begin
        /*
        */
        //end;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //Returncode Warranty
        //1 no filter
        //2 Employee
        // 3 Calculate warranty employee
        // 4 calculate warranty group

        FilterGroup(2);
        case TEEmployee.AuthorizationAccAndEntry(Employee2,"Account Group Filter") of
           2: SetRange("Employee No.",Employee2);
           3: SetRange("Employee Authorization",true);
           4: SetRange("Group Authorization",true);
        end;
        SetFilter("Account Group Filter","Account Group Filter");
        FilterGroup(0);
        CalcFields("Group Authorization");
        CalcFields("Employee Authorization");
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        //Filter aus Standard-Drilldown eines kalkulierten Feldes in Filtergruppe 2 "verschieben" damit ihn niemand auflösen kann...
        lAccountNo := GetFilter("Account No.");
        SetRange("Account No.");
        FilterGroup(2);
        SetRange("Account No.",lAccountNo);
        FilterGroup(0);

        lPageManagement.SetRecordFilterForPartAccountLine(lAccountNo,Rec);
        */
        //end;
}

