tableextension 50164 HIStableextension50164 extends "KVSPSAJob Forecast Header"
{
    // #1..27
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-15  stw     154          New Fields 50600 -  50604
    //                         195          New Field 90000 "Job No. Filter" Code20
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSTECHNIK GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS233  2021-03-22  DAKO    HIS233       New Fields "Degree of Completion","Project Phase","Status Summary","Budget Status",
    //                                                         "Appointment Status","Quality Status","Resource Status","Risk Status"
    // 002 HIS315  2021-08-04  DAKO    200054352    New Field "Acceptance Date"
    fields
    {
        field(50000; "HISDegree of Completion"; Integer)
        {
            Caption = 'Degree of Completion (estimated)';
            DataClassification = CustomerContent;
            Description = 'HIS233.DAKO';
            MaxValue = 100;
            MinValue = 0;
        }
        field(50001; "HISProject Phase"; Text[50])
        {
            Caption = 'Project Phase';
            DataClassification = CustomerContent;
            Description = 'HIS233.DAKO';
        }
        field(50002; "HISStatus Summary"; Text[250])
        {
            Caption = 'Status Summary';
            DataClassification = CustomerContent;
            Description = 'HIS233.DAKO';
        }
        field(50005; "HISBudget Status"; Option)
        {
            Caption = 'Budget Status';
            DataClassification = CustomerContent;
            Description = 'HIS233.DAKO';
            OptionCaption = 'green,yellow,red';
            OptionMembers = green,yellow,red;
        }
        field(50006; "HISAppointment Status"; Option)
        {
            Caption = 'Appointment Status';
            DataClassification = CustomerContent;
            Description = 'HIS233.DAKO';
            OptionCaption = 'green,yellow,red';
            OptionMembers = green,yellow,red;
        }
        field(50007; "HISQuality Status"; Option)
        {
            Caption = 'Quality Status';
            DataClassification = CustomerContent;
            Description = 'HIS233.DAKO';
            OptionCaption = 'green,yellow,red';
            OptionMembers = green,yellow,red;
        }
        field(50008; "HISResource Status"; Option)
        {
            Caption = 'Resource Status';
            DataClassification = CustomerContent;
            Description = 'HIS233.DAKO';
            OptionCaption = 'green,yellow,red';
            OptionMembers = green,yellow,red;
        }
        field(50009; "HISRisk Status"; Option)
        {
            Caption = 'Risk Status';
            DataClassification = CustomerContent;
            Description = 'HIS233.DAKO';
            OptionCaption = 'green,yellow,red';
            OptionMembers = green,yellow,red;
        }
        field(50010; "HISAcceptance Date"; Date)
        {
            Caption = 'Acceptance Date';
            DataClassification = CustomerContent;
            Description = 'HIS315.DAKO';
        }
        field(50600; "HISJob Responsibility Center"; Code[10])
        {
            Caption = 'Job Responsibility Center';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
            TableRelation = "Responsibility Center";
        }
        field(50601; "HISJob Person Responsible"; Code[20])
        {
            Caption = 'Job Person Responsible';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
            TableRelation = Resource;
        }
        field(50602; "HISJob Responsible Name"; Text[100])
        {
            CalcFormula = Lookup(Resource.Name WHERE("No." = FIELD("HISJob Person Responsible")));
            Caption = 'Job Responsible Name';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50603; "HISJob Person Responsible Subst."; Code[20])
        {
            Caption = 'Job Person Responsible Substitute';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
            TableRelation = Resource;
        }
        field(50604; "HISJob Responsible Subst. Name"; Text[100])
        {
            CalcFormula = Lookup(Resource.Name WHERE("No." = FIELD("HISJob Person Responsible Subst.")));
            Caption = 'Job Responsible Substitute Name';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(90000; "HISJob No. Filter"; Code[20])
        {
            CalcFormula = Lookup("KVSPSAJob Forecast Header"."Job No." WHERE("Job No." = FIELD("Job No.")));
            Caption = 'Job No. Filter';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}

