pageextension 50406 HISpageextension50406 extends "PropertyList/TM"
{

    //Unsupported feature: Property Modification (ModifyAllowed) on ""PropertyList/TM"(Page 5056361)".

    layout
    {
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
        modify(AttachmentRefPropertyType)
        {
            ApplicationArea = All;
        }
        modify(AttachmentRefPropertyNo)
        {
            ApplicationArea = All;
        }
        modify(AttachmentRefPropertyLineNo)
        {
            ApplicationArea = All;
        }
        modify(AttachmentRefPropertyDescr)
        {
            ApplicationArea = All;
        }
        modify(AttachmentRefEmplCtrlLineNo)
        {
            ApplicationArea = All;
        }
        modify(AttachmentRefEmplCtrlAddLineNo)
        {
            ApplicationArea = All;
        }
        modify(AttachmentRefCGPType)
        {
            ApplicationArea = All;
        }
        modify(AttachmentRefCGPGroupNo)
        {
            ApplicationArea = All;
        }
        modify(AttachmentRefCGPGroupDescr)
        {
            ApplicationArea = All;
        }
        modify(AttachmentTemplateBLOB)
        {
            ApplicationArea = All;
        }
        modify(AttachmentTemplateFilename)
        {
            ApplicationArea = All;
        }
        modify(AttachmentTemplateExtension)
        {
            ApplicationArea = All;
        }
        modify(AttachmentTemplatePath)
        {
            ApplicationArea = All;
        }
        modify(AttachmentReferenceEmplNo)
        {
            ApplicationArea = All;
        }
        modify(AttachmentReferenceEmplName)
        {
            ApplicationArea = All;
        }
        modify(AttachmentRefApplicantNo)
        {
            ApplicationArea = All;
        }
        modify(AttachmentRefApplicantLineNo)
        {
            ApplicationArea = All;
        }
        modify(AttachmentRefApplicantName)
        {
            ApplicationArea = All;
        }
    }
    actions
    {
        modify("<Action51>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action47>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action48>")
        {
            Visible = false;
        }
    }
    var
        GuStdServices: Codeunit "StandardServices/T";

    var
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
        GuApplServices.TMUserAccessCheck('P5056361');

        GrSetupTM.Get('1');

        #5..599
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
        #2..602
        */
        //end;
}

