tableextension 50056 "HISDimension Value" extends "Dimension Value"
{
    fields
    {
        field(50000; HISDescription; Text[50])
        {
            CalcFormula = lookup("HISDimension Mapping".Description where("Dimension Code" = field("Dimension Code"),
                                                                        "Dimension Value Code" = field(Code)));
            Caption = 'Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50001; "HISJob No."; Code[20])
        {
            CalcFormula = lookup("HISDimension Mapping"."Job No." where("Dimension Code" = field("Dimension Code"),
                                                                      "Dimension Value Code" = field(Code)));
            Caption = 'Job No.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50002; "HISResponsible Name"; Text[100])
        {
            CalcFormula = lookup("HISDimension Mapping"."Responsible Name" where("Dimension Code" = field("Dimension Code"),
                                                                               "Dimension Value Code" = field(Code)));
            Caption = 'Responsible Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50003; "HISJob Cost center"; Code[20])
        {
            CalcFormula = lookup("HISDimension Mapping"."Job Cost Center" where("Dimension Code" = field("Dimension Code"),
                                                                              "Dimension Value Code" = field(Code)));
            Caption = 'Job Cost center';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50004; "HISJob Description"; Text[100])
        {
            CalcFormula = lookup("HISDimension Mapping"."Job Description" where("Dimension Code" = field("Dimension Code"),
                                                                              "Dimension Value Code" = field(Code)));
            Caption = 'Job Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50005; "HISResponsible Code"; Code[20])
        {
            CalcFormula = lookup("HISDimension Mapping"."Responsible Code" where("Dimension Code" = field("Dimension Code"),
                                                                               "Dimension Value Code" = field(Code)));
            Caption = 'Responsible Code';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50006; "HISIdentification Code"; Code[20])
        {
            CalcFormula = lookup("HISDimension Mapping".Number where("Dimension Code" = field("Dimension Code"),
                                                                   "Dimension Value Code" = field(Code)));
            Caption = 'Identification Code';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50010; "HISNo. of Sets Used"; Integer)
        {
            CalcFormula = count("Dimension Set Entry" where("Dimension Code" = field("Dimension Code"),
                                                             "Dimension Value Code" = field(Code)));
            Caption = 'No. of Sets Used';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50040; "HISShortcut Dimension 3 Code"; Code[20])
        {
            CaptionClass = '1,2,1';
            Caption = 'Shortcut Dimension 1 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(3),
                                                          Blocked = const(false));

        }
        field(50100; "HISAdmin. Project Code"; Boolean)
        {
            Caption = 'Admin. Project Code';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if "Global Dimension No." <> 2 then
                    Error(AdminProjCodeErr, FieldCaption("HISAdmin. Project Code"));
            end;
        }
    }

    var
        AdminProjCodeErr: Label '%1 can only be set for Global Dimension 2.';
}
