pageextension 50287 "HISCRK Setup" extends "CRK Setup"
{
    layout
    {
        addlast(Content)
        {
            group(HIS)
            {
                Caption = 'Hörmann', Locked = true;

                field("HISTravel-Type Freileitung"; Rec."HISTravel-Type Freileitung")
                {
                    ApplicationArea = All;
                }
                group(HISGrpArrivalDepartureDays)
                {
                    Caption = 'Arrival / departure days';
                    field("HISDaily Total"; Rec."HISDaily Total")
                    {
                        ApplicationArea = All;
                    }
                    field("HISVoucher Type Lodging fix rate"; Rec."HISVoucherTypeLodging fix rate")
                    {
                        ApplicationArea = All;
                    }
                    field("HISVoucher Type Lodging taxable"; Rec."HISVoucherType Lodging taxable")
                    {
                        ApplicationArea = All;
                    }
                    field("HISVoucher Type Lodging taxed"; Rec."HISVoucher Type Lodging taxed")
                    {
                        ApplicationArea = All;
                    }
                }
                group(HISGrpDuringTheTravel)
                {
                    Caption = 'During the travel';
                    field("HISDaily Total 2"; Rec."HISDaily Total 2")
                    {
                        ApplicationArea = All;
                    }
                    field("HISVouch. Type Lodging fix rate 2"; Rec."HISVouchTypeLodging fix rate 2")
                    {
                        ApplicationArea = All;
                    }
                    field("HISVoucher Type Lodging taxable 2"; Rec."HISVoucherTypeLodgingtaxable 2")
                    {
                        ApplicationArea = All;
                    }
                    field("HISVoucher Type Lodging taxed 2"; Rec."HISVoucherType Lodging taxed 2")
                    {
                        ApplicationArea = All;
                    }
                }
            }
        }
    }
}
