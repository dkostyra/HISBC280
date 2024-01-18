page 50054 "HISEquipment Spare Parts Sub"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 ?       ?           DAKO    ?            ?

    Caption = 'Spare Parts';
    PageType = ListPart;
    SourceTable = "Equipment Spare Part";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {
                }
                field(Quantity; Quantity)
                {
                }
                field(Hidden; Hidden)
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Quantity := 1;
    end;

    [Scope('Internal')]
    procedure HideHiddenSpareParts(Hide: Boolean)
    begin
        if Hide then begin
            FilterGroup(2);
            SetRange(Hidden, false);
            FilterGroup(0);
        end else begin
            FilterGroup(2);
            SetRange(Hidden);
            FilterGroup(0);
        end;
    end;
}

