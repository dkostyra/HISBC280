pageextension 50317 HISpageextension50317 extends "CRK Travel Details"
{
    layout
    {
        modify(Description)
        {
            Visible = DestinationVisible;
            Editable = DestinationEditable;
            ShowMandatory = DestinationMandatory;
        }
        modify("Travel-Type")
        {
            ShowMandatory = TravelTypeMandatory;
        }
        modify("Travel-Purpose")
        {
            ShowMandatory = PurposeMandatory;
        }
        modify("Job No./Customer")
        {
            ShowMandatory = JobMandatory;
        }
        modify("Job Task")
        {
            ShowMandatory = JobTaskMandatory;
        }
        modify("Shortcut Dimension 1 Code")
        {
            ShowMandatory = Dim1Mandatory;
        }
        modify("Shortcut Dimension 2 Code")
        {
            ShowMandatory = Dim2Mandatory;
        }
    }
    var
        Dim1Mandatory: Boolean;

    var
        Dim2Mandatory: Boolean;

    var
        JobMandatory: Boolean;

    var
        JobTaskMandatory: Boolean;

    var
        TravelTypeMandatory: Boolean;

    var
        PurposeMandatory: Boolean;
        DestinationVisible: Boolean;
        DestinationEditable: Boolean;
        DestinationMandatory: Boolean;


        //Unsupported feature: Code Modification on "EnableFields(PROCEDURE 1113400005)".

        //procedure EnableFields();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        lPageMgt.SetFieldVisibilities(DATABASE::"CRK Splitting",FieldNo("Shortcut Dimension 1 Code"),Dim1Visible,Dim1Editable);
        lPageMgt.SetFieldVisibilities(DATABASE::"CRK Splitting",FieldNo("Shortcut Dimension 2 Code"),Dim2Visible,Dim2Editable);
        lPageMgt.SetFieldVisibilities(DATABASE::"CRK Splitting",FieldNo("Job No./Customer"),JobVisible,JobEditable);
        lPageMgt.SetFieldVisibilities(DATABASE::"CRK Splitting",FieldNo("Job Task"),JobTaskVisible,JobTaskEditable);
        lPageMgt.SetFieldVisibilities(DATABASE::"CRK Splitting",FieldNo("Travel-Type"),TravelTypeVisible,TravelTypeEditable);
        lPageMgt.SetFieldVisibilities(DATABASE::"CRK Splitting",FieldNo("Travel-Purpose"),PurposeVisible,PurposeEditable);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..6
        lPageMgt.SetFieldVisibilities(DATABASE::"CRK Splitting",FieldNo(Description),DestinationVisible,DestinationEditable);

        lPageMgt.SetFieldShowMandatory(DATABASE::"CRK Splitting",Rec.FieldNo("Shortcut Dimension 1 Code"),Dim1Mandatory);
        lPageMgt.SetFieldShowMandatory(DATABASE::"CRK Splitting",Rec.FieldNo("Shortcut Dimension 2 Code"),Dim2Mandatory);
        lPageMgt.SetFieldShowMandatory(DATABASE::"CRK Splitting",Rec.FieldNo("Job No./Customer"),JobMandatory);
        lPageMgt.SetFieldShowMandatory(DATABASE::"CRK Splitting",Rec.FieldNo("Job Task"),JobTaskMandatory);
        lPageMgt.SetFieldShowMandatory(DATABASE::"CRK Splitting",Rec.FieldNo("Travel-Type"),TravelTypeMandatory);
        lPageMgt.SetFieldShowMandatory(DATABASE::"CRK Splitting",Rec.FieldNo("Travel-Purpose"),PurposeMandatory);
        lPageMgt.SetFieldShowMandatory(DATABASE::"CRK Splitting",Rec.FieldNo(Description),DestinationMandatory);
        */
        //end;
}

