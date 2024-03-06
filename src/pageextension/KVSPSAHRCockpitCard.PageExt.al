#pragma implicitwith disable
pageextension 50238 "HISKVSPSAHR Cockpit Card" extends "KVSPSAHR Cockpit Card"
{
    // #1..18
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-25  stw     59           Effort Type Inserted
    //                         131          Set editable for fields wich are filled by SAP Interface
    //                         529          New Fields:
    //                                       "Create aWF Employee"
    //                                       "aWF Employee No."
    //                                       Global Variable added:
    //                                       - ShowAFWFields
    //                                       Code added in: OnInit, OnOpenPage
    //                         906         new Field "Company Location Code" added
    //
    // -----------------------------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // -----------------------------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // -----------------------------------------------------------------------------------
    // 001 HIS011  2019-10-02  DAKO    100045050    Personalcockpit - Finish Entry of Vendor after Data transmission.
    //                                               New Field "Vendor Background Release"
    // 002 HIS240  2021-04-22  DAKO    100061265    New Field "Employee Type"
    // 003 HIS     2022-11-17  DAKO                 New Fields <Administration Project No.>,<E-Mail Purchaser/Salespers.>
    layout
    {
        // modify("User ID")
        // {
        //     Description = 'KVS EditUSERID as editable Condition';
        //     Editable = EditUSERID;
        // }
        // modify(Sex)
        // {
        //     Description = 'KVS EditSAPFields as Condition';
        //     Editable = EditSAPFields;
        // }
        // modify("First Name")
        // {
        //     Description = 'KVS EditSAPFields as Condition';
        //     Editable = EditSAPFields;
        // }
        // modify("Last Name")
        // {
        //     Description = 'KVS EditSAPFields as Condition';
        //     Editable = EditSAPFields;
        // }
        // modify(Address)
        // {
        //     Description = 'KVS EditSAPFields as Condition';
        //     Editable = EditSAPFields;
        // }
        // modify("Post Code")
        // {
        //     Description = 'KVS EditSAPFields as Condition';
        //     Editable = EditSAPFields;
        // }
        // modify(City)
        // {
        //     Description = 'KVS EditSAPFields as Condition';
        //     Editable = EditSAPFields;
        // }
        // modify(County)
        // {
        //     Description = 'KVS EditSAPFields as Condition';
        //     Editable = EditSAPFields;
        // }
        // modify("Country/Region Code")
        // {
        //     Description = 'KVS EditSAPFields as Condition';
        //     Editable = EditSAPFields;
        // }
        // modify("Employment Date")
        // {
        //     Description = 'KVS EditSAPFields as Condition';
        //     Editable = EditSAPFields;
        // }
        // modify("ShortcutDimCode[1]")
        // {
        //     Description = 'KVS EditSAPFields as Condition';
        //     Editable = EditSAPFields;
        // }

        //Unsupported feature: Code Modification on ""Employee No."(Control 5025870).OnAssistEdit".

        //trigger "(Control 5025870)()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if AssistEdit(xRec) then
          CurrPage.Update;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if AssistEdit(xRec) then
          CurrPage.Update;
        // START KVS001.stw
        CheckSAPInterfaceActive;
        // STOP KVS001.stw
        */
        //end;
        addafter(Type)
        {
            field("HISEmployee Type"; Rec."HISEmployee Type")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
        addafter("E-Mail Business")
        {
            field("HISE-Mail Purchaser/Salespers."; Rec."HISE-Mail Purchaser/Salespers.")
            {
                ApplicationArea = All;
            }
        }
        addafter("Grounds for Term. Code")
        {
            field("HISCompany Location Code"; Rec."HISCompany Location Code")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISAdministration Project No."; Rec."HISAdministration Project No.")
            {
                ApplicationArea = All;

                trigger OnValidate()
                begin
                    CurrPage.Update();
                end;
            }
        }
        addafter("Create Resource")
        {
            field("HISVendor Background Release"; Rec."HISVendor Background Release")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
        addafter("Resource No.")
        {
            field("HISCreate aWF Employee"; Rec."HISCreate aWF Employee")
            {
                ApplicationArea = All;
                Description = 'KVS NEw';
                Visible = ShowAWFFields;
            }
            field("HISaWF Employee No."; Rec."HISaWF Employee No.")
            {
                ApplicationArea = All;
                Description = 'KVS New';
                Visible = ShowAWFFields;
            }
        }
        addafter(Blocked)
        {
            field("HISEffort Type Code"; Rec."HISEffort Type Code")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
        }
        // addfirst(factboxes)
        // {
        //     part(Control50009; "HISHR Cockpit FactBox")
        //     {
        //         SubPageLink = "Employee No." = FIELD("Employee No.");
        //     }
        // }
    }
    actions
    {
        //Unsupported feature: Code Modification on ""Create Data"(Action 5025865).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        InitExistingEmployee;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        InitExistingEmployee;
        // HIS.DAKO++
        CurrPage.Update(true);
        // HIS.DAKO--
        */
        //end;
    }

    var

        EditSAPFields: Boolean;

        EditUserID: Boolean;

        ShowAWFFields: Boolean;

    //Unsupported feature: Code Modification on "OnInit".

    //trigger OnInit()
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    ShowTEFields := true;
    ShowTVFields := true;
    EditableInNewOnly := true;
    EditableInUpdateOnly := true;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..4

    // START KVS001.stw
    ShowAWFFields := true;
    // Stop KVS001.LUDU
    */
    //end;

    //Unsupported feature: Code Insertion on "OnNewRecord".

    //trigger OnNewRecord(BelowxRec: Boolean)
    //begin
    /*
    // HIS240.DAKO++
    if Confirm(C_HIS_CreateExternalUserQst) then
      "Employee Type" := "Employee Type"::External;
    // HIS240.DAKO--
    */
    //end;

    //Unsupported feature: Code Modification on "OnOpenPage".

    //trigger OnOpenPage()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    HRSetupLoc.Get;
    ShowTEFields := HRSetupLoc."Use Comsol TP";
    ShowTVFields := HRSetupLoc."Use Tempvision";
    #4..6

    ResPricesMand := CreateHRSetup."Res. Prices Mandatory";
    //stop psa005.mr
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..9

    // START KVS001.stw
    CheckSAPInterfaceActive;
    ShowAWFFields := HRSetupLoc."HISUse Agiles Workflow";
    // STOP KVS001.stw
    */
    //end;

    local procedure _KVSF_()
    begin
    end;

    local procedure CheckSAPInterfaceActive()
    var
        SAPInterfaceSetupLoc: Record "HISSAP Interface Setup";
    begin
        // START KVS001.stw
        SAPInterfaceSetupLoc.Get();
        if SAPInterfaceSetupLoc."SAP Interface active" then begin
            EditSAPFields := false;
            EditUserID := Rec.Type = Rec.Type::New;
        end else
            EditSAPFields := true;
        CurrPage.Update(true);
        // STOP KVS001.stw
    end;
}

#pragma implicitwith restore
