page 50042 "HISZDE-Header Subform slim"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 ?       ?           DAKO    ?            ?

    Caption = 'ZDE-Header Subform';
    DeleteAllowed = true;
    InsertAllowed = true;
    ModifyAllowed = true;
    PageType = CardPart;
    SourceTable = "ZDE-Header";
    SourceTableView = SORTING ("No.", Date);

    layout
    {
        area(content)
        {
            group(Control5025867)
            {
                ShowCaption = false;
                fixed(Control5025859)
                {
                    //The GridLayout property is only supported on controls of type Grid
                    //GridLayout = Rows;
                    ShowCaption = false;
                    group(Control5025865)
                    {
                        ShowCaption = false;
                        field("From Time"; "From Time")
                        {
                            ShowMandatory = true;

                            trigger OnValidate()
                            begin
                                calcQtyToAllocate;

                                // START PSA001.stw
                                CurrPage.SaveRecord;
                                // STOP PSA001.stw
                            end;
                        }
                        field("To Time"; "To Time")
                        {
                            ShowMandatory = true;

                            trigger OnValidate()
                            begin
                                calcQtyToAllocate;

                                // START PSA001.stw
                                CurrPage.SaveRecord;
                                // STOP PSA001.stw
                            end;
                        }
                        field("Break Time"; "Break Time")
                        {
                            ShowMandatory = true;

                            trigger OnValidate()
                            begin
                                calcQtyToAllocate;

                                // START PSA001.stw
                                CurrPage.SaveRecord;
                                // STOP PSA001.stw
                            end;
                        }
                        field(Quantity; Quantity)
                        {
                            Editable = false;
                        }
                        field("Qty. Allocated"; "Qty. Allocated")
                        {
                            DecimalPlaces = 0 : 5;
                            Editable = false;
                        }
                        field(Description; Description)
                        {

                            trigger OnValidate()
                            begin
                                // START PSA001.stw
                                CurrPage.SaveRecord;
                                // STOP PSA001.stw
                            end;
                        }
                        field(Status; Status)
                        {
                            Editable = false;
                        }
                        field("Reason Absence Code"; "Reason Absence Code")
                        {
                            Description = 'KVS001 : Visible false';
                            Visible = false;

                            trigger OnValidate()
                            begin
                                CurrPage.Update;
                            end;
                        }
                        field("Last posted ZDE-Card Date"; "Last posted ZDE-Card Date")
                        {
                            Editable = false;
                        }
                        field(QtyToAllocate; QtyToAllocate)
                        {
                            Caption = 'to allocate';
                            DecimalPlaces = 0 : 5;
                            Editable = false;
                        }
                    }
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetCurrRecord()
    begin
        calcQtyToAllocate;
    end;

    trigger OnAfterGetRecord()
    begin
        if Resno <> "No." then begin
            if Get(Resno, Date) then;
        end;
    end;

    trigger OnDeleteRecord(): Boolean
    begin
        CurrPage.SaveRecord;
    end;

    var
        Resno: Code[20];
        QtyToAllocate: Decimal;

    [Scope('Internal')]
    procedure SetResNo(ResNoPar: Code[20])
    begin
        // START PSA001.stw
        FilterGroup(50);
        Validate("No.", ResNoPar);
        // STOP PSA001.stw
        SetRange("No.", ResNoPar);
        Resno := ResNoPar;
        FilterGroup(0);
    end;

    [Scope('Internal')]
    procedure ShowDimensions()
    begin
        Rec.ShowDimensions;
        CurrPage.SaveRecord;
    end;

    [Scope('Internal')]
    procedure Release()
    begin
        Rec.Release;
    end;

    [Scope('Internal')]
    procedure ReOpen()
    begin
        Rec.ReOpen;
    end;

    [Scope('Internal')]
    procedure PostCard()
    begin
        Post;
    end;

    [Scope('Internal')]
    procedure PostMultiple()
    begin
        PostBatch;
    end;

    [Scope('Internal')]
    procedure ReleaseMultiple()
    begin
        ReleaseBatch;
    end;

    local procedure calcQtyToAllocate()
    begin
        CalcFields("Qty. Allocated");
        QtyToAllocate := Quantity - "Qty. Allocated";
    end;
}

