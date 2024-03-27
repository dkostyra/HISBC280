tableextension 50397 HISCDCTemplate extends "CDC Template"
{
    fields
    {
        field(50000; "HISArch. Order on Register"; Boolean)
        {
            Caption = 'Archive Order on Register';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                ModifyAllTemplates(Format("HISArch. Order on Register", 0, 9), FieldNo("HISArch. Order on Register"));
            end;
        }
        field(50001; HISHintForUnmatchedOrderLines; Option)
        {
            Caption = 'Hint for Order lines without matched OC Line';
            DataClassification = CustomerContent;
            OptionCaption = 'Warning,Error,No Hint';
            OptionMembers = Warning,Error,"No Hint";

            trigger OnValidate()
            begin
                ModifyAllTemplatesOptions(HISHintForUnmatchedOrderLines, FieldNo(HISHintForUnmatchedOrderLines));
            end;
        }
        field(50002; "HISUpdate Order Lines on Reg."; Boolean)
        {
            Caption = 'Update Order Lines on Reg.';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                ModifyAllTemplates(Format("HISUpdate Order Lines on Reg.", 0, 9), FieldNo("HISUpdate Order Lines on Reg."));
            end;
        }
        field(50003; HISTransferPricestoOrderLines; Boolean)
        {
            Caption = 'Transfer Prices to Order Lines';
            DataClassification = CustomerContent;
            InitValue = true;

            trigger OnValidate()
            begin
                ModifyAllTemplates(Format(HISTransferPricestoOrderLines, 0, 9), FieldNo(HISTransferPricestoOrderLines));
            end;
        }
        field(50004; HISTransferQtyfromOrderConf; Boolean)
        {
            Caption = 'Transfer Qty. from Order Conf.';
            DataClassification = CustomerContent;
        }
    }
}
