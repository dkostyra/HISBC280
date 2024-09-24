table 50013 "HISEquipment Check Entry"
{
    Caption = 'Equipment Check Entry';
    DataClassification = CustomerContent;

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
        field(3; "Entry Type"; Enum HISEquipmentEntryType)
        {
            Caption = 'Entry Type';
        }
        field(4; "Entry Date"; Date)
        {
            Caption = 'Entry Date';
            Editable = false;

            trigger OnValidate()
            var
                Equipment: Record HISEquipment;
                EquipmentCheckEntry: Record "HISEquipment Check Entry";
            begin
                if "Entry Type" = "Entry Type"::Handover then begin
                    EquipmentCheckEntry.SetRange("Equipment No.", "Equipment No.");
                    EquipmentCheckEntry.SetRange("Entry Type", EquipmentCheckEntry."Entry Type"::Handover);
                    EquipmentCheckEntry.SetFilter("Entry No.", '>%1', "Entry No.");
                    if not EquipmentCheckEntry.FindFirst() then begin
                        Equipment.Get("Equipment No.");
                        Equipment."Responsible from" := "Entry Date";
                        Equipment.Modify();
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
            TableRelation = "HISEquipment Test Type".Code where(Blocked = const(false));

            trigger OnLookup()
            var
                Equipment: Record HISEquipment;
                EquipmentTestType: Record "HISEquipment Test Type";
                EquipmentTestTypeList: Page "HISEquipment Test Types";
            begin
                if Equipment.Get("Equipment No.") then
                    EquipmentTestType.SetFilter(Type, '%1|%2', Equipment.Type, Equipment.Type::Empty);
                EquipmentTestTypeList.LookupMode(true);
                EquipmentTestTypeList.SetTableView(EquipmentTestType);
                if EquipmentTestTypeList.RunModal() = Action::LookupOK then begin
                    EquipmentTestTypeList.GetRecord(EquipmentTestType);
                    Validate("Test Type", EquipmentTestType.Code);
                end;
            end;

            trigger OnValidate()
            var
                Equipment: Record HISEquipment;
                EquipmentTestType: Record "HISEquipment Test Type";
            begin
                if "Test Type" <> '' then begin
                    EquipmentTestType.Get("Test Type");
                    if EquipmentTestType."Test Mandatory" then begin
                        Equipment.Get("Equipment No.");
                        if not Equipment."Test Mandatory" then begin
                            Equipment."Test Mandatory" := true;
                            Equipment.Modify();
                        end;
                    end;
                    Open := true;
                end;
            end;
        }
        field(7; "Test Result"; Enum HISEquipmentTestResult)
        {
            Caption = 'Test Result';

            trigger OnValidate()
            begin
                TestField("Entry Type", "Entry Type"::Test);
                if "Test Result" <> "Test Result"::Empty then begin
                    if "Test Result" in ["Test Result"::Okay, "Test Result"::NotOkay, "Test Result"::NotApplicable] then
                        if Date > Today then begin
                            if Confirm(txtConfResult) then
                                Validate(Open, false)
                            else
                                "Test Result" := HISEquipmentTestResult::Empty;
                        end else begin
                            Open := false;
                            Validate(Open);
                        end;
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
                Resource: Record Resource;
            begin
                if Resource.Get("Handover to Resource No.") then
                    "Handover to Resouce Name" := Resource.Name;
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
                if "Entry Type" = "Entry Type"::Test then
                    if Open = false then begin
                        TestField(Date);
                        CreateNewTestEntry();
                    end else
                        "Test Result" := HISEquipmentTestResult::Empty;
            end;
        }
        field(11; "Equipment No."; Code[20])
        {
            Caption = 'Equipment No.';
            TableRelation = HISEquipment."Equipment No.";
        }
        field(15; "Test Description"; Text[50])
        {
            CalcFormula = lookup("HISEquipment Test Type".Description where(Code = field("Test Type")));
            Caption = 'Test Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(16; "Test Comment"; Text[150])
        {
            Caption = 'Test Comment';
        }
        field(20; "User ID"; Code[50])
        {
            Caption = 'User ID';
            Editable = false;
            TableRelation = User."User Name";
            ValidateTableRelation = false;
            DataClassification = EndUserIdentifiableInformation;
        }
        field(30; Responsible; Code[20])
        {
            CalcFormula = lookup(HISEquipment.Responsible where("Equipment No." = field("Equipment No.")));
            Caption = 'Responsible';
            Editable = false;
            FieldClass = FlowField;
        }
        field(31; "Responsible Name"; Text[100])
        {
            CalcFormula = lookup(HISEquipment."Responsible Name" where("Equipment No." = field("Equipment No.")));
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
            TableRelation = if ("Internal Test" = const(false)) Vendor."No."
            else
            if ("Internal Test" = const(true)) Resource."No.";
        }
        field(62; "Test Responsible Name"; Text[100])
        {
            CalcFormula = lookup(Resource.Name where("No." = field("Test Responsibility")));
            Caption = 'Test Responsible Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(70; "Promised Test Date"; Date)
        {
            Caption = 'Promised Test Date';
        }
        field(102; Type; Enum HISEquipmentType)
        {
            CalcFormula = lookup(HISEquipment.Type where("Equipment No." = field("Equipment No.")));
            Caption = 'Type';
            Editable = false;
            FieldClass = FlowField;
        }
        field(103; "No."; Code[20])
        {
            CalcFormula = lookup(HISEquipment."No." where("Equipment No." = field("Equipment No.")));
            Caption = 'No.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(104; Description; Text[100])
        {
            CalcFormula = lookup(HISEquipment.Description where("Equipment No." = field("Equipment No.")));
            Caption = 'Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(105; "Dimension Code"; Code[20])
        {
            CalcFormula = lookup(HISEquipment."Dimension Code" where("Equipment No." = field("Equipment No.")));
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
            CalcFormula = lookup(HISEquipment.Manufacturer where("Equipment No." = field("Equipment No.")));
            Caption = 'Manufacturer';
            Editable = false;
            FieldClass = FlowField;
        }
        field(201; Model; Text[30])
        {
            CalcFormula = lookup(HISEquipment.Model where("Equipment No." = field("Equipment No.")));
            Caption = 'Model';
            Editable = false;
            FieldClass = FlowField;
        }
        field(202; "Serial No. Manufacturer"; Text[30])
        {
            CalcFormula = lookup(HISEquipment."Serial No. Manufacturer" where("Equipment No." = field("Equipment No.")));
            Caption = 'Serial No. Manufacturer';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50000; "Shortcut Dimension 1 Code"; Code[20])
        {
            CalcFormula = lookup(Resource."Global Dimension 1 Code" where("No." = field(Responsible)));
            Caption = 'Cost Center Code';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50035; "Resource blocked"; Boolean)
        {
            CalcFormula = lookup(Resource.Blocked where("No." = field(Responsible)));
            Caption = 'Resource blocked';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50036; "Department Code"; Code[10])
        {
            Caption = 'Department Code';
            Editable = false;
            TableRelation = "Work Center"."No.";
        }
        field(50037; "Department Name"; Text[100])
        {
            CalcFormula = lookup("Work Center".Name where("No." = field("Department Code")));
            Caption = 'Department Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50038; "Supervisor No."; Code[20])
        {
            CalcFormula = lookup(Resource."HISSupervisor No." where("No." = field(Responsible)));
            Caption = 'Supervisor No.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50039; "Supervisor Name"; Text[100])
        {
            CalcFormula = lookup(Resource.Name where("No." = field("Supervisor No.")));
            Caption = 'Supervisor Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50040; "Organizationally respons. Code"; Code[20])
        {
            CalcFormula = lookup(Resource.HISOrganizationallyResponsCode where("No." = field(Responsible)));
            Caption = 'Organizationally respons. No.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50041; "Organizationally respons. Name"; Text[100])
        {
            CalcFormula = lookup(Resource.Name where("No." = field("Organizationally respons. Code")));
            Caption = 'Organizationally respons. Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50042; "Blocked Since"; Date)
        {
            CalcFormula = lookup(Resource."HISBlocked Since" where("No." = field(Responsible)));
            Caption = 'Blocked Since';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50043; "Current Location Code"; Code[20])
        {
            CalcFormula = lookup(HISEquipment."Location Code" where("Equipment No." = field("Equipment No.")));
            Caption = 'Current Location Code';
            Editable = false;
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
        key(Key2; "Entry Date") { }
        key(Key3; Date) { }
        key(Key4; "Equipment No.", "Entry Type", Open, Date) { }
    }

    trigger OnInsert()
    begin
        "User ID" := CopyStr(UserId, 1, MaxStrLen("User ID"));
    end;

    var
        txtConfResult: Label 'The Date for the test is in future. Do you really want to close the entry?';

    procedure CreateNewTestEntry()
    var
        Equipment: Record HISEquipment;
        EquipmentCheckEntry: Record "HISEquipment Check Entry";
        EquipmentTestType: Record "HISEquipment Test Type";
        EmptyDateFormula: DateFormula;
    begin
        Equipment.Get("Equipment No.");
        EquipmentCheckEntry.SetRange("Equipment No.", "Equipment No.");
        EquipmentCheckEntry.SetRange("Entry Type", EquipmentCheckEntry."Entry Type"::Test);
        EquipmentCheckEntry.SetRange("Test Type", "Test Type");
        EquipmentCheckEntry.SetRange(Open, true);
        EquipmentCheckEntry.SetFilter(Date, '>%1', Date);
        if not EquipmentCheckEntry.FindFirst() then begin
            EquipmentTestType.Get(Rec."Test Type");
            if (EquipmentTestType.Blocked) then
                while EquipmentTestType.Blocked do begin
                    EquipmentTestType.TestField("Substitute Test Type");
                    EquipmentTestType.Get(EquipmentTestType."Substitute Test Type");
                end
            else
                if ((EquipmentTestType."Expire Date" <> 0D) and (EquipmentTestType."Substitute Test Type" <> '')) then
                    if CalcDate(EquipmentTestType."Test Interval", Rec.Date) > EquipmentTestType."Expire Date" then begin
                        EquipmentTestType.Get(EquipmentTestType."Substitute Test Type");
                        EquipmentTestType.TestField(Blocked, false);
                    end;

            if EquipmentTestType."Test Interval" <> EmptyDateFormula then begin
                EquipmentCheckEntry.Init();
                EquipmentCheckEntry."Equipment No." := Rec."Equipment No.";
                EquipmentCheckEntry."Entry Type" := Rec."Entry Type";
                EquipmentCheckEntry."Entry Date" := Today;
                EquipmentCheckEntry."Test Type" := EquipmentTestType.Code;
                if "Test Result" = "Test Result"::NotOkay then
                    EquipmentCheckEntry.Date := Today
                else
                    EquipmentCheckEntry.Date := CalcDate(EquipmentTestType."Test Interval", Rec.Date);
                EquipmentCheckEntry.Open := true;
                EquipmentCheckEntry."Internal Test" := EquipmentTestType."Internal Test";
                EquipmentCheckEntry."Test Responsibility" := EquipmentTestType."Test Responsibility";
                if EquipmentCheckEntry."Test Responsibility" = '' then
                    EquipmentCheckEntry."Test Responsibility" := Equipment."Test Responsibility";
                EquipmentCheckEntry.Insert(true);
            end;
        end;
    end;
}
