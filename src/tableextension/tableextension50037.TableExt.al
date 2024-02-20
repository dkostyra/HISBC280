tableextension 50037 HIStableextension50037 extends Resource
{
    // #1..57
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-05  stw     51           New Field Effort Type
    //                         54           Some Fields Editable No to allow only entry in direct unit cost
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS091  2020-06-18  DAKO    100056228    New Fields "HISRelease Limit Code", "HISRelease Limit Amount"
    // 002 HIS354  2021-11-04  DAKO    200060142    New Field "Blocked since"
    // 003 HIS     2022-11-07  DAKO                 New Fields
    //                                                         50500Agiles Substitute No.
    //                                                         50501Agiles Substitute Name
    //                                                         50502Responsibility Center
    //                                                         50503Resp. Center Name
    //                                                         50504User IDCode
    //                                                         50505Salesperson/Purchaser Code
    //                                                         50506User E-Mail
    //                                                         50507Job No.
    //                                                         50508Employee Job Title
    //                                                         50509 E-Mail Salesperson/Purchaser
    //
    // 004 HIS   2023-04-28  DAKO                  New Fields
    //                                                         Supervisor No.
    //                                                         Supervisor Name
    //                                                         Organizationally respons. Code
    //                                                         Organizationally respons. Name
    fields
    {
        modify(Address)
        {
            //Unsupported feature: Property Insertion (AccessByPermission) on "Address(Field 6)".

            Description = 'KVS: Add AccessByPermission';
        }
        modify("Address 2")
        {
            //Unsupported feature: Property Insertion (AccessByPermission) on ""Address 2"(Field 7)".

            Description = 'KVS: Add AccessByPermission';
        }
        modify(City)
        {
            //Unsupported feature: Property Insertion (AccessByPermission) on "City(Field 8)".

            Description = 'KVS: Add AccessByPermission';
        }
        modify("Contract Class")
        {
            //Unsupported feature: Property Insertion (AccessByPermission) on ""Contract Class"(Field 12)".

            Description = 'KVS: Add AccessByPermission';
        }
        modify(Education)
        {
            //Unsupported feature: Property Insertion (AccessByPermission) on "Education(Field 11)".

            Description = 'KVS: Add AccessByPermission';
        }
        modify("Employment Date")
        {
            //Unsupported feature: Property Insertion (AccessByPermission) on ""Employment Date"(Field 13)".

            Description = 'KVS: Add AccessByPermission';
        }
        modify(Image)
        {
            //Unsupported feature: Property Insertion (AccessByPermission) on "Image(Field 140)".

            Description = 'KVS: Add AccessByPermission';
        }
        modify("Indirect Cost %")
        {
            Description = 'KVS Editable no';

            //Unsupported feature: Property Insertion (Editable) on ""Indirect Cost %"(Field 20)".
        }
        modify("Job Title")
        {
            //Unsupported feature: Property Insertion (AccessByPermission) on ""Job Title"(Field 10)".

            Description = 'KVS: Add AccessByPermission';
        }
        // modify(Picture)
        // {
        //     //Unsupported feature: Property Insertion (AccessByPermission) on "Picture(Field 52)".

        //     Description = 'KVS: Add AccessByPermission';
        // }
        modify("Post Code")
        {
            //Unsupported feature: Property Insertion (AccessByPermission) on ""Post Code"(Field 53)".

            Description = 'KVS: Add AccessByPermission';
        }
        modify("Social Security No.")
        {
            //Unsupported feature: Property Insertion (AccessByPermission) on ""Social Security No."(Field 9)".

            Description = 'KVS: Add AccessByPermission';
        }
        modify("Unit Cost")
        {
            Description = 'KVS Editable no';

            //Unsupported feature: Property Insertion (Editable) on ""Unit Cost"(Field 21)".
        }

        //Unsupported feature: Code Modification on "Blocked(Field 38).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if not Blocked and "Privacy Blocked" then
          if GuiAllowed then
            if Confirm(ConfirmBlockedPrivacyBlockedQst) then
              "Privacy Blocked" := false
            else
              Error('')
          else
            Error(CanNotChangeBlockedDueToPrivacyBlockedErr);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..8

        // HIS354.DAKO++
        if Blocked then
          "Blocked Since" := WorkDate
        else
          "Blocked Since" := 0D;
        // HIS354.DAKO--
        */
        //end;
        field(50000; "HISRelease Limit Code"; Code[10])
        {
            Caption = 'Release Limit Code';
            DataClassification = CustomerContent;
            Description = 'HIS091.dako';
            TableRelation = "HISRelease Limit".Code;

            trigger OnValidate()
            var
                rReleaseLimit: Record "HISRelease Limit";
            begin
                // HIS091.dako++
                if rReleaseLimit.Get("HISRelease Limit Code") then
                    "HISRelease Limit Amount" := rReleaseLimit.Limit
                else
                    "HISRelease Limit Amount" := 0;
                // HIS091.dako--
            end;
        }
        field(50001; "HISRelease Limit Amount"; Decimal)
        {
            Caption = 'Release Limit Amount';
            DataClassification = CustomerContent;
            Description = 'HIS091.dako';
        }
        field(50002; "HISRetired Employee"; Boolean)
        {
            Caption = 'Retired Employee';
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                ApplyDeleteRessourceName: Report HISApplyDeleteRessourceName;
            begin
                // HOER46-89
                if "HISRetired Employee" then
                    ApplyDeleteRessourceName.DeleteRessourceName(Rec)
                else
                    ApplyDeleteRessourceName.ApplyRessourceName(Rec);
                // HOER46-89
            end;
        }
        field(50010; "HISBlocked Since"; Date)
        {
            Caption = 'Blocked Since';
            DataClassification = CustomerContent;
            Description = 'HIS354.dako';
        }
        field(50038; "HISSupervisor No."; Code[20])
        {
            Caption = 'Supervisor No.';
            DataClassification = CustomerContent;
        }
        field(50039; "HISSupervisor Name"; Text[100])
        {
            CalcFormula = lookup(Resource.Name where("No." = field("HISSupervisor No.")));
            Caption = 'Supervisor Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50040; HISOrganizationallyResponsCode; Code[20])
        {
            Caption = 'Organizationally respons. No.';
            DataClassification = CustomerContent;
        }
        field(50041; HISOrganizationallyResponsName; Text[100])
        {
            CalcFormula = lookup(Resource.Name where("No." = field(HISOrganizationallyResponsCode)));
            Caption = 'Organizationally respons. Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50500; "HISAgiles Substitute No."; Code[50])
        {
            Caption = 'Agiles Superior No.';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';
            TableRelation = "aWF - Employee".Code;
        }
        field(50501; "HISAgiles Substitute Name"; Text[90])
        {
            CalcFormula = lookup("aWF - Employee".Name where(Code = field("HISAgiles Substitute No.")));
            Caption = 'Agiles Substitute Name';
            Description = 'HIS.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50502; "HISResponsibility Center"; Code[10])
        {
            Caption = 'Responsibility Center';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';
            TableRelation = "Responsibility Center".Code;
        }
        field(50503; "HISResp. Center Name"; Text[50])
        {
            CalcFormula = lookup("Responsibility Center"."Name 2" where(Code = field("HISResponsibility Center")));
            Caption = 'Resp. Center Name';
            Description = 'HIS.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50504; "HISUser ID"; Code[50])
        {
            CalcFormula = lookup("User Setup"."User ID" where("KVSPSAResource No." = field("No.")));
            Caption = 'User ID';
            Description = 'HIS.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50505; "HISSalesperson/Purchaser Code"; Code[20])
        {
            CalcFormula = lookup("User Setup"."Salespers./Purch. Code" where("KVSPSAResource No." = field("No.")));
            Caption = 'Salesperson/Purchaser Code';
            Description = 'HIS.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50506; "HISUser E-Mail"; Text[100])
        {
            CalcFormula = lookup("User Setup"."E-Mail" where("KVSPSAResource No." = field("No.")));
            Caption = 'User E-Mail';
            Description = 'HIS.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50507; "HISJob No."; Code[20])
        {
            Caption = 'Job No.';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';
            FieldClass = Normal;
            TableRelation = Job."No.";
        }
        field(50508; "HISEmployee Job Title"; Text[30])
        {
            CalcFormula = lookup(Employee."Job Title" where("Resource No." = field("No.")));
            Caption = 'Employee Job Title';
            Description = 'HIS.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50509; "HISE-MailSalesperson/Purchaser"; Text[100])
        {
            CalcFormula = lookup("Salesperson/Purchaser"."E-Mail" where(Code = field("HISSalesperson/Purchaser Code")));
            Caption = 'E-Mail Salesperson/Purchaser';
            Description = 'HIS.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50610; "HISEffort Type Code"; Code[20])
        {
            Caption = 'Effort Type Code';
            DataClassification = CustomerContent;
            TableRelation = "HISEffort Type";
        }
    }

    //Unsupported feature: Property Deletion (Local) on "ExistUnprocessedTimeSheets(PROCEDURE 9)".

    //Unsupported feature: Code Modification on "ExistUnprocessedTimeSheets(PROCEDURE 9)".

    //procedure ExistUnprocessedTimeSheets();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    TimeSheetHeader.SetCurrentKey("Resource No.");
    TimeSheetHeader.SetRange("Resource No.","No.");
    if TimeSheetHeader.FindSet then
    #4..8
      until TimeSheetHeader.Next = 0;

    exit(false);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    // KVS: Set Global
    #1..11
    */
    //end;
}
