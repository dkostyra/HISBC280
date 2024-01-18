pageextension 50299 HISpageextension50299 extends "CRK Request Official Travel"
{
    layout
    {
        modify("Expenses Group")
        {
            ShowMandatory = ExpensesGroupMandatory;
        }
        modify("Travel-Type")
        {
            ShowMandatory = TravelTypeMandatory;
        }
        modify("Travel-Purpose")
        {
            ShowMandatory = PurposeMandatory;
        }
        modify(Destination)
        {
            ShowMandatory = DestinationMandatory;
        }
        modify("Shortcut Dimension 1 Code")
        {
            ShowMandatory = SC1Mandatory;
        }
        modify("Shortcut Dimension 2 Code")
        {
            ShowMandatory = SC2Mandatory;
        }
        modify("Job No./Customer")
        {
            ShowMandatory = JobMandatory;
        }
        modify("Job Task Code")
        {
            ShowMandatory = JobTaskMandatory;
        }
        modify(PaymentInAdvance)
        {
            ShowMandatory = PaymentInAdvanceMandatory;
        }
        modify("Resource No.")
        {
            ShowMandatory = ResourceMandatory;
        }
        modify("Main Travel Instrument")
        {
            ShowMandatory = MeansMandatory;
        }
    }
    var
        SC1Mandatory: Boolean;

    var
        SC2Mandatory: Boolean;

    var
        JobMandatory: Boolean;

    var
        JobTaskMandatory: Boolean;

    var
        TravelTypeMandatory: Boolean;

    var
        ExpensesGroupMandatory: Boolean;

    var
        ResourceMandatory: Boolean;

    var
        DestinationMandatory: Boolean;

    var
        PurposeMandatory: Boolean;

    var
        MeansMandatory: Boolean;

    var
        PaymentInAdvanceMandatory: Boolean;


        //Unsupported feature: Code Modification on "SetFieldVisibility(PROCEDURE 1113400000)".

        //procedure SetFieldVisibility();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        lSetup.Get;
        JobIndependentVisible := lSetup.ApprovalByJobManager;

        #4..13
        PageManagement.SetFieldVisibilities(DATABASE::"CRK Part Account",5050283,PaymentInAdvanceVisible,PaymentInAdvanceEditable);

        JobEditableMaster := JobEditable;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..16

        PageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account",FieldNo("Shortcut Dimension 1 Code"),SC1Mandatory);
        PageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account",FieldNo("Shortcut Dimension 2 Code"),SC2Mandatory);
        PageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account",FieldNo("Job No./Customer"),JobMandatory);
        PageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account",FieldNo("Travel-Type"),TravelTypeMandatory);
        PageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account",FieldNo("Job Task Code"),JobTaskMandatory);
        PageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account",FieldNo("Expenses Group"),ExpensesGroupMandatory);
        PageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account",FieldNo("Resource No."),ResourceMandatory);
        PageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account",FieldNo(Destination),DestinationMandatory);
        PageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account",FieldNo("Travel-Purpose"),PurposeMandatory);
        PageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account",FieldNo("Main Travel Instrument"),MeansMandatory);
        PageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account",5050283,PaymentInAdvanceMandatory);
        */
        //end;


        //Unsupported feature: Code Modification on "SendEmailRequest(PROCEDURE 1113400010)".

        //procedure SendEmailRequest();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        ApprovalHooks.EmailRequest(Rec,5050261);
        Version := Version + 1;
        "Request changed" := false;
        Modify(false);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        ApprovalHooks.EmailRequest(Rec,5050261);
        Rec.Get("Account No.","Part Account No.");
        #2..4
        */
        //end;
}

