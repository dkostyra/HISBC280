pageextension 50303 HISpageextension50303 extends "CRK Entry Staff Car"
{
    Caption = 'TE-Entry Staff Car';
    PromotedActionCategories = 'New,Process,Report,Staff car';
    layout
    {
        modify("Account No.")
        {
            ApplicationArea = ALL;
        }
        modify("Travel No.")
        {
            ApplicationArea = ALL;
        }
        modify("Kilometers Balanced")
        {
            ApplicationArea = ALL;
        }
        modify("Voucher Type Driving")
        {
            ApplicationArea = ALL;
        }
        modify("Tachometer Departure")
        {
            ApplicationArea = ALL;
        }
        modify("Tachometer Arrival")
        {
            ApplicationArea = ALL;
        }
        modify("TEVouchType.Description")
        {
            ApplicationArea = ALL;
        }
        modify("Drive Type")
        {
            ApplicationArea = ALL;
        }
        modify("Staff Car KM")
        {
            ApplicationArea = ALL;
        }

        //Unsupported feature: Property Deletion (ToolTipML) on ""Account No."(Control 2)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Travel No."(Control 4)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Kilometers Balanced"(Control 18)".


        //Unsupported feature: Code Insertion on ""Voucher Type Driving"(Control 20)".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //begin
        /*
        Rec.VouchTypeDrivingChangedMan := true;
        CurrPage.SaveRecord();
        */
        //end;

        //Unsupported feature: Property Deletion (ToolTipML) on ""Voucher Type Driving"(Control 20)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Tachometer Departure"(Control 6)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Tachometer Arrival"(Control 8)".

        modify("TEVouchType.Description")
        {
            Visible = false;
        }

        //Unsupported feature: Property Deletion (ToolTipML) on ""TEVouchType.Description"(Control 12)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Drive Type"(Control 16)".



        //Unsupported feature: Code Insertion on ""Staff Car KM"(Control 14)".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //begin
        /*
        if "Staff Car KM" then
          CalcMileage();
        */
        //end;

        //Unsupported feature: Property Deletion (ToolTipML) on ""Staff Car KM"(Control 14)".

        addafter("Tachometer Arrival")
        {
            field(HISKilometers; Kilometers)
            {
                ApplicationArea = ALL;
                Editable = false;
            }
        }
        addafter("TEVouchType.Description")
        {
            field("TEVouchType.""Charge Tachometer"""; TEVouchType."Charge Tachometer")
            {
                ApplicationArea = ALL;
                Caption = 'Charge Tachometer';
                Editable = false;
            }
        }
    }
    actions
    {
        modify("Staff Car &assign")
        {
            Promoted = true;
            PromotedIsBig = true;
            PromotedCategory = Category4;
            PromotedOnly = true;
        }
        modify("Staff Car &delete")
        {
            Promoted = true;
            PromotedIsBig = true;
            PromotedCategory = Category4;
            PromotedOnly = true;
        }

        //Unsupported feature: Property Deletion (ToolTipML) on ""&Staff Car"(Action 1113400000)".



        //Unsupported feature: Code Modification on ""Staff Car &assign"(Action 1113400001).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        TEVouchType.SetFilter(TEVouchType.Category,'%1',TEVouchType.Category::"Staff Car");
        TEVouchType.CalcFields(TEVouchType."Staff Car in Use");
        TEVouchType.SetRange("Staff Car in Use",false);
        if PAGE.RunModal(5050286,TEVouchType) = ACTION::LookupOK then begin
          "Staff Car" := TEVouchType."No.";
          Validate("Staff Car");
          CurrPage.Update;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        LocalAssignStaffCar();
        */
        //end;

        //Unsupported feature: Property Deletion (ToolTipML) on ""Staff Car &assign"(Action 1113400001)".



        //Unsupported feature: Code Modification on ""Staff Car &delete"(Action 1113400002).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        "Staff Car" := '';
        Validate("Staff Car");
        TEVouchType.Init;
        CurrPage.Update;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        RemoveStaffCar();
        */
        //end;

        //Unsupported feature: Property Deletion (ToolTipML) on ""Staff Car &delete"(Action 1113400002)".

    }


    //Unsupported feature: Property Modification (Id) on "TEVouchType(Variable 1001)".

    //var
    //>>>> ORIGINAL VALUE:
    //TEVouchType : 1001;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //TEVouchType : 1113400000;
    //Variable type has not been exported.

    var
        StaffCarIsBlockedErr: Label 'Staff car "%1" is blocked';


        //Unsupported feature: Code Modification on "OnAfterGetRecord".

        //trigger OnAfterGetRecord()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        OnAfterGetCurrRecordF;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        CalcMileage();
        */
        //end;


        //Unsupported feature: Code Insertion on "OnOpenPage".

        //trigger OnOpenPage()
        //begin
        /*
        "Staff Car KM" := true;
        */
        //end;

    local procedure CalcMileage()
    begin
        if TEVouchType.Get("Staff Car") then;
        if "Tachometer Departure" = 0 then begin
            "Tachometer Departure" := TEVouchType.GetLastMileageStaffCar(Rec);
            "Tachometer Arrival" := "Tachometer Departure" + Kilometers;
        end;
        CurrPage.Update();
    end;

    local procedure LocalAssignStaffCar()
    var
        lStaffCarDescription: Text;
    begin
        //Funktion muss anders heißen als in der Table! Also nicht "AssignStaffCar".
        TEVouchType.FilterGroup(2);
        TEVouchType.SetRange(Category, TEVouchType.Category::"Staff Car");
        TEVouchType.SetRange("Staff Car in Use", false);
        TEVouchType.FilterGroup(0);
        if PAGE.RunModal(PAGE::"CRK Staff Car Assignment", TEVouchType) = ACTION::LookupOK then begin
            if TEVouchType.Blocked then begin
                lStaffCarDescription := TEVouchType.Description;
                Clear(TEVouchType);
                Error(StaffCarIsBlockedErr, lStaffCarDescription);
            end;
            "Staff Car" := TEVouchType."No.";
            VouchTypeDrivingChangedMan := false;
            Validate("Staff Car");
            "Tachometer Departure" := 0;  //erzwinge neue Tachostandberechnung
            CalcMileage();
        end else
            Clear(TEVouchType);
    end;

    local procedure RemoveStaffCar()
    begin
        "Staff Car" := '';
        VouchTypeDrivingChangedMan := false;
        Validate("Staff Car");
        TEVouchType.Init();
        CurrPage.Update();
    end;
}

