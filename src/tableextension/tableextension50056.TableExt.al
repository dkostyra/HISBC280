tableextension 50056 HIStableextension50056 extends "Dimension Value"
{
    // #1..13
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-09  stw     1015         new field: 50100 Admin. Project Code (Boolean)
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS052  2020-03-25  DAKO    HIS052       New FlowFields "Job No.", "Responsible Name"
    // 002 HIS052  2020-05-25  DAKO    HIS052       New FlowFields "Job Cost Center", "Job Description",
    //                                              "Responsible Code", "Identification Code"
    // 003 HIS382  2022-01-20  DAKO    200061469    New Fields in FieldGroup "Job No.", "Responsible Code", "Identification Code"
    fields
    {
        field(50000; HISDescription; Text[50])
        {
            CalcFormula = Lookup ("Dimension Mapping".Description WHERE ("Dimension Code" = FIELD ("Dimension Code"),
                                                                        "Dimension Value Code" = FIELD (Code)));
            Caption = 'Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50001; "HISJob No."; Code[20])
        {
            CalcFormula = Lookup ("Dimension Mapping"."Job No." WHERE ("Dimension Code" = FIELD ("Dimension Code"),
                                                                      "Dimension Value Code" = FIELD (Code)));
            Caption = 'Job No.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50002; "HISResponsible Name"; Text[100])
        {
            CalcFormula = Lookup ("Dimension Mapping"."Responsible Name" WHERE ("Dimension Code" = FIELD ("Dimension Code"),
                                                                               "Dimension Value Code" = FIELD (Code)));
            Caption = 'Responsible Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50003; "HISJob Cost center"; Code[20])
        {
            CalcFormula = Lookup ("Dimension Mapping"."Job Cost Center" WHERE ("Dimension Code" = FIELD ("Dimension Code"),
                                                                              "Dimension Value Code" = FIELD (Code)));
            Caption = 'Job Cost center';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50004; "HISJob Description"; Text[100])
        {
            CalcFormula = Lookup ("Dimension Mapping"."Job Description" WHERE ("Dimension Code" = FIELD ("Dimension Code"),
                                                                              "Dimension Value Code" = FIELD (Code)));
            Caption = 'Job Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50005; "HISResponsible Code"; Code[20])
        {
            CalcFormula = Lookup ("Dimension Mapping"."Responsible Code" WHERE ("Dimension Code" = FIELD ("Dimension Code"),
                                                                               "Dimension Value Code" = FIELD (Code)));
            Caption = 'Responsible Code';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50006; "HISIdentification Code"; Code[20])
        {
            CalcFormula = Lookup ("Dimension Mapping".Number WHERE ("Dimension Code" = FIELD ("Dimension Code"),
                                                                   "Dimension Value Code" = FIELD (Code)));
            Caption = 'Identification Code';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50010; "HISNo. of Sets Used"; Integer)
        {
            CalcFormula = Count ("Dimension Set Entry" WHERE ("Dimension Code" = FIELD ("Dimension Code"),
                                                             "Dimension Value Code" = FIELD (Code)));
            Caption = 'No. of Sets Used';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50100; "HISAdmin. Project Code"; Boolean)
        {
            Caption = 'Admin. Project Code';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';

            trigger OnValidate()
            begin
                // START KVS001.stw
                if "Global Dimension No." <> 2 then begin
                    Error(AdminProjCodeErr, FieldCaption("Admin. Project Code"));
                end;
                // STOP KVS001.stw
            end;
        }
    }

    //Unsupported feature: Property Modification (Fields) on "DropDown(FieldGroup 1)".


    var
        AdminProjCodeErr: Label '%1 can only be set for Global Dimension 2.';
}

