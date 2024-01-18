pageextension 50492 HISpageextension50492 extends "PropertyApplicationList/TM"
{

    //Unsupported feature: Property Modification (ModifyAllowed) on ""PropertyApplicationList/TM"(Page 5056721)".

    layout
    {

        //Unsupported feature: Property Modification (Name) on "Control1900000001(Control 1900000001)".

        modify("No.")
        {
            ApplicationArea = All;
        }
        modify("Line No.")
        {
            ApplicationArea = All;
        }
        modify(PropertyType)
        {
            ApplicationArea = All;
        }
        modify(PropertyDescription)
        {
            ApplicationArea = All;
        }
        modify(PropertyDescription2)
        {
            ApplicationArea = All;
        }
        modify(GeneralInfoDefault)
        {
            ApplicationArea = All;
        }
        modify(ClassPropertyNo)
        {
            ApplicationArea = All;
        }
        modify(ClassPropertyLineNo)
        {
            ApplicationArea = All;
        }
        modify(ClassPropertyDescr)
        {
            ApplicationArea = All;
        }
        modify(GeneralInfoApplCurrProcStatus)
        {
            ApplicationArea = All;
        }
        modify(GeneralInfoEmplGroupNoSend)
        {
            ApplicationArea = All;
        }
        modify(GeneralInfoEmplGroupDescrSend)
        {

            //Unsupported feature: Property Modification (ImplicitType) on "GeneralInfoEmplGroupDescrSend(Control 1000000009)".

            ApplicationArea = All;
        }
        modify(GeneralInfoSendEmplNo)
        {
            ApplicationArea = All;
        }
        modify(GeneralInfoSendEmplName)
        {
            ApplicationArea = All;
        }
        modify(GeneralInfoEmplGroupNoRecip)
        {
            ApplicationArea = All;
        }
        modify(GeneralInfoEmplGroupDescrRecip)
        {

            //Unsupported feature: Property Modification (ImplicitType) on "GeneralInfoEmplGroupDescrRecip(Control 1000000013)".

            ApplicationArea = All;
        }

        //Unsupported feature: Property Deletion (Level) on "Control1900000001(Control 1900000001)".

    }
    actions
    {
        modify("<Action47>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
    }
    var
        GuStdServices: Codeunit "StandardServices/T";

    var
        GrEmplGroupLine: Record "EmployeeGroupLine/TM";
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;

    var
        TgError999: Label 'Modifying not allowed for this user';


        //Unsupported feature: Code Insertion on "OnDeleteRecord".

        //trigger OnDeleteRecord(): Boolean
        //begin
        /*
        if GoPermissionType = GoPermissionType::read then begin
          Error(TgError999);
        end;
        */
        //end;


        //Unsupported feature: Code Insertion on "OnModifyRecord".

        //trigger OnModifyRecord(): Boolean
        //begin
        /*
        if GoPermissionType = GoPermissionType::read then begin
          Error(TgError999);
        end;
        */
        //end;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GuApplServices.TMUserAccessCheck('P5056721');

        GrSetupTM.Get('1');

        #5..19
              GrEmployee.Reset;
              GrEmployee.SetRange(GrEmployee."Employee User ID",UpperCase(UserId));
              if GrEmployee.Find('-') then begin
                Gremplgroupline.Reset;
                Gremplgroupline.SetRange(Gremplgroupline.EmployeeNo,GrEmployee."No.");
                if Gremplgroupline.Find('-') then begin
                  Rec.SetRange(Rec.PropertyType,Rec.PropertyType::"General Info");
                  Rec.SetRange(Rec.GeneralInfoEmplGroupNoSend,Gremplgroupline.EmployeeGroupNo);
                end;
              end;
            end;
        end;
        Rec.FilterGroup(0);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        GuStdServices.TvUserPermissionCheckPage(CurrPage.ObjectId(false),GoPermissionType);
        if GoPermissionType = GoPermissionType::read then begin
          CurrPage.Editable(false);
          GbPermissionEnabled := false;
        end else begin
          GbPermissionEnabled := true;
        end;
        #2..22
                GrEmplGroupLine.Reset;
                GrEmplGroupLine.SetRange(GrEmplGroupLine.EmployeeNo,GrEmployee."No.");
                if GrEmplGroupLine.Find('-') then begin
                  Rec.SetRange(Rec.PropertyType,Rec.PropertyType::"General Info");
                  Rec.SetRange(Rec.GeneralInfoEmplGroupNoSend,GrEmplGroupLine.EmployeeGroupNo);
        #28..32
        */
        //end;
}

