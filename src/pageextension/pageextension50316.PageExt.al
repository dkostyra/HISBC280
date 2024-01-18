pageextension 50316 HISpageextension50316 extends "CRK Travel Wizard"
{
    layout
    {
        modify(Destination)
        {
            Editable = DestinationEditable;
            ShowMandatory = DestinationMandatory;
        }
        modify("Travel-Purpose")
        {
            Editable = PurposeEditable;
            ShowMandatory = PurposeMandatory;
        }
        modify("Travel-Type")
        {
            Editable = TravelTypeEditable;
            ShowMandatory = TravelTypeMandatory;
        }
        modify("Shortcut Dimension 1 Code")
        {
            Editable = SC1Editable;
            ShowMandatory = SC1Mandatory;
        }
        modify("Shortcut Dimension 2 Code")
        {
            Editable = SC2Editable;
            ShowMandatory = SC2Mandatory;
        }
        modify("Job No./Customer")
        {
            Editable = JobEditable;
            ShowMandatory = JobMandatory;
        }
        modify(Kilometers)
        {
            ShowMandatory = KilometerMandatory;
        }
        modify("Main Travel Instrument")
        {
            ShowMandatory = MeansMandatory;
        }
        modify("Expenses Group")
        {
            ShowMandatory = ExpensesGroupMandatory;
        }
        modify("Reason Code")
        {
            ShowMandatory = ReasonCodeMandatory;
        }
        modify("Resource No.")
        {
            ShowMandatory = ResourceMandatory;
        }
    }
    actions
    {

        //Unsupported feature: Property Deletion (PromotedOnly) on "Back(Action 8)".


        //Unsupported feature: Property Deletion (PromotedOnly) on "Next(Action 9)".


        //Unsupported feature: Property Deletion (PromotedOnly) on "Finish(Action 10)".


        //Unsupported feature: Property Deletion (PromotedOnly) on "Break(Action 1113400002)".

    }
    var
        SC1Mandatory: Boolean;

    var
        SC2Mandatory: Boolean;

    var
        JobMandatory: Boolean;

    var
        DestinationMandatory: Boolean;

    var
        TravelTypeMandatory: Boolean;

    var
        PurposeMandatory: Boolean;

    var
        ExpensesGroupMandatory: Boolean;

    var
        ResourceMandatory: Boolean;

    var
        KilometerMandatory: Boolean;

    var
        MeansMandatory: Boolean;

    var
        ReasonCodeMandatory: Boolean;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        FinishVisible := CurrentClientType in [CLIENTTYPE::Web,CLIENTTYPE::Phone,CLIENTTYPE::Tablet];
        Successful := true;
        SetFilter("Account No.",Account);
        #4..81
           if Errortext <> '' then
             Error(Errortext);
          until TELine.Next = 0;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..84

        SetActionVisibilities();
        */
        //end;

    procedure SetActionVisibilities()
    var
        lPageManagement: Codeunit "CRK Page Management";
    begin
        lPageManagement.SetFieldVisibilities(DATABASE::"CRK Part Account", FieldNo("Shortcut Dimension 1 Code"), SC1Visible, SC1Editable);
        lPageManagement.SetFieldVisibilities(DATABASE::"CRK Part Account", FieldNo("Shortcut Dimension 2 Code"), SC2Visible, SC2Editable);
        lPageManagement.SetFieldVisibilities(DATABASE::"CRK Part Account", FieldNo("Job No./Customer"), JobVisible, JobEditable);
        lPageManagement.SetFieldVisibilities(DATABASE::"CRK Part Account", FieldNo("Travel-Type"), TravelTypeVisible, TravelTypeEditable);
        lPageManagement.SetFieldVisibilities(DATABASE::"CRK Part Account", FieldNo("Reason Code"), ReasonCodeVisible, ReasonCodeEditable);
        lPageManagement.SetFieldVisibilities(DATABASE::"CRK Part Account", FieldNo("Expenses Group"), ExpensesGroupVisible, ExpensesGroupEditable);
        lPageManagement.SetFieldVisibilities(DATABASE::"CRK Part Account", FieldNo("Resource No."), ResourceVisible, ResourceEditable);
        lPageManagement.SetFieldVisibilities(DATABASE::"CRK Part Account", FieldNo(Destination), DestinationVisible, DestinationEditable);
        lPageManagement.SetFieldVisibilities(DATABASE::"CRK Part Account", FieldNo("Travel-Purpose"), PurposeVisible, PurposeEditable);
        lPageManagement.SetFieldVisibilities(DATABASE::"CRK Part Account", FieldNo(Kilometers), KilometerVisible, KilometerEditable);
        lPageManagement.SetFieldVisibilities(DATABASE::"CRK Part Account", FieldNo("Main Travel Instrument"), MeansVisible, MeansEditable);

        lPageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account", FieldNo("Shortcut Dimension 1 Code"), SC1Mandatory);
        lPageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account", FieldNo("Shortcut Dimension 2 Code"), SC2Mandatory);
        lPageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account", FieldNo("Job No./Customer"), JobMandatory);
        lPageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account", FieldNo("Travel-Type"), TravelTypeMandatory);
        lPageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account", FieldNo("Reason Code"), ReasonCodeMandatory);
        lPageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account", FieldNo("Expenses Group"), ExpensesGroupMandatory);
        lPageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account", FieldNo("Resource No."), ResourceMandatory);
        lPageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account", FieldNo(Destination), DestinationMandatory);
        lPageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account", FieldNo("Travel-Purpose"), PurposeMandatory);
        lPageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account", FieldNo(Kilometers), KilometerMandatory);
        lPageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account", FieldNo("Main Travel Instrument"), MeansMandatory);
    end;
}

