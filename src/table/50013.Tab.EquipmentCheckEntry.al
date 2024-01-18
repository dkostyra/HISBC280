table 50013 "HISEquipment Check Entry"
{
    Caption = 'Equipment Check Entry';

    fields
    {
        field(1; ID; Integer)
        {
            Caption = 'ID';
            Editable = false;
            TableRelation = HISEquipment.ID;
        }
        field(2; "Entry No."; Integer)
        {
            AutoIncrement = true;
            Caption = 'Entry No.';
            Editable = false;
        }
        //field(3; "Entry Type"; Option)
        field(3; "Entry Type"; enum HISEquipmentEntryTypes)
        {
            Caption = 'Entry Type';
            // OptionCaption = ' ,Handover,Test,Return,Repair,Scrapped';
            // OptionMembers = " ",handover,test,return,repair,scrapped;
        }
        field(4; "Entry Date"; Date)
        {
            Caption = 'Entry Date';
            Editable = false;

            trigger OnValidate()
            var
                rEqEntry: Record "HISEquipment Check Entry";
                rEq: Record HISEquipment;
            begin
                if "Entry Type" = "Entry Type"::handover then begin
                    rEqEntry.SetRange("Equipment No.", "Equipment No.");
                    rEqEntry.SetRange("Entry Type", rEqEntry."Entry Type"::handover);
                    rEqEntry.SetFilter("Entry No.", '>%1', "Entry No.");
                    if not rEqEntry.FindFirst then begin
                        rEq.Get("Equipment No.");
                        rEq."Responsible from" := "Entry Date";
                        rEq.Modify;
                    end;
                end;
            end;
        }
        field(5; "Date"; Date)
        {
            Caption = 'Date';
        }
        field(6; "Test Type"; Code[10])
        {
            Caption = 'Test Type';
            TableRelation = "HISEquipment Test Type".Code WHERE(Blocked = CONST(false));

            trigger OnLookup()
            var
                rTestType: Record "HISEquipment Test Type";
                pTestTypes: Page "HISEquipment Test Types";
                rEq: Record HISEquipment;
            begin
                if rEq.Get("Equipment No.") then
                    //rTestType.SetFilter(Type, '%1|%2', rEq.Type, rEq.Type::" ");
                    rTestType.SetFilter(Type, '%1|%2', rEq.Type, rEq.Type::Empty);
                pTestTypes.LookupMode(true);
                pTestTypes.SetTableView(rTestType);
                if pTestTypes.RunModal = ACTION::LookupOK then begin
                    pTestTypes.GetRecord(rTestType);
                    Validate("Test Type", rTestType.Code);
                end;
            end;

            trigger OnValidate()
            var
                rTestType: Record "HISEquipment Test Type";
                rEq: Record HISEquipment;
            begin

                //TESTFIELD("Entry Type","Entry Type"::test);

                if "Test Type" <> '' then begin
                    rTestType.Get("Test Type");
                    if rTestType."Test Mandatory" then begin
                        rEq.Get("Equipment No.");
                        if not rEq."Test Mandatory" then begin
                            rEq."Test Mandatory" := true;
                            rEq.Modify;
                        end;
                    end;
                    Open := true;
                end;
            end;
        }
        //field(7; "Test Result"; Option)
        field(7; "Test Result"; enum HISEquipmentTestResults)
        {
            Caption = 'Test Result';
            // OptionCaption = ' ,not applicable,blocked,okay,not okay';
            // OptionMembers = " ","not applicable",blocked,okay,"not okay";

            trigger OnValidate()
            begin
                TestField("Entry Type", "Entry Type"::test);
                //  ,not applicable,blocked,okay,not okay
                if "Test Result" <> "Test Result"::Empty then begin
                    if "Test Result" in ["Test Result"::okay, "Test Result"::"not okay", "Test Result"::"not applicable"] then begin
                        if Date > Today then begin
                            if Confirm(txtConfResult) then
                                Validate(Open, false)
                            else
                                "Test Result" := HISEquipmentTestResults::Empty;
                        end else begin
                            Open := false;
                            Validate(Open);
                        end;
                    end;
                    //IF "Test Result" = "Test Result"::"not applicable" THEN
                    //  Open := FALSE;
                end else
                    Open := true;
            end;
        }
        field(8; "Handover to Resource No."; Code[20])
        {
            Caption = 'Handover to Resource No.';
            TableRelation = Resource."No.";

            trigger OnValidate()
            var
                rResource: Record Resource;
            begin
                if rResource.Get("Handover to Resource No.") then
                    "Handover to Resouce Name" := rResource.Name;
            end;
        }
        field(9; "Handover to Resouce Name"; Text[100])
        {
            Caption = 'Handover to Resource Name';
            Editable = true;
        }
        field(10; Open; Boolean)
        {
            Caption = 'Open';
            Editable = false;

            trigger OnValidate()
            begin
                if "Entry Type" = "Entry Type"::test then
                    if Open = false then begin
                        TestField(Date);
                        CreateNewTestEntry;
                    end else
                        "Test Result" := HISEquipmentTestResults::Empty;
            end;
        }
        field(11; "Equipment No."; Code[20])
        {
            Caption = 'Equipment No.';
            TableRelation = HISEquipment."Equipment No.";
        }
        field(15; "Test Description"; Text[50])
        {
            CalcFormula = Lookup("HISEquipment Test Type".Description WHERE(Code = FIELD("Test Type")));
            Caption = 'Test Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(16; "Test Comment"; Text[150])
        {
            Caption = 'Test Comment';
        }
        field(20; "User ID"; Code[20])
        {
            Caption = 'User ID';
            Editable = false;
        }
        field(30; Responsible; Code[20])
        {
            CalcFormula = Lookup(HISEquipment.Responsible WHERE("Equipment No." = FIELD("Equipment No.")));
            Caption = 'Responsible';
            Editable = false;
            FieldClass = FlowField;
        }
        field(31; "Responsible Name"; Text[100])
        {
            CalcFormula = Lookup(HISEquipment."Responsible Name" WHERE("Equipment No." = FIELD("Equipment No.")));
            Caption = 'Responsible Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(60; "Internal Test"; Boolean)
        {
            Caption = 'Internal Test';
        }
        field(61; "Test Responsibility"; Code[20])
        {
            Caption = 'Test Responsibility';
            TableRelation = IF ("Internal Test" = CONST(false)) Vendor."No."
            ELSE
            IF ("Internal Test" = CONST(true)) Resource."No.";
        }
        field(62; "Test Responsible Name"; Text[100])
        {
            CalcFormula = Lookup(Resource.Name WHERE("No." = FIELD("Test Responsibility")));
            Caption = 'Test Responsible Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(70; "Promised Test Date"; Date)
        {
            Caption = 'Promised Test Date';
        }
        //field(102; Type; Option)
        field(102; Type; enum HISEquipmentTypes)
        {
            CalcFormula = Lookup(HISEquipment.Type WHERE("Equipment No." = FIELD("Equipment No.")));
            Caption = 'Type';
            Editable = false;
            FieldClass = FlowField;
            // OptionCaption = ' ,Equipment,Resource,Dimension,Document,License,Occupational safety';
            // OptionMembers = " ",Equipment,Resource,Dimension,Document,License,"Occupational safety";
        }
        field(103; "No."; Code[20])
        {
            CalcFormula = Lookup(HISEquipment."No." WHERE("Equipment No." = FIELD("Equipment No.")));
            Caption = 'No.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(104; Description; Text[100])
        {
            CalcFormula = Lookup(HISEquipment.Description WHERE("Equipment No." = FIELD("Equipment No.")));
            Caption = 'Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(105; "Dimension Code"; Code[20])
        {
            CalcFormula = Lookup(HISEquipment."Dimension Code" WHERE("Equipment No." = FIELD("Equipment No.")));
            Caption = 'Dimension Code';
            Editable = false;
            FieldClass = FlowField;
        }
        field(106; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
        }
        field(200; Manufacturer; Text[50])
        {
            CalcFormula = Lookup(HISEquipment.Manufacturer WHERE("Equipment No." = FIELD("Equipment No.")));
            Caption = 'Manufacturer';
            Editable = false;
            FieldClass = FlowField;
        }
        field(201; Model; Text[30])
        {
            CalcFormula = Lookup(HISEquipment.Model WHERE("Equipment No." = FIELD("Equipment No.")));
            Caption = 'Model';
            Editable = false;
            FieldClass = FlowField;
        }
        field(202; "Serial No. Manufacturer"; Text[30])
        {
            CalcFormula = Lookup(HISEquipment."Serial No. Manufacturer" WHERE("Equipment No." = FIELD("Equipment No.")));
            Caption = 'Serial No. Manufacturer';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50000; "Shortcut Dimension 1 Code"; Code[20])
        {
            CalcFormula = Lookup(Resource."Global Dimension 1 Code" WHERE("No." = FIELD(Responsible)));
            Caption = 'Cost Center Code';
            FieldClass = FlowField;
        }
        field(50035; "Resource blocked"; Boolean)
        {
            CalcFormula = Lookup(Resource.Blocked WHERE("No." = FIELD(Responsible)));
            Caption = 'Resource blocked';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50036; "Department Code"; Code[10])
        {
            Caption = 'Department Code';
            DataClassification = ToBeClassified;
            Editable = false;
            TableRelation = "Work Center"."No.";
        }
        field(50037; "Department Name"; Text[100])
        {
            CalcFormula = Lookup("Work Center".Name WHERE("No." = FIELD("Department Code")));
            Caption = 'Department Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50038; "Supervisor No."; Code[20])
        {
            CalcFormula = Lookup(Resource."HISSupervisor No." WHERE("No." = FIELD(Responsible)));
            Caption = 'Supervisor No.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50039; "Supervisor Name"; Text[100])
        {
            CalcFormula = Lookup(Resource.Name WHERE("No." = FIELD("Supervisor No.")));
            Caption = 'Supervisor Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50040; "Organizationally respons. Code"; Code[20])
        {
            CalcFormula = Lookup(Resource."HISOrganizationally respons. Code" WHERE("No." = FIELD(Responsible)));
            Caption = 'Organizationally respons. No.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50041; "Organizationally respons. Name"; Text[100])
        {
            CalcFormula = Lookup(Resource.Name WHERE("No." = FIELD("Organizationally respons. Code")));
            Caption = 'Organizationally respons. Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50042; "Blocked Since"; Date)
        {
            CalcFormula = Lookup(Resource."HISBlocked Since" WHERE("No." = FIELD(Responsible)));
            Caption = 'Blocked Since';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50043; "Current Location Code"; Code[20])
        {
            CalcFormula = Lookup(HISEquipment."Location Code" WHERE("Equipment No." = FIELD("Equipment No.")));
            Caption = 'Current Location Code';
            FieldClass = FlowField;
            TableRelation = Location;
        }
    }

    keys
    {
        key(Key1; "Equipment No.", "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Entry Date")
        {
        }
        key(Key3; Date)
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        "User ID" := UserId;
    end;

    var
        txtConfResult: Label 'The Date for the test is in future. Do you really want to close the entry?';

    procedure CreateNewTestEntry()
    var
        EmptyDateFormula: DateFormula;
        rEQEntry: Record "HISEquipment Check Entry";
        EqTestType: Record "HISEquipment Test Type";
        Eq: Record HISEquipment;
    begin
        Eq.Get("Equipment No.");
        rEQEntry.SetRange("Equipment No.", "Equipment No.");
        rEQEntry.SetRange("Entry Type", rEQEntry."Entry Type"::Test);
        rEQEntry.SetRange("Test Type", "Test Type");
        rEQEntry.SetRange(Open, true);
        rEQEntry.SetFilter(Date, '>%1', Date);
        if not rEQEntry.FindFirst then begin
            EqTestType.Get(Rec."Test Type");
            if (EqTestType.Blocked) then begin
                while EqTestType.Blocked do begin
                    EqTestType.TestField("Substitute Test Type");
                    EqTestType.Get(EqTestType."Substitute Test Type");
                end;
            end else begin
                if ((EqTestType."Expire Date" <> 0D) and (EqTestType."Substitute Test Type" <> '')) then
                    if CalcDate(EqTestType."Test Interval", Rec.Date) > EqTestType."Expire Date" then begin
                        EqTestType.Get(EqTestType."Substitute Test Type");
                        EqTestType.TestField(Blocked, false);
                    end;
            end;

            if EqTestType."Test Interval" <> EmptyDateFormula then begin
                rEQEntry.Init;
                rEQEntry."Equipment No." := Rec."Equipment No.";
                rEQEntry."Entry Type" := Rec."Entry Type";
                rEQEntry."Entry Date" := Today;
                //rEQEntry."Test Type" := Rec."Test Type";
                rEQEntry."Test Type" := EqTestType.Code;
                if "Test Result" = "Test Result"::"not okay" then
                    rEQEntry.Date := Today
                else
                    rEQEntry.Date := CalcDate(EqTestType."Test Interval", Rec.Date);
                rEQEntry.Open := true;
                rEQEntry."Internal Test" := EqTestType."Internal Test";
                rEQEntry."Test Responsibility" := EqTestType."Test Responsibility";
                if rEQEntry."Test Responsibility" = '' then
                    rEQEntry."Test Responsibility" := Eq."Test Responsibility";
                rEQEntry.Insert(true);
            end;
        end;
    end;
}

