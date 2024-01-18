page 5056890 "HISAbsences Approval/8"
{
    Caption = 'Create Absences Applications';
    DelayedInsert = true;
    DeleteAllowed = false;
    ModifyAllowed = false;
    SourceTable = "Absent Time Application/T";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Employee No."; "Employee No.")
                {
                    ApplicationArea = All;
                    Editable = false;

                    trigger OnDrillDown()
                    begin
                        //NOT ACTIVE BY TEMPRAS
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        //NOT ACTIVE BY TEMPRAS
                    end;
                }
                field(Name; Name)
                {
                    ApplicationArea = All;
                    Editable = false;

                    trigger OnDrillDown()
                    begin
                        //NOT ACTIVE BY TEMPRAS
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        //NOT ACTIVE BY TEMPRAS
                    end;
                }
                field("From Date"; "From Date")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    var
                        LbFlag: Boolean;
                        LdDate: Date;
                    begin
                        if "From Date" = 0D then begin
                            Error(TgError001);
                        end;
                        if ("From Date" <> 0D) and ("To Date" <> 0D) and ("From Date" > "To Date") then begin
                            Error(TgError002);
                        end;
                        if "To Date" = 0D then begin
                            "To Date" := "From Date";
                        end;
                        if ("From Date" <> 0D) and ("To Date" <> 0D) and ("From Date" <= "To Date") then begin
                            if (GcDefEmplNo <> '') and (GrEmployee.Get(GcDefEmplNo) = true) then begin
                                if GrDivision.Get(GrEmployee."Division No.", 1) then begin
                                    if GrDivision."Div.Minimum Capacity" > 0 then begin
                                        if ("To Date" - "From Date") <= 370 then begin
                                            CapacityCheck;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                }
                field("To Date"; "To Date")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    var
                        LbFlag: Boolean;
                        LdDate: Date;
                    begin
                        if "From Date" = 0D then begin
                            Error(TgError001);
                        end;
                        if ("From Date" <> 0D) and ("To Date" <> 0D) and ("From Date" > "To Date") then begin
                            Error(TgError002);
                        end;
                        if ("From Date" <> 0D) and ("To Date" <> 0D) and ("From Date" <= "To Date") then begin
                            if (GcDefEmplNo <> '') and (GrEmployee.Get(GcDefEmplNo) = true) then begin
                                if GrDivision.Get(GrEmployee."Division No.", 1) then begin
                                    if GrDivision."Div.Minimum Capacity" > 0 then begin
                                        if ("To Date" - "From Date") <= 370 then begin
                                            CapacityCheck;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                }
                group(Control1000000007)
                {
                    ShowCaption = false;
                    Visible = NOT GbTimeAccount;
                    field("TA No. Absent Day 1"; "TA No. Absent Day 1")
                    {
                        ApplicationArea = All;
                        Caption = 'TA No. Absent Day 1';

                        trigger OnValidate()
                        begin
                            if "TA No. Absent Day 1" <> '' then begin
                                if GrTimeAcc.Get("TA No. Absent Day 1") then begin
                                    if GrTimeAcc."Class (Absent Days)" <> GrTimeAcc."Class (Absent Days)"::Application then begin
                                        Message(TgError006);
                                        "TA No. Absent Day 1" := '';
                                    end;
                                end;
                            end;
                            if "TA No. Absent Day 1" <> '' then begin
                                if "TA No. Absent Day 2" = '' then begin
                                    "TA No. Absent Day 2" := "TA No. Absent Day 1";
                                end;
                            end;

                            CalcFields("TA Descr. Absent Day 1");
                            CalcFields("TA Descr. Absent Day 2");
                        end;
                    }
                    field("TA Descr. Absent Day 1"; "TA Descr. Absent Day 1")
                    {
                        ApplicationArea = All;
                        Caption = 'TA Descr. Absent Day 1';
                        Editable = false;

                        trigger OnDrillDown()
                        begin
                            //NOT ACTIVE BY TEMPRAS
                        end;

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            //NOT ACTIVE BY TEMPRAS
                        end;
                    }
                    field("TA No. Absent Day 2"; "TA No. Absent Day 2")
                    {
                        ApplicationArea = All;
                        Caption = 'TA No. Absent Day 2';

                        trigger OnValidate()
                        begin
                            if "TA No. Absent Day 2" <> '' then begin
                                if GrTimeAcc.Get("TA No. Absent Day 2") then begin
                                    if GrTimeAcc."Class (Absent Days)" <> GrTimeAcc."Class (Absent Days)"::Application then begin
                                        Message(TgError006);
                                        "TA No. Absent Day 2" := '';
                                    end;
                                end;
                            end;

                            CalcFields("TA Descr. Absent Day 1");
                            CalcFields("TA Descr. Absent Day 2");
                        end;
                    }
                    field("TA Descr. Absent Day 2"; "TA Descr. Absent Day 2")
                    {
                        ApplicationArea = All;
                        Caption = 'TA Descr. Absent Day 2';
                        Editable = false;

                        trigger OnDrillDown()
                        begin
                            //NOT ACTIVE BY TEMPRAS
                        end;

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            //NOT ACTIVE BY TEMPRAS
                        end;
                    }
                }
                group(Control1000000006)
                {
                    ShowCaption = false;
                    Visible = GbTimeAccount;
                    field("TA No. Workflow"; "TA No. Workflow")
                    {
                        ApplicationArea = All;

                        trigger OnValidate()
                        begin
                            CalcFields("TA Desc. Workflow");
                        end;
                    }
                    field("TA Desc. Workflow"; "TA Desc. Workflow")
                    {
                        ApplicationArea = All;
                        Editable = false;

                        trigger OnDrillDown()
                        begin
                            //NOT ACTIVE BY TEMPRAS
                        end;

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            //NOT ACTIVE BY TEMPRAS
                        end;
                    }
                    field("TA Value Workflow"; "TA Value Workflow")
                    {
                        ApplicationArea = All;
                    }
                }
                field(Comment; Comment)
                {
                    ApplicationArea = All;
                }
                field("Entry Date"; "Entry Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Entry Time"; "Entry Time")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Created by User No."; "Created by User No.")
                {
                    ApplicationArea = All;
                    Editable = false;

                    trigger OnDrillDown()
                    begin
                        //NOT ACTIVE BY TEMPRAS
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        //NOT ACTIVE BY TEMPRAS
                    end;
                }
                field("Status Appl. Management"; "Status Appl. Management")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(GnBalTotal; GnBalTotal)
                {
                    ApplicationArea = All;
                    Caption = 'Balance Total';
                    Editable = false;
                }
                field(GnTarifVac; GnTarifVac)
                {
                    ApplicationArea = All;
                    Caption = 'Standard Vacation';
                    Editable = false;
                }
                field(GnTarifVacCarFwd; GnTarifVacCarFwd)
                {
                    ApplicationArea = All;
                    Caption = 'Value Car. Fwd. from Previous Year';
                    Editable = false;
                }
                field(GnTarifVacTaken; GnTarifVacTaken)
                {
                    ApplicationArea = All;
                    Caption = 'taken until today';
                    Editable = false;
                }
                field(GnTarifVacPlanned; GnTarifVacPlanned)
                {
                    ApplicationArea = All;
                    Caption = 'planned in the future';
                    Editable = false;
                }
                field(GnTarifVacAppl; GnTarifVacAppl)
                {
                    ApplicationArea = All;
                    Caption = 'Application';
                    Editable = false;
                }
                field(GnRemVacPlanned; GnRemVacPlanned)
                {
                    ApplicationArea = All;
                    Caption = 'Rem. Vac. End of Year';
                    Editable = false;
                }
            }
            group("Stand-In/Superiors 1/2")
            {
                Caption = 'Stand-In/Superiors 1/2';
                group("Stand-In 1")
                {
                    Caption = 'Stand-In 1';
                    field("Stand-In No. 1"; "Stand-In No. 1")
                    {
                        ApplicationArea = All;
                        Editable = GIDSTANDINNO1;

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            if GIDSTANDINNO1 then begin
                                "Stand-In No. 1" := LookupEmployee("Stand-In No. 1", true, false);
                                if "Stand-In No. 1" <> '' then begin
                                    CalcFields("Stand-In Name 1");
                                    "Stand-In No. 1 mandatory" := false;
                                    "Stand-In No. 1 optional" := true;
                                end else begin
                                    "Stand-In No. 1" := xRec."Stand-In No. 1";
                                    "Stand-In Name 1" := xRec."Stand-In Name 1";
                                    "Stand-In No. 1 mandatory" := xRec."Stand-In No. 1 mandatory";
                                    "Stand-In No. 1 optional" := xRec."Stand-In No. 1 optional";
                                end;
                            end;

                            WorkFlowLineCheck;
                        end;

                        trigger OnValidate()
                        begin
                            if "Stand-In No. 1" <> '' then begin
                                if ReadEmployee("Stand-In No. 1", true, false) then begin
                                    CalcFields("Stand-In Name 1");
                                    "Stand-In No. 1 mandatory" := false;
                                    "Stand-In No. 1 optional" := true;
                                end else begin
                                    "Stand-In No. 1" := xRec."Stand-In No. 1";
                                    "Stand-In Name 1" := xRec."Stand-In Name 1";
                                    "Stand-In No. 1 mandatory" := xRec."Stand-In No. 1 mandatory";
                                    "Stand-In No. 1 optional" := xRec."Stand-In No. 1 optional";
                                end;
                            end else begin
                                "Stand-In Name 1" := '';
                                "Stand-In No. 1 mandatory" := false;
                                "Stand-In No. 1 optional" := false;
                            end;

                            WorkFlowLineCheck;
                        end;
                    }
                    field("Stand-In Name 1"; "Stand-In Name 1")
                    {
                        ApplicationArea = All;

                        trigger OnDrillDown()
                        begin
                            //NOT ACTIVE BY TEMPRAS
                        end;
                    }
                    field("Stand-In Confirmation y 1"; "Stand-In Confirmation y 1")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("Stand-In Confirmation n 1"; "Stand-In Confirmation n 1")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("Comment on Stand-In 1"; "Comment on Stand-In 1")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("Stand-In Date 1"; "Stand-In Date 1")
                    {
                        ApplicationArea = All;
                    }
                }
                group("Stand-In 2")
                {
                    Caption = 'Stand-In 2';
                    field("Stand-In No. 2"; "Stand-In No. 2")
                    {
                        ApplicationArea = All;
                        Editable = GIDSTANDINNO2;

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            if GIDSTANDINNO2 then begin
                                "Stand-In No. 2" := LookupEmployee("Stand-In No. 2", true, false);
                                if "Stand-In No. 2" <> '' then begin
                                    CalcFields("Stand-In Name 2");
                                    "Stand-In No. 2 mandatory" := false;
                                    "Stand-In No. 2 optional" := true;
                                end else begin
                                    "Stand-In No. 2" := xRec."Stand-In No. 2";
                                    "Stand-In Name 2" := xRec."Stand-In Name 2";
                                    "Stand-In No. 2 mandatory" := xRec."Stand-In No. 2 mandatory";
                                    "Stand-In No. 2 optional" := xRec."Stand-In No. 2 optional";
                                end;
                            end;

                            WorkFlowLineCheck;
                        end;

                        trigger OnValidate()
                        begin
                            if "Stand-In No. 2" <> '' then begin
                                if ReadEmployee("Stand-In No. 2", true, false) then begin
                                    CalcFields("Stand-In Name 2");
                                    "Stand-In No. 2 mandatory" := false;
                                    "Stand-In No. 2 optional" := true;
                                end else begin
                                    "Stand-In No. 2" := xRec."Stand-In No. 2";
                                    "Stand-In Name 2" := xRec."Stand-In Name 2";
                                    "Stand-In No. 2 mandatory" := xRec."Stand-In No. 2 mandatory";
                                    "Stand-In No. 2 optional" := xRec."Stand-In No. 2 optional";
                                end;
                            end else begin
                                "Stand-In Name 2" := '';
                                "Stand-In No. 2 mandatory" := false;
                                "Stand-In No. 2 optional" := false;
                            end;

                            WorkFlowLineCheck;
                        end;
                    }
                    field("Stand-In Name 2"; "Stand-In Name 2")
                    {
                        ApplicationArea = All;

                        trigger OnDrillDown()
                        begin
                            //NOT ACTIVE BY TEMPRAS
                        end;
                    }
                    field("Stand-In Confirmation y 2"; "Stand-In Confirmation y 2")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("Stand-In Confirmation n 2"; "Stand-In Confirmation n 2")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("Comment on Stand-In 2"; "Comment on Stand-In 2")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("Stand-In Date 2"; "Stand-In Date 2")
                    {
                        ApplicationArea = All;
                    }
                }
                group("Superior 1")
                {
                    Caption = 'Superior 1';
                    field("Superior No. 1"; "Superior No. 1")
                    {
                        ApplicationArea = All;
                        Editable = GIDSUPERIORNO1;

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            if GIDSUPERIORNO1 then begin
                                "Superior No. 1" := LookupEmployee("Superior No. 1", false, true);
                                if "Superior No. 1" <> '' then begin
                                    CalcFields("Superior Name 1");
                                    "Superior No. 1 mandatory" := false;
                                    "Superior No. 1 optional" := true;
                                end else begin
                                    "Superior No. 1" := xRec."Superior No. 1";
                                    "Superior Name 1" := xRec."Superior Name 1";
                                    "Superior No. 1 mandatory" := xRec."Superior No. 1 mandatory";
                                    "Superior No. 1 optional" := xRec."Superior No. 1 optional";
                                end;
                            end;

                            WorkFlowLineCheck;
                        end;

                        trigger OnValidate()
                        begin
                            if "Superior No. 1" <> '' then begin
                                if ReadEmployee("Superior No. 1", true, false) then begin
                                    CalcFields("Superior Name 1");
                                    "Superior No. 1 mandatory" := false;
                                    "Superior No. 1 optional" := true;
                                end else begin
                                    "Superior No. 1" := xRec."Superior No. 1";
                                    "Superior Name 1" := xRec."Superior Name 1";
                                    "Superior No. 1 mandatory" := xRec."Superior No. 1 mandatory";
                                    "Superior No. 1 optional" := xRec."Superior No. 1 optional";
                                end;
                            end else begin
                                "Superior Name 1" := '';
                                "Superior No. 1 mandatory" := false;
                                "Superior No. 1 optional" := false;
                            end;

                            WorkFlowLineCheck;
                        end;
                    }
                    field("Superior Name 1"; "Superior Name 1")
                    {
                        ApplicationArea = All;

                        trigger OnDrillDown()
                        begin
                            //NOT ACTIVE BY TEMPRAS
                        end;
                    }
                    field("Superior Confirmation y 1"; "Superior Confirmation y 1")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("Superior Confirmation n 1"; "Superior Confirmation n 1")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("Comment on Superior 1"; "Comment on Superior 1")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("Superior Date 1"; "Superior Date 1")
                    {
                        ApplicationArea = All;
                    }
                }
                group("Superior 2")
                {
                    Caption = 'Superior 2';
                    field("Superior No. 2"; "Superior No. 2")
                    {
                        ApplicationArea = All;
                        Editable = GIDSUPERIORNO2;

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            if GIDSUPERIORNO2 then begin
                                "Superior No. 2" := LookupEmployee("Superior No. 2", false, true);
                                if "Superior No. 2" <> '' then begin
                                    CalcFields("Superior Name 2");
                                    "Superior No. 2 mandatory" := false;
                                    "Superior No. 2 optional" := true;
                                end else begin
                                    "Superior No. 2" := xRec."Superior No. 2";
                                    "Superior Name 2" := xRec."Superior Name 2";
                                    "Superior No. 2 mandatory" := xRec."Superior No. 2 mandatory";
                                    "Superior No. 2 optional" := xRec."Superior No. 2 optional";
                                end;
                            end;

                            WorkFlowLineCheck;
                        end;

                        trigger OnValidate()
                        begin
                            if "Superior No. 2" <> '' then begin
                                if ReadEmployee("Superior No. 2", true, false) then begin
                                    CalcFields("Superior Name 2");
                                    "Superior No. 2 mandatory" := false;
                                    "Superior No. 2 optional" := true;
                                end else begin
                                    "Superior No. 2" := xRec."Superior No. 2";
                                    "Superior Name 2" := xRec."Superior Name 2";
                                    "Superior No. 2 mandatory" := xRec."Superior No. 2 mandatory";
                                    "Superior No. 2 optional" := xRec."Superior No. 2 optional";
                                end;
                            end else begin
                                "Superior Name 2" := '';
                                "Superior No. 2 mandatory" := false;
                                "Superior No. 2 optional" := false;
                            end;

                            WorkFlowLineCheck;
                        end;
                    }
                    field("Superior Name 2"; "Superior Name 2")
                    {
                        ApplicationArea = All;

                        trigger OnDrillDown()
                        begin
                            //NOT ACTIVE BY TEMPRAS
                        end;
                    }
                    field("Superior Confirmation y 2"; "Superior Confirmation y 2")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("Superior Confirmation n 2"; "Superior Confirmation n 2")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("Comment on Superior 2"; "Comment on Superior 2")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("Superior Date 2"; "Superior Date 2")
                    {
                        ApplicationArea = All;
                    }
                }
            }
            group("Stand-In/Superiors 3/4")
            {
                Caption = 'Stand-In/Superiors 3/4';
                group("Stand-In 3")
                {
                    Caption = 'Stand-In 3';
                    field("Stand-In No. 3"; "Stand-In No. 3")
                    {
                        ApplicationArea = All;
                        Editable = GIDSTANDINNO3;

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            if GIDSTANDINNO3 then begin
                                "Stand-In No. 3" := LookupEmployee("Stand-In No. 3", true, false);
                                if "Stand-In No. 3" <> '' then begin
                                    CalcFields("Stand-In Name 3");
                                    "Stand-In No. 3 mandatory" := false;
                                    "Stand-In No. 3 optional" := true;
                                end else begin
                                    "Stand-In No. 3" := xRec."Stand-In No. 3";
                                    "Stand-In Name 3" := xRec."Stand-In Name 3";
                                    "Stand-In No. 3 mandatory" := xRec."Stand-In No. 3 mandatory";
                                    "Stand-In No. 3 optional" := xRec."Stand-In No. 3 optional";
                                end;
                            end;

                            WorkFlowLineCheck;
                        end;

                        trigger OnValidate()
                        begin
                            if "Stand-In No. 3" <> '' then begin
                                if ReadEmployee("Stand-In No. 3", true, false) then begin
                                    CalcFields("Stand-In Name 3");
                                    "Stand-In No. 3 mandatory" := false;
                                    "Stand-In No. 3 optional" := true;
                                end else begin
                                    "Stand-In No. 3" := xRec."Stand-In No. 3";
                                    "Stand-In Name 3" := xRec."Stand-In Name 3";
                                    "Stand-In No. 3 mandatory" := xRec."Stand-In No. 3 mandatory";
                                    "Stand-In No. 3 optional" := xRec."Stand-In No. 3 optional";
                                end;
                            end else begin
                                "Stand-In Name 3" := '';
                                "Stand-In No. 3 mandatory" := false;
                                "Stand-In No. 3 optional" := false;
                            end;

                            WorkFlowLineCheck;
                        end;
                    }
                    field("Stand-In Name 3"; "Stand-In Name 3")
                    {
                        ApplicationArea = All;

                        trigger OnDrillDown()
                        begin
                            //NOT ACTIVE BY TEMPRAS
                        end;
                    }
                    field("Stand-In Confirmation y 3"; "Stand-In Confirmation y 3")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("Stand-In Confirmation n 3"; "Stand-In Confirmation n 3")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("Comment on Stand-In 3"; "Comment on Stand-In 3")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("Stand-In Date 3"; "Stand-In Date 3")
                    {
                        ApplicationArea = All;
                    }
                }
                group(Control1113500071)
                {
                    Caption = 'Stand-In 3';
                    field("Stand-In No. 4"; "Stand-In No. 4")
                    {
                        ApplicationArea = All;
                        Editable = GIDSTANDINNO4;

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            if GIDSTANDINNO4 then begin
                                "Stand-In No. 4" := LookupEmployee("Stand-In No. 4", true, false);
                                if "Stand-In No. 4" <> '' then begin
                                    CalcFields("Stand-In Name 4");
                                    "Stand-In No. 4 mandatory" := false;
                                    "Stand-In No. 4 optional" := true;
                                end else begin
                                    "Stand-In No. 4" := xRec."Stand-In No. 4";
                                    "Stand-In Name 4" := xRec."Stand-In Name 4";
                                    "Stand-In No. 4 mandatory" := xRec."Stand-In No. 4 mandatory";
                                    "Stand-In No. 4 optional" := xRec."Stand-In No. 4 optional";
                                end;
                            end;

                            WorkFlowLineCheck;
                        end;

                        trigger OnValidate()
                        begin
                            if "Stand-In No. 4" <> '' then begin
                                if ReadEmployee("Stand-In No. 4", true, false) then begin
                                    CalcFields("Stand-In Name 4");
                                    "Stand-In No. 4 mandatory" := false;
                                    "Stand-In No. 4 optional" := true;
                                end else begin
                                    "Stand-In No. 4" := xRec."Stand-In No. 4";
                                    "Stand-In Name 4" := xRec."Stand-In Name 4";
                                    "Stand-In No. 4 mandatory" := xRec."Stand-In No. 4 mandatory";
                                    "Stand-In No. 4 optional" := xRec."Stand-In No. 4 optional";
                                end;
                            end else begin
                                "Stand-In Name 4" := '';
                                "Stand-In No. 4 mandatory" := false;
                                "Stand-In No. 4 optional" := false;
                            end;

                            WorkFlowLineCheck;
                        end;
                    }
                    field("Stand-In Name 4"; "Stand-In Name 4")
                    {
                        ApplicationArea = All;

                        trigger OnDrillDown()
                        begin
                            //NOT ACTIVE BY TEMPRAS
                        end;
                    }
                    field("Stand-In Confirmation y 4"; "Stand-In Confirmation y 4")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("Stand-In Confirmation n 4"; "Stand-In Confirmation n 4")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("Comment on Stand-In 4"; "Comment on Stand-In 4")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("Stand-In Date 4"; "Stand-In Date 4")
                    {
                        ApplicationArea = All;
                    }
                }
                group("Superior 4")
                {
                    Caption = 'Superior 4';
                    field("Superior No. 3"; "Superior No. 3")
                    {
                        ApplicationArea = All;
                        Editable = GIDSUPERIORNO3;

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            if GIDSUPERIORNO3 then begin
                                "Superior No. 3" := LookupEmployee("Superior No. 3", false, true);
                                if "Superior No. 3" <> '' then begin
                                    CalcFields("Superior Name 3");
                                    "Superior No. 3 mandatory" := false;
                                    "Superior No. 3 optional" := true;
                                end else begin
                                    "Superior No. 3" := xRec."Superior No. 3";
                                    "Superior Name 3" := xRec."Superior Name 3";
                                    "Superior No. 3 mandatory" := xRec."Superior No. 3 mandatory";
                                    "Superior No. 3 optional" := xRec."Superior No. 3 optional";
                                end;
                            end;

                            WorkFlowLineCheck;
                        end;

                        trigger OnValidate()
                        begin
                            if "Superior No. 3" <> '' then begin
                                if ReadEmployee("Superior No. 3", true, false) then begin
                                    CalcFields("Superior Name 3");
                                    "Superior No. 3 mandatory" := false;
                                    "Superior No. 3 optional" := true;
                                end else begin
                                    "Superior No. 3" := xRec."Superior No. 3";
                                    "Superior Name 3" := xRec."Superior Name 3";
                                    "Superior No. 3 mandatory" := xRec."Superior No. 3 mandatory";
                                    "Superior No. 3 optional" := xRec."Superior No. 3 optional";
                                end;
                            end else begin
                                "Superior Name 3" := '';
                                "Superior No. 3 mandatory" := false;
                                "Superior No. 3 optional" := false;
                            end;

                            WorkFlowLineCheck;
                        end;
                    }
                    field("Superior Name 3"; "Superior Name 3")
                    {
                        ApplicationArea = All;

                        trigger OnDrillDown()
                        begin
                            //NOT ACTIVE BY TEMPRAS
                        end;
                    }
                    field("Superior Confirmation y 3"; "Superior Confirmation y 3")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("Superior Confirmation n 3"; "Superior Confirmation n 3")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("Comment on Superior 3"; "Comment on Superior 3")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("Superior Date 3"; "Superior Date 3")
                    {
                        ApplicationArea = All;
                    }
                }
                group(Control1113500057)
                {
                    Caption = 'Superior 4';
                    field("Superior No. 4"; "Superior No. 4")
                    {
                        ApplicationArea = All;
                        Editable = GIDSUPERIORNO4;

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            if GIDSUPERIORNO4 then begin
                                "Superior No. 4" := LookupEmployee("Superior No. 4", false, true);
                                if "Superior No. 4" <> '' then begin
                                    CalcFields("Superior Name 4");
                                    "Superior No. 4 mandatory" := false;
                                    "Superior No. 4 optional" := true;
                                end else begin
                                    "Superior No. 4" := xRec."Superior No. 4";
                                    "Superior Name 4" := xRec."Superior Name 4";
                                    "Superior No. 4 mandatory" := xRec."Superior No. 4 mandatory";
                                    "Superior No. 4 optional" := xRec."Superior No. 4 optional";
                                end;
                            end;

                            WorkFlowLineCheck;
                        end;

                        trigger OnValidate()
                        begin
                            if "Superior No. 4" <> '' then begin
                                if ReadEmployee("Superior No. 4", true, false) then begin
                                    CalcFields("Superior Name 4");
                                    "Superior No. 4 mandatory" := false;
                                    "Superior No. 4 optional" := true;
                                end else begin
                                    "Superior No. 4" := xRec."Superior No. 4";
                                    "Superior Name 4" := xRec."Superior Name 4";
                                    "Superior No. 4 mandatory" := xRec."Superior No. 4 mandatory";
                                    "Superior No. 4 optional" := xRec."Superior No. 4 optional";
                                end;
                            end else begin
                                "Superior Name 4" := '';
                                "Superior No. 4 mandatory" := false;
                                "Superior No. 4 optional" := false;
                            end;

                            WorkFlowLineCheck;
                        end;
                    }
                    field("Superior Name 4"; "Superior Name 4")
                    {
                        ApplicationArea = All;

                        trigger OnDrillDown()
                        begin
                            //NOT ACTIVE BY TEMPRAS
                        end;
                    }
                    field("Superior Confirmation y 4"; "Superior Confirmation y 4")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("Superior Confirmation n 4"; "Superior Confirmation n 4")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("Comment on Superior 4"; "Comment on Superior 4")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("Superior Date 4"; "Superior Date 4")
                    {
                        ApplicationArea = All;
                    }
                }
            }
            group(Control1113500108)
            {
                Caption = 'Stand-In/Superiors 3/4';
                group("Stand-In 5")
                {
                    Caption = 'Stand-In 5';
                    field("Stand-In No. 5"; "Stand-In No. 5")
                    {
                        ApplicationArea = All;
                        Editable = GIDSTANDINNO5;

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            if GIDSTANDINNO5 then begin
                                "Stand-In No. 5" := LookupEmployee("Stand-In No. 5", true, false);
                                if "Stand-In No. 5" <> '' then begin
                                    CalcFields("Stand-In Name 5");
                                    "Stand-In No. 5 mandatory" := false;
                                    "Stand-In No. 5 optional" := true;
                                end else begin
                                    "Stand-In No. 5" := xRec."Stand-In No. 5";
                                    "Stand-In Name 5" := xRec."Stand-In Name 5";
                                    "Stand-In No. 5 mandatory" := xRec."Stand-In No. 5 mandatory";
                                    "Stand-In No. 5 optional" := xRec."Stand-In No. 5 optional";
                                end;
                            end;

                            WorkFlowLineCheck;
                        end;

                        trigger OnValidate()
                        begin
                            if "Stand-In No. 5" <> '' then begin
                                if ReadEmployee("Stand-In No. 5", true, false) then begin
                                    CalcFields("Stand-In Name 5");
                                    "Stand-In No. 5 mandatory" := false;
                                    "Stand-In No. 5 optional" := true;
                                end else begin
                                    "Stand-In No. 5" := xRec."Stand-In No. 5";
                                    "Stand-In Name 5" := xRec."Stand-In Name 5";
                                    "Stand-In No. 5 mandatory" := xRec."Stand-In No. 5 mandatory";
                                    "Stand-In No. 5 optional" := xRec."Stand-In No. 5 optional";
                                end;
                            end else begin
                                "Stand-In Name 5" := '';
                                "Stand-In No. 5 mandatory" := false;
                                "Stand-In No. 5 optional" := false;
                            end;

                            WorkFlowLineCheck;
                        end;
                    }
                    field("Stand-In Name 5"; "Stand-In Name 5")
                    {
                        ApplicationArea = All;

                        trigger OnDrillDown()
                        begin
                            //NOT ACTIVE BY TEMPRAS
                        end;
                    }
                    field("Stand-In Confirmation y 5"; "Stand-In Confirmation y 5")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("Stand-In Confirmation n 5"; "Stand-In Confirmation n 5")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("Comment on Stand-In 5"; "Comment on Stand-In 5")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("Stand-In Date 5"; "Stand-In Date 5")
                    {
                        ApplicationArea = All;
                    }
                }
                group(Control1113500100)
                {
                    Caption = 'Stand-In 5';
                    field("Stand-In No. 6"; "Stand-In No. 6")
                    {
                        ApplicationArea = All;
                        Editable = GIDSTANDINNO6;

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            if GIDSTANDINNO6 then begin
                                "Stand-In No. 6" := LookupEmployee("Stand-In No. 6", true, false);
                                if "Stand-In No. 6" <> '' then begin
                                    CalcFields("Stand-In Name 6");
                                    "Stand-In No. 6 mandatory" := false;
                                    "Stand-In No. 6 optional" := true;
                                end else begin
                                    "Stand-In No. 6" := xRec."Stand-In No. 6";
                                    "Stand-In Name 6" := xRec."Stand-In Name 6";
                                    "Stand-In No. 6 mandatory" := xRec."Stand-In No. 6 mandatory";
                                    "Stand-In No. 6 optional" := xRec."Stand-In No. 6 optional";
                                end;
                            end;

                            WorkFlowLineCheck;
                        end;

                        trigger OnValidate()
                        begin
                            if "Stand-In No. 6" <> '' then begin
                                if ReadEmployee("Stand-In No. 6", true, false) then begin
                                    CalcFields("Stand-In Name 6");
                                    "Stand-In No. 6 mandatory" := false;
                                    "Stand-In No. 6 optional" := true;
                                end else begin
                                    "Stand-In No. 6" := xRec."Stand-In No. 6";
                                    "Stand-In Name 6" := xRec."Stand-In Name 6";
                                    "Stand-In No. 6 mandatory" := xRec."Stand-In No. 6 mandatory";
                                    "Stand-In No. 6 optional" := xRec."Stand-In No. 6 optional";
                                end;
                            end else begin
                                "Stand-In Name 6" := '';
                                "Stand-In No. 6 mandatory" := false;
                                "Stand-In No. 6 optional" := false;
                            end;

                            WorkFlowLineCheck;
                        end;
                    }
                    field("Stand-In Name 6"; "Stand-In Name 6")
                    {
                        ApplicationArea = All;

                        trigger OnDrillDown()
                        begin
                            //NOT ACTIVE BY TEMPRAS
                        end;
                    }
                    field("Stand-In Confirmation y 6"; "Stand-In Confirmation y 6")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("Stand-In Confirmation n 6"; "Stand-In Confirmation n 6")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("Comment on Stand-In 6"; "Comment on Stand-In 6")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("Stand-In Date 6"; "Stand-In Date 6")
                    {
                        ApplicationArea = All;
                    }
                }
                group("Superior 6")
                {
                    Caption = 'Superior 6';
                    field("Superior No. 5"; "Superior No. 5")
                    {
                        ApplicationArea = All;
                        Editable = GIDSUPERIORNO5;

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            if GIDSUPERIORNO5 then begin
                                "Superior No. 5" := LookupEmployee("Superior No. 5", false, true);
                                if "Superior No. 5" <> '' then begin
                                    CalcFields("Superior Name 5");
                                    "Superior No. 5 mandatory" := false;
                                    "Superior No. 5 optional" := true;
                                end else begin
                                    "Superior No. 5" := xRec."Superior No. 5";
                                    "Superior Name 5" := xRec."Superior Name 5";
                                    "Superior No. 5 mandatory" := xRec."Superior No. 5 mandatory";
                                    "Superior No. 5 optional" := xRec."Superior No. 5 optional";
                                end;
                            end;

                            WorkFlowLineCheck;
                        end;

                        trigger OnValidate()
                        begin
                            if "Superior No. 5" <> '' then begin
                                if ReadEmployee("Superior No. 5", true, false) then begin
                                    CalcFields("Superior Name 5");
                                    "Superior No. 5 mandatory" := false;
                                    "Superior No. 5 optional" := true;
                                end else begin
                                    "Superior No. 5" := xRec."Superior No. 5";
                                    "Superior Name 5" := xRec."Superior Name 5";
                                    "Superior No. 5 mandatory" := xRec."Superior No. 5 mandatory";
                                    "Superior No. 5 optional" := xRec."Superior No. 5 optional";
                                end;
                            end else begin
                                "Superior Name 5" := '';
                                "Superior No. 5 mandatory" := false;
                                "Superior No. 5 optional" := false;
                            end;

                            WorkFlowLineCheck;
                        end;
                    }
                    field("Superior Name 5"; "Superior Name 5")
                    {
                        ApplicationArea = All;

                        trigger OnDrillDown()
                        begin
                            //NOT ACTIVE BY TEMPRAS
                        end;
                    }
                    field("Superior Confirmation y 5"; "Superior Confirmation y 5")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("Superior Confirmation n 5"; "Superior Confirmation n 5")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("Comment on Superior 5"; "Comment on Superior 5")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("Superior Date 5"; "Superior Date 5")
                    {
                        ApplicationArea = All;
                    }
                }
                group(Control1113500086)
                {
                    Caption = 'Superior 6';
                    field("Superior No. 6"; "Superior No. 6")
                    {
                        ApplicationArea = All;
                        Editable = GIDSUPERIORNO6;

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            if GIDSUPERIORNO6 then begin
                                "Superior No. 6" := LookupEmployee("Superior No. 6", false, true);
                                if "Superior No. 6" <> '' then begin
                                    CalcFields("Superior Name 6");
                                    "Superior No. 6 mandatory" := false;
                                    "Superior No. 6 optional" := true;
                                end else begin
                                    "Superior No. 6" := xRec."Superior No. 6";
                                    "Superior Name 6" := xRec."Superior Name 6";
                                    "Superior No. 6 mandatory" := xRec."Superior No. 6 mandatory";
                                    "Superior No. 6 optional" := xRec."Superior No. 6 optional";
                                end;
                            end;

                            WorkFlowLineCheck;
                        end;

                        trigger OnValidate()
                        begin
                            if "Superior No. 6" <> '' then begin
                                if ReadEmployee("Superior No. 6", true, false) then begin
                                    CalcFields("Superior Name 6");
                                    "Superior No. 6 mandatory" := false;
                                    "Superior No. 6 optional" := true;
                                end else begin
                                    "Superior No. 6" := xRec."Superior No. 6";
                                    "Superior Name 6" := xRec."Superior Name 6";
                                    "Superior No. 6 mandatory" := xRec."Superior No. 6 mandatory";
                                    "Superior No. 6 optional" := xRec."Superior No. 6 optional";
                                end;
                            end else begin
                                "Superior Name 6" := '';
                                "Superior No. 6 mandatory" := false;
                                "Superior No. 6 optional" := false;
                            end;

                            WorkFlowLineCheck;
                        end;
                    }
                    field("Superior Name 6"; "Superior Name 6")
                    {
                        ApplicationArea = All;

                        trigger OnDrillDown()
                        begin
                            //NOT ACTIVE BY TEMPRAS
                        end;
                    }
                    field("Superior Confirmation y 6"; "Superior Confirmation y 6")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("Superior Confirmation n 6"; "Superior Confirmation n 6")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("Comment on Superior 6"; "Comment on Superior 6")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("Superior Date 6"; "Superior Date 6")
                    {
                        ApplicationArea = All;
                    }
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("Absent Day / Time Account")
                {
                    ApplicationArea = All;
                    Caption = 'Absent Day / Time Account';
                    Enabled = GbPermissionEnabled;
                    Image = Change;
                    Promoted = true;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        GbTimeAccount := not GbTimeAccount;

                        if GbTimeAccount then begin
                            "TA No. Absent Day 1" := '';
                            "TA No. Absent Day 2" := '';
                        end else begin
                            "TA No. Workflow" := '';
                            "TA Value Workflow" := 0;
                        end;
                    end;
                }
            }
        }
    }

    trigger OnDeleteRecord(): Boolean
    begin
        Error(TgError005);
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    var
        LbFlag: Boolean;
        LbFlag1: Boolean;
        LbFound: Boolean;
    begin
        if GbTimeAccount then begin
            if ("TA No. Workflow" = '') and ("TA Value Workflow" = 0) then begin
                Error(TgError008);
            end;
        end else begin
            if ("TA No. Absent Day 1" = '') and ("TA No. Absent Day 2" = '') then begin
                Error(TgError003);
            end;
        end;

        if ("Stand-In No. 1" = '') and
           ("Stand-In No. 2" = '') and
           ("Stand-In No. 3" = '') and
           ("Stand-In No. 4" = '') and
           ("Stand-In No. 5" = '') and
           ("Stand-In No. 6" = '') and
           ("Superior No. 1" = '') and
           ("Superior No. 2" = '') and
           ("Superior No. 3" = '') and
           ("Superior No. 5" = '') and
           ("Superior No. 6" = '') then begin
            Error(TgError011);
        end;

        if ("From Date" < GrSetup."GE/Begin of Current Year") or ("To Date" < GrSetup."GE/Begin of Current Year") then begin
            Error(TgError021);
        end;

        if GbTimeAccount then begin
            if "TA No. Workflow" <> '' then begin
                if GrTimeAcc.Get("TA No. Workflow") then begin
                    if (GrTimeAcc."AT-Wf Create Remark mandatory") and (Comment = '') then begin
                        Error(TgError032);
                    end;
                end;
            end;
        end else begin
            if "TA No. Absent Day 1" <> '' then begin
                if GrTimeAcc.Get("TA No. Absent Day 1") then begin
                    if (GrTimeAcc."AT-Wf Create Remark mandatory") and (Comment = '') then begin
                        Error(TgError032);
                    end;
                end;
            end;
            if "TA No. Absent Day 2" <> '' then begin
                if GrTimeAcc.Get("TA No. Absent Day 2") then begin
                    if (GrTimeAcc."AT-Wf Create Remark mandatory") and (Comment = '') then begin
                        Error(TgError032);
                    end;
                end;
            end;
        end;

        LbFlag := false;
        LbFlag1 := false;
        if GrEmployee.Get("Employee No.") then begin
            if "TA No. Absent Day 1" <> '' then begin
                if GrTimeAcc.Get("TA No. Absent Day 1") then begin
                    if GrTimeAcc."AT-Workflow Cancel" then begin
                        GrTimePlan.Reset;
                        GrTimePlan.SetRange(GrTimePlan."Employee No.", GrEmployee."No.");
                        GrTimePlan.SetRange(GrTimePlan."Current Date", "From Date", "To Date");
                        if GrTimePlan.Find('-') then begin
                            repeat
                                if GrTimePlan."TA No. Absent Day 1" <> '' then begin
                                    if GrTimePlan."TA No. Absent Day 1" <> GrTimeAcc."TA No. Dest/AT Appl. Cancel" then begin
                                        LbFlag := true;
                                    end;
                                end;
                            until (GrTimePlan.Next = 0) or (LbFlag);
                        end;

                        LbFound := false;
                        GrTimePlan.Reset;
                        GrTimePlan.SetRange(GrTimePlan."Employee No.", GrEmployee."No.");
                        GrTimePlan.SetRange(GrTimePlan."Current Date", "From Date", "To Date");
                        if GrTimePlan.Find('-') then begin
                            repeat
                                if GrTimePlan."TA No. Absent Day 1" = GrTimeAcc."TA No. Dest/AT Appl. Cancel" then begin
                                    LbFound := true;
                                end;
                            until (GrTimePlan.Next = 0);
                        end;

                        if not LbFound then begin
                            LbFlag := true;
                        end;
                    end else begin
                        GrTimePlan.Reset;
                        GrTimePlan.SetRange(GrTimePlan."Employee No.", GrEmployee."No.");
                        GrTimePlan.SetRange(GrTimePlan."Current Date", "From Date", "To Date");
                        if GrTimePlan.Find('-') then begin
                            repeat
                                if GrTimePlan."TA No. Absent Day 1" <> '' then begin
                                    LbFlag1 := true;
                                end;
                            until (GrTimePlan.Next = 0) or (LbFlag1);
                        end;
                    end;
                end;
            end;
            if not LbFlag then begin
                if "TA No. Absent Day 2" <> '' then begin
                    if GrTimeAcc.Get("TA No. Absent Day 2") then begin
                        if GrTimeAcc."AT-Workflow Cancel" then begin
                            LbFlag := false;
                            GrTimePlan.Reset;
                            GrTimePlan.SetRange(GrTimePlan."Employee No.", GrEmployee."No.");
                            GrTimePlan.SetRange(GrTimePlan."Current Date", "From Date", "To Date");
                            if GrTimePlan.Find('-') then begin
                                repeat
                                    if GrTimePlan."TA No. Absent Day 2" <> '' then begin
                                        if GrTimePlan."TA No. Absent Day 2" <> GrTimeAcc."TA No. Dest/AT Appl. Cancel" then begin
                                            LbFlag := true;
                                        end;
                                    end;
                                until (GrTimePlan.Next = 0) or (LbFlag);
                            end;

                            LbFound := false;
                            GrTimePlan.Reset;
                            GrTimePlan.SetRange(GrTimePlan."Employee No.", GrEmployee."No.");
                            GrTimePlan.SetRange(GrTimePlan."Current Date", "From Date", "To Date");
                            if GrTimePlan.Find('-') then begin
                                repeat
                                    if GrTimePlan."TA No. Absent Day 2" = GrTimeAcc."TA No. Dest/AT Appl. Cancel" then begin
                                        LbFound := true;
                                    end;
                                until (GrTimePlan.Next = 0);
                            end;

                            if not LbFound then begin
                                LbFlag := true;
                            end;
                        end else begin
                            GrTimePlan.Reset;
                            GrTimePlan.SetRange(GrTimePlan."Employee No.", GrEmployee."No.");
                            GrTimePlan.SetRange(GrTimePlan."Current Date", "From Date", "To Date");
                            if GrTimePlan.Find('-') then begin
                                repeat
                                    if GrTimePlan."TA No. Absent Day 2" <> '' then begin
                                        LbFlag1 := true;
                                    end;
                                until (GrTimePlan.Next = 0) or (LbFlag1);
                            end;
                        end;
                    end;
                end;
            end;

            if LbFlag then begin
                Error(TgError030);
            end;

            if LbFlag1 then begin
                Error(TgError031);
            end
        end;

        if not Confirm(TgText005, false) then begin
            Error(TgText006);
        end;

        if GoLicenseType = GoLicenseType::"Limited User" then begin
            if GbTimeAccount then begin
                GuSoftTermServices.TimeAccApplicationSave("Employee No.", "From Date", "To Date", "TA No. Workflow", "TA Value Workflow",
                  Comment, GbError, GtError);
            end else begin
                GuSoftTermServices.VacApplicationSave("Employee No.", "From Date", "To Date", "TA No. Absent Day 1", "TA No. Absent Day 2",
                  Comment, GbError, GtError);
            end;

            if GtError <> '' then begin
                if GbError then begin
                    Error(GtError);
                end else begin
                    Message(GtError);
                end;
            end;

            if GrSetup2."CC/ST LimitedUser w.Message" then begin
                Message(TgText100);
            end;
            exit(false);
        end;
    end;

    trigger OnModifyRecord(): Boolean
    begin
        Error(TgError004);
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    var
        LbFlag: Boolean;
    begin
        CalcFields(Name);

        GrEmplFieldLine.Reset;
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.", "Employee No.");
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.", TgConstWORKFLOW);
        if GrEmplFieldLine.Find('-') then begin
            if GrEmplFieldLine."Stand-In No. 1" <> '' then begin
                if GrEmployee.Get(GrEmplFieldLine."Stand-In No. 1") then begin
                    "Stand-In No. 1" := GrEmplFieldLine."Stand-In No. 1";
                    CalcFields("Stand-In Name 1");
                    if GrEmplFieldLine."Stand-In No. 1 mandatory" then begin
                        "Stand-In No. 1 mandatory" := true;
                    end else begin
                        if GrEmplFieldLine."Stand-In No. 1 optional" then begin
                            "Stand-In No. 1 optional" := true;
                        end else begin
                            "Stand-In No. 1 mandatory" := true;
                        end;
                    end;
                end;
            end;
            if GrEmplFieldLine."Stand-In No. 2" <> '' then begin
                if GrEmployee.Get(GrEmplFieldLine."Stand-In No. 2") then begin
                    "Stand-In No. 2" := GrEmplFieldLine."Stand-In No. 2";
                    CalcFields("Stand-In Name 2");
                    if GrEmplFieldLine."Stand-In No. 2 mandatory" then begin
                        "Stand-In No. 2 mandatory" := true;
                    end else begin
                        if GrEmplFieldLine."Stand-In No. 2 optional" then begin
                            "Stand-In No. 2 optional" := true;
                        end else begin
                            "Stand-In No. 2 mandatory" := true;
                        end;
                    end;
                end;
            end;
            if GrEmplFieldLine."Stand-In No. 3" <> '' then begin
                if GrEmployee.Get(GrEmplFieldLine."Stand-In No. 3") then begin
                    "Stand-In No. 3" := GrEmplFieldLine."Stand-In No. 3";
                    CalcFields("Stand-In Name 3");
                    if GrEmplFieldLine."Stand-In No. 3 mandatory" then begin
                        "Stand-In No. 3 mandatory" := true;
                    end else begin
                        if GrEmplFieldLine."Stand-In No. 3 optional" then begin
                            "Stand-In No. 3 optional" := true;
                        end else begin
                            "Stand-In No. 3 mandatory" := true;
                        end;
                    end;
                end;
            end;
            if GrEmplFieldLine."Stand-In No. 4" <> '' then begin
                if GrEmployee.Get(GrEmplFieldLine."Stand-In No. 4") then begin
                    "Stand-In No. 4" := GrEmplFieldLine."Stand-In No. 4";
                    CalcFields("Stand-In Name 4");
                    if GrEmplFieldLine."Stand-In No. 4 mandatory" then begin
                        "Stand-In No. 4 mandatory" := true;
                    end else begin
                        if GrEmplFieldLine."Stand-In No. 4 optional" then begin
                            "Stand-In No. 4 optional" := true;
                        end else begin
                            "Stand-In No. 4 mandatory" := true;
                        end;
                    end;
                end;
            end;
            if GrEmplFieldLine."Stand-In No. 5" <> '' then begin
                if GrEmployee.Get(GrEmplFieldLine."Stand-In No. 5") then begin
                    "Stand-In No. 5" := GrEmplFieldLine."Stand-In No. 5";
                    CalcFields("Stand-In Name 5");
                    if GrEmplFieldLine."Stand-In No. 5 mandatory" then begin
                        "Stand-In No. 5 mandatory" := true;
                    end else begin
                        if GrEmplFieldLine."Stand-In No. 5 optional" then begin
                            "Stand-In No. 5 optional" := true;
                        end else begin
                            "Stand-In No. 5 mandatory" := true;
                        end;
                    end;
                end;
            end;
            if GrEmplFieldLine."Stand-In No. 6" <> '' then begin
                if GrEmployee.Get(GrEmplFieldLine."Stand-In No. 6") then begin
                    "Stand-In No. 6" := GrEmplFieldLine."Stand-In No. 6";
                    CalcFields("Stand-In Name 6");
                    if GrEmplFieldLine."Stand-In No. 6 mandatory" then begin
                        "Stand-In No. 6 mandatory" := true;
                    end else begin
                        if GrEmplFieldLine."Stand-In No. 6 optional" then begin
                            "Stand-In No. 6 optional" := true;
                        end else begin
                            "Stand-In No. 6 mandatory" := true;
                        end;
                    end;
                end;
            end;
            if GrEmplFieldLine."Superior No. 1" <> '' then begin
                if GrEmployee.Get(GrEmplFieldLine."Superior No. 1") then begin
                    LbFlag := false;
                    if (GrEmplFieldLine."Superior No. 1" = "Stand-In No. 1") or
                       (GrEmplFieldLine."Superior No. 1" = "Stand-In No. 2") or
                       (GrEmplFieldLine."Superior No. 1" = "Stand-In No. 3") or
                       (GrEmplFieldLine."Superior No. 1" = "Stand-In No. 4") or
                       (GrEmplFieldLine."Superior No. 1" = "Stand-In No. 5") or
                       (GrEmplFieldLine."Superior No. 1" = "Stand-In No. 6") then begin
                        LbFlag := true;
                    end;
                    if not LbFlag then begin
                        "Superior No. 1" := GrEmplFieldLine."Superior No. 1";
                        CalcFields("Superior Name 1");
                        if GrEmplFieldLine."Superior No. 1 mandatory" then begin
                            "Superior No. 1 mandatory" := true;
                        end else begin
                            if GrEmplFieldLine."Superior No. 1 optional" then begin
                                "Superior No. 1 optional" := true;
                            end else begin
                                "Superior No. 1 mandatory" := true;
                            end;
                        end;
                    end;
                end;
            end;
            if GrEmplFieldLine."Superior No. 2" <> '' then begin
                if GrEmployee.Get(GrEmplFieldLine."Superior No. 2") then begin
                    LbFlag := false;
                    if (GrEmplFieldLine."Superior No. 2" = "Stand-In No. 1") or
                       (GrEmplFieldLine."Superior No. 2" = "Stand-In No. 2") or
                       (GrEmplFieldLine."Superior No. 2" = "Stand-In No. 3") or
                       (GrEmplFieldLine."Superior No. 2" = "Stand-In No. 4") or
                       (GrEmplFieldLine."Superior No. 2" = "Stand-In No. 5") or
                       (GrEmplFieldLine."Superior No. 2" = "Stand-In No. 6") then begin
                        LbFlag := true;
                    end;
                    if not LbFlag then begin
                        "Superior No. 2" := GrEmplFieldLine."Superior No. 2";
                        CalcFields("Superior Name 2");
                        if GrEmplFieldLine."Superior No. 2 mandatory" then begin
                            "Superior No. 2 mandatory" := true;
                        end else begin
                            if GrEmplFieldLine."Superior No. 2 optional" then begin
                                "Superior No. 2 optional" := true;
                            end else begin
                                "Superior No. 2 mandatory" := true;
                            end;
                        end;
                    end;
                end;
            end;
            if GrEmplFieldLine."Superior No. 3" <> '' then begin
                if GrEmployee.Get(GrEmplFieldLine."Superior No. 3") then begin
                    LbFlag := false;
                    if (GrEmplFieldLine."Superior No. 3" = "Stand-In No. 1") or
                       (GrEmplFieldLine."Superior No. 3" = "Stand-In No. 2") or
                       (GrEmplFieldLine."Superior No. 3" = "Stand-In No. 3") or
                       (GrEmplFieldLine."Superior No. 3" = "Stand-In No. 4") or
                       (GrEmplFieldLine."Superior No. 3" = "Stand-In No. 5") or
                       (GrEmplFieldLine."Superior No. 3" = "Stand-In No. 6") then begin
                        LbFlag := true;
                    end;
                    if not LbFlag then begin
                        "Superior No. 3" := GrEmplFieldLine."Superior No. 3";
                        CalcFields("Superior Name 3");
                        if GrEmplFieldLine."Superior No. 3 mandatory" then begin
                            "Superior No. 3 mandatory" := true;
                        end else begin
                            if GrEmplFieldLine."Superior No. 3 optional" then begin
                                "Superior No. 3 optional" := true;
                            end else begin
                                "Superior No. 3 mandatory" := true;
                            end;
                        end;
                    end;
                end;
            end;
            if GrEmplFieldLine."Superior No. 4" <> '' then begin
                if GrEmployee.Get(GrEmplFieldLine."Superior No. 4") then begin
                    LbFlag := false;
                    if (GrEmplFieldLine."Superior No. 4" = "Stand-In No. 1") or
                       (GrEmplFieldLine."Superior No. 4" = "Stand-In No. 2") or
                       (GrEmplFieldLine."Superior No. 4" = "Stand-In No. 3") or
                       (GrEmplFieldLine."Superior No. 4" = "Stand-In No. 4") or
                       (GrEmplFieldLine."Superior No. 4" = "Stand-In No. 5") or
                       (GrEmplFieldLine."Superior No. 4" = "Stand-In No. 6") then begin
                        LbFlag := true;
                    end;
                    if not LbFlag then begin
                        "Superior No. 4" := GrEmplFieldLine."Superior No. 4";
                        CalcFields("Superior Name 4");
                        if GrEmplFieldLine."Superior No. 4 mandatory" then begin
                            "Superior No. 4 mandatory" := true;
                        end else begin
                            if GrEmplFieldLine."Superior No. 4 optional" then begin
                                "Superior No. 4 optional" := true;
                            end else begin
                                "Superior No. 4 mandatory" := true;
                            end;
                        end;
                    end;
                end;
            end;
            if GrEmplFieldLine."Superior No. 5" <> '' then begin
                if GrEmployee.Get(GrEmplFieldLine."Superior No. 5") then begin
                    LbFlag := false;
                    if (GrEmplFieldLine."Superior No. 5" = "Stand-In No. 1") or
                       (GrEmplFieldLine."Superior No. 5" = "Stand-In No. 2") or
                       (GrEmplFieldLine."Superior No. 5" = "Stand-In No. 3") or
                       (GrEmplFieldLine."Superior No. 5" = "Stand-In No. 4") or
                       (GrEmplFieldLine."Superior No. 5" = "Stand-In No. 5") or
                       (GrEmplFieldLine."Superior No. 5" = "Stand-In No. 6") then begin
                        LbFlag := true;
                    end;
                    if not LbFlag then begin
                        "Superior No. 5" := GrEmplFieldLine."Superior No. 5";
                        CalcFields("Superior Name 5");
                        if GrEmplFieldLine."Superior No. 5 mandatory" then begin
                            "Superior No. 5 mandatory" := true;
                        end else begin
                            if GrEmplFieldLine."Superior No. 5 optional" then begin
                                "Superior No. 5 optional" := true;
                            end else begin
                                "Superior No. 5 mandatory" := true;
                            end;
                        end;
                    end;
                end;
            end;
            if GrEmplFieldLine."Superior No. 6" <> '' then begin
                if GrEmployee.Get(GrEmplFieldLine."Superior No. 6") then begin
                    LbFlag := false;
                    if (GrEmplFieldLine."Superior No. 6" = "Stand-In No. 1") or
                       (GrEmplFieldLine."Superior No. 6" = "Stand-In No. 2") or
                       (GrEmplFieldLine."Superior No. 6" = "Stand-In No. 3") or
                       (GrEmplFieldLine."Superior No. 6" = "Stand-In No. 4") or
                       (GrEmplFieldLine."Superior No. 6" = "Stand-In No. 5") or
                       (GrEmplFieldLine."Superior No. 6" = "Stand-In No. 6") then begin
                        LbFlag := true;
                    end;
                    if not LbFlag then begin
                        "Superior No. 6" := GrEmplFieldLine."Superior No. 6";
                        CalcFields("Superior Name 6");
                        if GrEmplFieldLine."Superior No. 6 mandatory" then begin
                            "Superior No. 6 mandatory" := true;
                        end else begin
                            if GrEmplFieldLine."Superior No. 6 optional" then begin
                                "Superior No. 6 optional" := true;
                            end else begin
                                "Superior No. 6 mandatory" := true;
                            end;
                        end;
                    end;
                end;
            end;
        end;

        GbTimeAccount := false;
        GrTimeAcc.Reset;
        GrTimeAcc.SetRange(GrTimeAcc."Class (Absent Days)", GrTimeAcc."Class (Absent Days)"::Application);
        if GrTimeAcc.Find('-') then begin
            "TA No. Absent Day 1" := GrTimeAcc."No.";
            "TA No. Absent Day 2" := GrTimeAcc."No.";
            CalcFields("TA Descr. Absent Day 1");
            CalcFields("TA Descr. Absent Day 2");
        end else begin
            GrTimeAcc.Reset;
            GrTimeAcc.SetRange(GrTimeAcc."Time Account Workflow active", true);
            if GrTimeAcc.Find('-') then begin
                GbTimeAccount := true;
                "TA No. Workflow" := GrTimeAcc."No.";
                CalcFields("TA Desc. Workflow");
            end;
        end;
    end;

    trigger OnOpenPage()
    begin
        GuStdServices.TvUserPermissionCheckPage(CurrPage.ObjectId(false), GoPermissionType);
        if GoPermissionType = GoPermissionType::read then begin
            CurrPage.Editable(false);
            GbPermissionEnabled := false;
        end else begin
            GbPermissionEnabled := true;
        end;

        GrSetup.Get('1');
        GrSetup2.Get('1');

        if GcDefEmplNo <> '' then begin
            Reset;
            SetCurrentKey("Employee No.", "Status Appl. Management", "From Date", "To Date", "Line No.");
            FilterGroup(4);
            SetRange("Employee No.", GcDefEmplNo);
            SetRange("Status Appl. Management", GrATAppl."Status Appl. Management");
            SetRange("From Date", GrATAppl."From Date");
            SetRange("To Date", GrATAppl."To Date");
            SetRange("Line No.", GrATAppl."Line No.");
            FilterGroup(0);
            if not Find('-') then;
        end;

        if GrEmployee.Get("Employee No.") then begin
            CalculateRemVac;
        end;

        GIDSTANDINNO1 := false;
        GIDSTANDINNO2 := false;
        GIDSTANDINNO3 := false;
        GIDSTANDINNO4 := false;
        GIDSTANDINNO5 := false;
        GIDSTANDINNO6 := false;
        GIDSUPERIORNO1 := false;
        GIDSUPERIORNO2 := false;
        GIDSUPERIORNO3 := false;
        GIDSUPERIORNO4 := false;
        GIDSUPERIORNO5 := false;
        GIDSUPERIORNO6 := false;

        if GrSetup2."GE/AT-Workflow Edit" > 0 then begin
            if GrSetup2."GE/AT-Workflow Edit" = GrSetup2."GE/AT-Workflow Edit"::"Stand-In" then begin
                GIDSTANDINNO1 := true;
                GIDSTANDINNO2 := true;
                GIDSTANDINNO3 := true;
                GIDSTANDINNO4 := true;
                GIDSTANDINNO5 := true;
                GIDSTANDINNO6 := true;
            end else begin
                if GrSetup2."GE/AT-Workflow Edit" = GrSetup2."GE/AT-Workflow Edit"::Superior then begin
                    GIDSUPERIORNO1 := true;
                    GIDSUPERIORNO2 := true;
                    GIDSUPERIORNO3 := true;
                    GIDSUPERIORNO4 := true;
                    GIDSUPERIORNO5 := true;
                    GIDSUPERIORNO6 := true;
                end else begin
                    if GrSetup2."GE/AT-Workflow Edit" = GrSetup2."GE/AT-Workflow Edit"::"Stand-In/Superior" then begin
                        GIDSTANDINNO1 := true;
                        GIDSTANDINNO2 := true;
                        GIDSTANDINNO3 := true;
                        GIDSTANDINNO4 := true;
                        GIDSTANDINNO5 := true;
                        GIDSTANDINNO6 := true;
                        GIDSUPERIORNO1 := true;
                        GIDSUPERIORNO2 := true;
                        GIDSUPERIORNO3 := true;
                        GIDSUPERIORNO4 := true;
                        GIDSUPERIORNO5 := true;
                        GIDSUPERIORNO6 := true;
                    end;
                end;
            end;
        end;

        if UpperCase(UserId) <> '' then begin
            GrUserLine.Reset;
            GrUserLine.SetRange(GrUserLine."User No.", UpperCase(UserId));
            if GrUserLine.Find('-') then begin
                GoLicenseType := GrUserLine."CC/Soft-Term. License Type";
                if GrUserLine."CC/Soft-Term. Control" then begin
                    if GrUserLine."AT-Workflow Edit" > 0 then begin
                        GIDSTANDINNO1 := false;
                        GIDSTANDINNO2 := false;
                        GIDSTANDINNO3 := false;
                        GIDSTANDINNO4 := false;
                        GIDSTANDINNO5 := false;
                        GIDSTANDINNO6 := false;
                        GIDSUPERIORNO1 := false;
                        GIDSUPERIORNO2 := false;
                        GIDSUPERIORNO3 := false;
                        GIDSUPERIORNO4 := false;
                        GIDSUPERIORNO5 := false;
                        GIDSUPERIORNO6 := false;

                        if GrUserLine."AT-Workflow Edit" = GrUserLine."AT-Workflow Edit"::"Stand-In" then begin
                            GIDSTANDINNO1 := true;
                            GIDSTANDINNO2 := true;
                            GIDSTANDINNO3 := true;
                            GIDSTANDINNO4 := true;
                            GIDSTANDINNO5 := true;
                            GIDSTANDINNO6 := true;
                        end else begin
                            if GrUserLine."AT-Workflow Edit" = GrUserLine."AT-Workflow Edit"::Superior then begin
                                GIDSUPERIORNO1 := true;
                                GIDSUPERIORNO2 := true;
                                GIDSUPERIORNO3 := true;
                                GIDSUPERIORNO4 := true;
                                GIDSUPERIORNO5 := true;
                                GIDSUPERIORNO6 := true;
                            end else begin
                                if GrUserLine."AT-Workflow Edit" = GrUserLine."AT-Workflow Edit"::"Stand-In/Superior" then begin
                                    GIDSTANDINNO1 := true;
                                    GIDSTANDINNO2 := true;
                                    GIDSTANDINNO3 := true;
                                    GIDSTANDINNO4 := true;
                                    GIDSTANDINNO5 := true;
                                    GIDSTANDINNO6 := true;
                                    GIDSUPERIORNO1 := true;
                                    GIDSUPERIORNO2 := true;
                                    GIDSUPERIORNO3 := true;
                                    GIDSUPERIORNO4 := true;
                                    GIDSUPERIORNO5 := true;
                                    GIDSUPERIORNO6 := true;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;
    end;

    var
        GuStdServices: Codeunit "StandardServices/T";
        GuSoftTermServices: Codeunit "SoftTerminalServices/T";
        GfEmployeeList2: Page "Employee List Info 2/T";
        GrSetup: Record "TempVision Setup Vol.1/T";
        GrSetup2: Record "TempVision Setup Vol.2/T";
        GrUserLine: Record "User Line Vol.1/T";
        GrEmployee: Record "Employee/T";
        GrEmployee1: Record "Employee/T";
        GvEmployee: Record "Employee/T" temporary;
        GrEmplField: Record "Org-Form/T";
        GrEmplFieldLine: Record "Employee Field Line/T";
        GrDivision: Record "Org-Form/T";
        GrPayGroup: Record "Org-Form/T";
        GrTimeAcc: Record "Time Account/T";
        GrTimeAcc1: Record "Time Account/T";
        GrTimePlan: Record "Time Planning/T";
        GrATAppl: Record "Absent Time Application/T";
        GrTimeEntry: Record "Time Entry/T";
        GrGanzZahl: Record "Integer";
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;
        GcDefEmplNo: Code[20];
        GcEmplNo: Code[20];
        GoLicenseType: Option "Full User","Limited User";
        GiLineNo: Integer;
        GiMTLineNo: Integer;
        GnTarifVac: Decimal;
        GnTarifVacCarFwd: Decimal;
        GnTarifVacTaken: Decimal;
        GnTarifVacPlanned: Decimal;
        GnTarifVacAppl: Decimal;
        GnRemVacPlanned: Decimal;
        GnBalTotal: Decimal;
        GdSPerFrDat: Date;
        GdSPerToDat: Date;
        TgError001: Label 'Date required';
        TgError002: Label 'Date not correct';
        TgError003: Label 'Cause of Absence required';
        TgError004: Label 'Existing applications must not be modified.';
        TgError005: Label 'You cannot delete an existing application.';
        TgError006: Label 'It is only possible to create an absence with the classification -application-';
        TgError007: Label 'User-Access for this program not allowed';
        TgError008: Label 'Time Account and Value required';
        TgError010: Label 'Reference to Substitute/Superior only possible once';
        TgError011: Label 'Substitute/Superior missing!';
        TgError021: Label 'Applications in closed years are forbidden!';
        TgError030: Label 'The Cancel-Apllication for the chosen period is invalid!';
        TgError031: Label 'There are already absent days existing within the entered period';
        TgError032: Label 'You have to enter an remark!';
        TgText001: Label 'Do you want to cancel this application?';
        TgText002: Label 'Only open applications can be cancelled';
        TgText003: Label 'Note: There are already absent days existing within the entered period';
        TgText004: Label 'The minimum capacity of the division is below the limit on the %1';
        TgText005: Label 'Do you want to create this order?';
        TgText006: Label 'Creation has been canceled';
        TgText052: Label 'Agreed Vacation Planned';
        [InDataSet]
        GIDSTANDINNO1: Boolean;
        [InDataSet]
        GIDSTANDINNO2: Boolean;
        [InDataSet]
        GIDSTANDINNO3: Boolean;
        [InDataSet]
        GIDSTANDINNO4: Boolean;
        [InDataSet]
        GIDSTANDINNO5: Boolean;
        [InDataSet]
        GIDSTANDINNO6: Boolean;
        [InDataSet]
        GIDSUPERIORNO1: Boolean;
        [InDataSet]
        GIDSUPERIORNO2: Boolean;
        [InDataSet]
        GIDSUPERIORNO3: Boolean;
        [InDataSet]
        GIDSUPERIORNO4: Boolean;
        [InDataSet]
        GIDSUPERIORNO5: Boolean;
        [InDataSet]
        GIDSUPERIORNO6: Boolean;
        TgText100: Label 'Note: Processing of applications can take serveral minutes.';
        GbError: Boolean;
        GtError: Text[100];
        GbTimeAccount: Boolean;
        TgConstWORKFLOW: Label 'WORKFLOW';

    [Scope('Internal')]
    procedure Def(PcDefEmplNo: Code[20]; PrADAppl: Record "Absent Time Application/T")
    begin
        GcDefEmplNo := PcDefEmplNo;
        GrATAppl := PrADAppl;

        if PrADAppl."TA No. Workflow" <> '' then begin
            GbTimeAccount := true;
        end;
    end;

    [Scope('Internal')]
    procedure CapacityCheck(): Boolean
    var
        LnmTarDays: array[370] of Decimal;
        LnmAbsDaye: array[370] of Decimal;
        LdmDate: array[370] of Date;
        LiI: Integer;
        LdDate: Date;
        LbFlag: Boolean;
    begin
        GrEmployee1.Reset;
        GrEmployee1.SetRange(GrEmployee1."Division No.", GrEmployee."Division No.");
        GrEmployee1.SetRange(GrEmployee1."All Modules Inactive", false);
        GrEmployee1.SetRange(GrEmployee1."Employee Planning Inactive", false);
        if GrEmployee1.Find('-') then begin
            repeat
                if GrEmployee1."No." <> GrEmployee."No." then begin
                    LdDate := "From Date";
                    repeat
                        LiI := LdDate - "From Date" + 1;
                        LnmTarDays[LiI] := LnmTarDays[LiI] + 1;
                        LdmDate[LiI] := LdDate;
                        if GrTimePlan.Get(GrEmployee1."No.", LdDate) then begin
                            LbFlag := false;
                            if GrTimePlan."TA No. Absent Day 1" <> '' then begin
                                if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 1") then begin
                                    if GrTimeAcc."Class (General)" = GrTimeAcc."Class (General)"::"Absent Day" then begin
                                        LbFlag := true;
                                    end;
                                end;
                            end;
                            if LbFlag then begin
                                LnmAbsDaye[LiI] := LnmAbsDaye[LiI] + 0.5;
                            end;
                            if GrTimePlan."TA No. Absent Day 2" <> '' then begin
                                if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 2") then begin
                                    if GrTimeAcc."Class (General)" = GrTimeAcc."Class (General)"::"Absent Day" then begin
                                        LbFlag := true;
                                    end;
                                end;
                            end;
                            if LbFlag then begin
                                LnmAbsDaye[LiI] := LnmAbsDaye[LiI] + 0.5;
                            end;
                        end;
                        LdDate := LdDate + 1;
                    until LdDate > "To Date";
                end;
            until GrEmployee1.Next = 0;
            for LiI := 1 to ("To Date" - "From Date" + 1) do begin
                if (LnmTarDays[LiI] - LnmAbsDaye[LiI]) < GrDivision."Div.Minimum Capacity" then begin
                    Message(TgText004, ("From Date" + LiI - 1));
                end;
            end;
        end;
    end;

    [Scope('Internal')]
    procedure CalculateRemVac()
    var
        LdBegActYear: Date;
        LdEndActYear: Date;
        LcTimeAcc: Code[10];
    begin
        if GrSetup."TP/Read until Day before" then begin
            GdSPerToDat := Today - 1;
        end else begin
            GdSPerToDat := Today;
        end;
        GdSPerFrDat := GrSetup."GE/Begin of Current Period";
        if GrEmployee."Pay Group No." <> '' then begin
            if GrPayGroup.Get(GrEmployee."Pay Group No.", 4) then begin
                if (GrPayGroup."Begin current Period" <> 0D) and
                   (GrPayGroup."End current Period" <> 0D) then begin
                    GdSPerFrDat := GrPayGroup."Begin current Period";
                end;
            end;
        end;
        GnBalTotal := 0;
        GrEmployee.SetRange(GrEmployee."Date Filter", GdSPerFrDat, GdSPerToDat);
        GrEmployee.CalcFields(GrEmployee."Balances Total");
        GnBalTotal := GrEmployee."Balances Total";
        GuStdServices.ReadYear(GrEmployee, LdBegActYear, LdEndActYear);
        if LdEndActYear < Today then begin
            GrEmployee.SetRange(GrEmployee."Vacation Taken - Filter", LdBegActYear, LdEndActYear);
        end else begin
            GrEmployee.SetRange(GrEmployee."Vacation Taken - Filter", LdBegActYear, Today);
        end;
        GrEmployee.SetRange(GrEmployee."Vacation Planned - Filter", LdBegActYear, LdEndActYear);
        if (GrSetup."TP/Vacation in Hours" = true) or (GrEmployee."Vacation in Hours" = true) then begin
            GrEmployee.CalcFields(GrEmployee."Standard Vac. Hours taken");
            GrEmployee.CalcFields(GrEmployee."Standard Vac. Hours plan.");
            GnTarifVac := GrEmployee."Standard Vac. Entitlement Hrs.";
            GnTarifVacCarFwd := GrEmployee."Std. Vac.Car.Fwd.Prev.Y.(H)";
            GnTarifVacTaken := GrEmployee."Standard Vac. Hours taken";
            GnTarifVacPlanned := GrEmployee."Standard Vac. Hours plan." - GnTarifVacTaken;
            GnRemVacPlanned := GuStdServices.CalculateRemVacHours(GrEmployee."No.", LdEndActYear);
        end else begin
            GrEmployee.CalcFields(GrEmployee."Standard Vac. Days taken");
            GrEmployee.CalcFields(GrEmployee."Standard Vac. Days planned");
            GnTarifVac := GrEmployee."Std. Vac. Entitlem. Days";
            GnTarifVacCarFwd := GrEmployee."Std.Vac.Days Car.Fwd.Prev.Y.";
            GnTarifVacTaken := GrEmployee."Standard Vac. Days taken";
            GnTarifVacPlanned := GrEmployee."Standard Vac. Days planned" - GnTarifVacTaken;
            GnRemVacPlanned := GuStdServices.CalculateRemVac(GrEmployee."No.", LdEndActYear);
            LcTimeAcc := '';
            GrTimeAcc.Reset;
            GrTimeAcc.SetRange(GrTimeAcc."Class (Absent Days)", GrTimeAcc."Class (Absent Days)"::Application);
            if GrTimeAcc.Find('-') then begin
                repeat
                    if GrTimeAcc."TA No. Dest/Absent Time Appl." <> '' then begin
                        if GrTimeAcc1.Get(GrTimeAcc."TA No. Dest/Absent Time Appl.") then begin
                            if GrTimeAcc1."Class (Vacation Reduction)" =
                               GrTimeAcc1."Class (Vacation Reduction)"::"Reduction Agreed Vacation" then begin
                                LcTimeAcc := GrTimeAcc."No.";
                            end;
                        end;
                    end;
                until GrTimeAcc.Next = 0;
            end;
            if LcTimeAcc <> '' then begin
                GrTimeEntry.Reset;
                GrTimeEntry.SetCurrentKey(GrTimeEntry."Employee No.", GrTimeEntry."Time Account No.", GrTimeEntry."Current Date");
                GrTimeEntry.SetRange(GrTimeEntry."Employee No.", GrEmployee."No.");
                GrTimeEntry.SetRange(GrTimeEntry."Time Account No.", LcTimeAcc);
                GrTimeEntry.SetRange(GrTimeEntry."Current Date", LdBegActYear, LdEndActYear);
                GrTimeEntry.CalcSums(GrTimeEntry."Time Account Value");
                GnTarifVacAppl := GrTimeEntry."Time Account Value";
                GnRemVacPlanned := GnRemVacPlanned - GnTarifVacAppl;
            end;
        end;
    end;

    [Scope('Internal')]
    procedure LookupEmployee(PcEmplNo: Code[20]; PbStandIn: Boolean; PbSuperior: Boolean) RcEmplNo: Code[20]
    var
        LiCount: Integer;
        LbFlag: Boolean;
    begin
        RcEmplNo := PcEmplNo;

        LiCount := 0;
        GvEmployee.Reset;
        if GvEmployee.Find('-') then begin
            GvEmployee.DeleteAll;
        end;
        GrEmployee1.Reset;
        GrEmployee1.SetRange(GrEmployee1."All Modules Inactive", false);
        if PbStandIn then begin
            GrEmployee1.SetRange(GrEmployee1."Stand-In", true);
        end;
        if PbSuperior then begin
            GrEmployee1.SetRange(GrEmployee1.Superior, true);
        end;
        if GrEmployee1.Find('-') then begin
            repeat
                LbFlag := false;
                if UpperCase(UserId) <> '' then begin
                    if GuStdServices.TvUserCheckWF(GrEmployee1, UserId, false) then begin
                        LbFlag := true;
                    end;
                end else begin
                    LbFlag := true;
                end;
                if LbFlag then begin
                    GvEmployee.Copy(GrEmployee1);
                    GvEmployee.Insert;
                    LiCount := LiCount + 1;
                    GvEmployee.Counter := LiCount;
                    GvEmployee.Modify;
                end;
            until GrEmployee1.Next = 0;
        end;
        Clear(GfEmployeeList2);
        GfEmployeeList2.Def(GvEmployee);
        GfEmployeeList2.LookupMode(true);
        if GfEmployeeList2.RunModal = ACTION::LookupOK then begin
            GfEmployeeList2.GetRecord(GrGanzZahl);
            GvEmployee.SetRange(GvEmployee.Counter, GrGanzZahl.Number);
            if GvEmployee.Find('-') then begin
                RcEmplNo := GvEmployee."No.";
            end;
        end;

        exit(RcEmplNo);
    end;

    [Scope('Internal')]
    procedure ReadEmployee(PcEmplNo: Code[20]; PbStandIn: Boolean; PbSuperior: Boolean): Boolean
    begin
        if PcEmplNo = '' then begin
            exit(false);
        end;
        if not GrEmployee1.Get(PcEmplNo) then begin
            exit(false);
        end;
        if (UpperCase(UserId) <> '') and (GuStdServices.TvUserCheckWF(GrEmployee1, UserId, true) = false) then begin
            exit(false);
        end;
        if GrEmployee1."All Modules Inactive" then begin
            exit(false);
        end;
        if PbStandIn then begin
            if not GrEmployee1."Stand-In" then begin
                exit(false);
            end;
        end;
        if PbSuperior then begin
            if not GrEmployee1.Superior then begin
                exit(false);
            end;
        end;

        exit(true);
    end;

    [Scope('Internal')]
    procedure WorkFlowLineCheck()
    begin
        if "Stand-In No. 1" <> '' then begin
            if ("Stand-In No. 1" = "Stand-In No. 2") or
               ("Stand-In No. 1" = "Stand-In No. 3") or
               ("Stand-In No. 1" = "Stand-In No. 4") or
               ("Stand-In No. 1" = "Stand-In No. 5") or
               ("Stand-In No. 1" = "Stand-In No. 6") or
               ("Stand-In No. 1" = "Superior No. 1") or
               ("Stand-In No. 1" = "Superior No. 2") or
               ("Stand-In No. 1" = "Superior No. 3") or
               ("Stand-In No. 1" = "Superior No. 4") or
               ("Stand-In No. 1" = "Superior No. 5") or
               ("Stand-In No. 1" = "Superior No. 6") then begin
                Error(TgError010);
            end;
        end;
        if "Stand-In No. 2" <> '' then begin
            if ("Stand-In No. 2" = "Stand-In No. 1") or
               ("Stand-In No. 2" = "Stand-In No. 3") or
               ("Stand-In No. 2" = "Stand-In No. 4") or
               ("Stand-In No. 2" = "Stand-In No. 5") or
               ("Stand-In No. 2" = "Stand-In No. 6") or
               ("Stand-In No. 2" = "Superior No. 1") or
               ("Stand-In No. 2" = "Superior No. 2") or
               ("Stand-In No. 2" = "Superior No. 3") or
               ("Stand-In No. 2" = "Superior No. 4") or
               ("Stand-In No. 2" = "Superior No. 5") or
               ("Stand-In No. 2" = "Superior No. 6") then begin
                Error(TgError010);
            end;
        end;
        if "Stand-In No. 3" <> '' then begin
            if ("Stand-In No. 3" = "Stand-In No. 1") or
               ("Stand-In No. 3" = "Stand-In No. 2") or
               ("Stand-In No. 3" = "Stand-In No. 4") or
               ("Stand-In No. 3" = "Stand-In No. 5") or
               ("Stand-In No. 3" = "Stand-In No. 6") or
               ("Stand-In No. 3" = "Superior No. 1") or
               ("Stand-In No. 3" = "Superior No. 2") or
               ("Stand-In No. 3" = "Superior No. 3") or
               ("Stand-In No. 3" = "Superior No. 4") or
               ("Stand-In No. 3" = "Superior No. 5") or
               ("Stand-In No. 3" = "Superior No. 6") then begin
                Error(TgError010);
            end;
        end;
        if "Stand-In No. 4" <> '' then begin
            if ("Stand-In No. 4" = "Stand-In No. 1") or
               ("Stand-In No. 4" = "Stand-In No. 2") or
               ("Stand-In No. 4" = "Stand-In No. 3") or
               ("Stand-In No. 4" = "Stand-In No. 5") or
               ("Stand-In No. 4" = "Stand-In No. 6") or
               ("Stand-In No. 4" = "Superior No. 1") or
               ("Stand-In No. 4" = "Superior No. 2") or
               ("Stand-In No. 4" = "Superior No. 3") or
               ("Stand-In No. 4" = "Superior No. 4") or
               ("Stand-In No. 4" = "Superior No. 5") or
               ("Stand-In No. 4" = "Superior No. 6") then begin
                Error(TgError010);
            end;
        end;
        if "Stand-In No. 5" <> '' then begin
            if ("Stand-In No. 5" = "Stand-In No. 1") or
               ("Stand-In No. 5" = "Stand-In No. 2") or
               ("Stand-In No. 5" = "Stand-In No. 3") or
               ("Stand-In No. 5" = "Stand-In No. 4") or
               ("Stand-In No. 5" = "Stand-In No. 6") or
               ("Stand-In No. 5" = "Superior No. 1") or
               ("Stand-In No. 5" = "Superior No. 2") or
               ("Stand-In No. 5" = "Superior No. 3") or
               ("Stand-In No. 5" = "Superior No. 4") or
               ("Stand-In No. 5" = "Superior No. 5") or
               ("Stand-In No. 5" = "Superior No. 6") then begin
                Error(TgError010);
            end;
        end;
        if "Stand-In No. 6" <> '' then begin
            if ("Stand-In No. 6" = "Stand-In No. 1") or
               ("Stand-In No. 6" = "Stand-In No. 2") or
               ("Stand-In No. 6" = "Stand-In No. 3") or
               ("Stand-In No. 6" = "Stand-In No. 4") or
               ("Stand-In No. 6" = "Stand-In No. 5") or
               ("Stand-In No. 6" = "Superior No. 1") or
               ("Stand-In No. 6" = "Superior No. 2") or
               ("Stand-In No. 6" = "Superior No. 3") or
               ("Stand-In No. 6" = "Superior No. 4") or
               ("Stand-In No. 6" = "Superior No. 5") or
               ("Stand-In No. 6" = "Superior No. 6") then begin
                Error(TgError010);
            end;
        end;
        if "Superior No. 1" <> '' then begin
            if ("Superior No. 1" = "Stand-In No. 1") or
               ("Superior No. 1" = "Stand-In No. 2") or
               ("Superior No. 1" = "Stand-In No. 3") or
               ("Superior No. 1" = "Stand-In No. 4") or
               ("Superior No. 1" = "Stand-In No. 5") or
               ("Superior No. 1" = "Stand-In No. 6") or
               ("Superior No. 1" = "Superior No. 2") or
               ("Superior No. 1" = "Superior No. 3") or
               ("Superior No. 1" = "Superior No. 4") or
               ("Superior No. 1" = "Superior No. 5") or
               ("Superior No. 1" = "Superior No. 6") then begin
                Error(TgError010);
            end;
        end;
        if "Superior No. 2" <> '' then begin
            if ("Superior No. 2" = "Stand-In No. 1") or
               ("Superior No. 2" = "Stand-In No. 2") or
               ("Superior No. 2" = "Stand-In No. 3") or
               ("Superior No. 2" = "Stand-In No. 4") or
               ("Superior No. 2" = "Stand-In No. 5") or
               ("Superior No. 2" = "Stand-In No. 6") or
               ("Superior No. 2" = "Superior No. 1") or
               ("Superior No. 2" = "Superior No. 3") or
               ("Superior No. 2" = "Superior No. 4") or
               ("Superior No. 2" = "Superior No. 5") or
               ("Superior No. 2" = "Superior No. 6") then begin
                Error(TgError010);
            end;
        end;
        if "Superior No. 3" <> '' then begin
            if ("Superior No. 3" = "Stand-In No. 1") or
               ("Superior No. 3" = "Stand-In No. 2") or
               ("Superior No. 3" = "Stand-In No. 3") or
               ("Superior No. 3" = "Stand-In No. 4") or
               ("Superior No. 3" = "Stand-In No. 5") or
               ("Superior No. 3" = "Stand-In No. 6") or
               ("Superior No. 3" = "Superior No. 1") or
               ("Superior No. 3" = "Superior No. 2") or
               ("Superior No. 3" = "Superior No. 4") or
               ("Superior No. 3" = "Superior No. 5") or
               ("Superior No. 3" = "Superior No. 6") then begin
                Error(TgError010);
            end;
        end;
        if "Superior No. 4" <> '' then begin
            if ("Superior No. 4" = "Stand-In No. 1") or
               ("Superior No. 4" = "Stand-In No. 2") or
               ("Superior No. 4" = "Stand-In No. 3") or
               ("Superior No. 4" = "Stand-In No. 4") or
               ("Superior No. 4" = "Stand-In No. 5") or
               ("Superior No. 4" = "Stand-In No. 6") or
               ("Superior No. 4" = "Superior No. 1") or
               ("Superior No. 4" = "Superior No. 2") or
               ("Superior No. 4" = "Superior No. 3") or
               ("Superior No. 4" = "Superior No. 5") or
               ("Superior No. 4" = "Superior No. 6") then begin
                Error(TgError010);
            end;
        end;
        if "Superior No. 5" <> '' then begin
            if ("Superior No. 5" = "Stand-In No. 1") or
               ("Superior No. 5" = "Stand-In No. 2") or
               ("Superior No. 5" = "Stand-In No. 3") or
               ("Superior No. 5" = "Stand-In No. 4") or
               ("Superior No. 5" = "Stand-In No. 5") or
               ("Superior No. 5" = "Stand-In No. 6") or
               ("Superior No. 5" = "Superior No. 1") or
               ("Superior No. 5" = "Superior No. 2") or
               ("Superior No. 5" = "Superior No. 3") or
               ("Superior No. 5" = "Superior No. 4") or
               ("Superior No. 5" = "Superior No. 6") then begin
                Error(TgError010);
            end;
        end;
        if "Superior No. 6" <> '' then begin
            if ("Superior No. 6" = "Stand-In No. 1") or
               ("Superior No. 6" = "Stand-In No. 2") or
               ("Superior No. 6" = "Stand-In No. 3") or
               ("Superior No. 6" = "Stand-In No. 4") or
               ("Superior No. 6" = "Stand-In No. 5") or
               ("Superior No. 6" = "Stand-In No. 6") or
               ("Superior No. 6" = "Superior No. 1") or
               ("Superior No. 6" = "Superior No. 2") or
               ("Superior No. 6" = "Superior No. 3") or
               ("Superior No. 6" = "Superior No. 4") or
               ("Superior No. 6" = "Superior No. 5") then begin
                Error(TgError010);
            end;
        end;
    end;
}

