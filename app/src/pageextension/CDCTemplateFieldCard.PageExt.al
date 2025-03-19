pageextension 50639 "HISCDC Template Field Card" extends "CDC Template Field Card"
{
    layout
    {
        addafter("Calculate Date (Date Formula)")
        {
            field("HISCalendar Week Conversion"; Rec."HISCalendar Week Conversion")
            {
                ApplicationArea = All;
                Editable = Rec."Data Type" = Rec."Data Type"::Date;
            }
            field("HISCalendar Week Specification"; Rec."HISCalendar Week Specification")
            {
                ApplicationArea = All;
                Editable = Rec."Data Type" = Rec."Data Type"::Date;
            }
        }
        addafter("Transfer Value to...")
        {
            group(HISKVSCompareValues)
            {
                Caption = 'Compare Value with...';
                Enabled = IsOrderConfirmation;
                Visible = IsOrderConfirmation;
                field(HISCompareHeaderField; CompareHeaderField)
                {
                    ApplicationArea = All;
#pragma warning disable AL0432    // TODO KVS DC - replace with CaptionClass = GetDestFieldCaption(0), 25.2 still private;
                    CaptionClass = HISGetDestFieldCaption(0);
#pragma warning restore AL0432
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        DocCat: Record "CDC Document Category";
                        Template: Record "CDC Template";
                    begin
                        Template.Get(Rec."Template No.");
                        DocCat.Get(Template."Category Code");
#pragma warning disable AA0139
                        exit(RecIDMgt.LookupField(Text, DocCat."Destination Header Table No.", false));
#pragma warning restore AA0139
                    end;

                    trigger OnValidate()
                    var
                        DocCat: Record "CDC Document Category";
                        Template: Record "CDC Template";
                    begin
                        Template.Get(Rec."Template No.");
                        DocCat.Get(Template."Category Code");
                        Rec.Validate("HISComparewithHeaderFieldNo.", RecIDMgt.GetFieldID(DocCat."Destination Header Table No.", CompareHeaderField));
                        CurrPage.Update(true);
                    end;
                }
                //Editable = IsTypeEditable(Rec.Type::Line);
                field(HISCompareLineField; CompareLineField)
                {
                    ApplicationArea = All;
#pragma warning disable AL0432    // TODO KVS DC - replace with CaptionClass = GetDestFieldCaption(1);
                    CaptionClass = HISGetDestFieldCaption(1);
#pragma warning restore AL0432


                    trigger OnValidate()
                    var
                        CDCDocumentCategory: Record "CDC Document Category";
                        CDCTemplate: Record "CDC Template";
                    begin
                        CDCTemplate.Get(Rec."Template No.");
                        CDCDocumentCategory.Get(CDCTemplate."Category Code");
                        Rec.Validate("HISCompare with Line Field No.", RecIDMgt.GetFieldID(CDCDocumentCategory."Destination Line Table No.", CompareLineField));
                        CurrPage.Update(true);

                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        CDCDocumentCategory: Record "CDC Document Category";
                        CDCTemplate: Record "CDC Template";
                    begin
                        if Rec.Type = Rec.Type::Header then
                            exit;

                        CDCTemplate.Get(Rec."Template No.");
                        CDCDocumentCategory.Get(CDCTemplate."Category Code");
#pragma warning disable AA0139
                        exit(RecIDMgt.LookupField(Text, CDCDocumentCategory."Destination Line Table No.", false));
#pragma warning restore AA0139
                    end;
                }
                //Editable = Rec."Data Type" = Rec."Data Type"::Number;
                field(HISToleranceallowedAbsolute; Rec.HISToleranceallowedAbsolute)
                {
                    ApplicationArea = All;

                }
                //Editable = Rec."Data Type" = Rec."Data Type"::Number;
                field(HISToleranceallowedPercentage; Rec.HISToleranceallowedPercentage)
                {
                    ApplicationArea = All;

                }
                // Editable = Rec."Data Type" = Rec."Data Type"::Date;
                field("HISToleranceAllowedDateForw."; Rec.HISToleranceAllowedDateForward)
                {
                    ApplicationArea = All;

                }
                // Editable = Rec."Data Type" = Rec."Data Type"::Date;
                field(HISToleranceallowedDateback; Rec.HISToleranceallowedDateback)
                {
                    ApplicationArea = All;

                }
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        CDCDocumentCategory: Record "CDC Document Category";
        CDCTemplate: Record "CDC Template";
    begin
        CDCTemplate.Get(Rec."Template No.");
        CDCDocumentCategory.Get(CDCTemplate."Category Code");
        CompareHeaderField := RecIDMgt.GetFieldCaption(CDCDocumentCategory."Destination Header Table No.", Rec."HISComparewithHeaderFieldNo.");
        CompareLineField := RecIDMgt.GetFieldCaption(CDCDocumentCategory."Destination Line Table No.", Rec."HISCompare with Line Field No.");
        IsOrderConfirmation := CDCDocumentCategory."HISDocument Type" = Enum::HISCDCDocumentType::OrderConfirmation;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        CompareHeaderField := '';
        CompareLineField := '';
    end;

    var
        RecIDMgt: Codeunit "CDC Record ID Mgt.";
        IsOrderConfirmation: Boolean;
        CompareHeaderField: Text[250];
        CompareLineField: Text[250];

    //local procedure IsTypeEditable(DataType: option Header,Line): Boolean
    //begin
    //    exit(Rec."Data Type" = DataType);
    //end;

    [Obsolete('Use Default GetDestFieldCaption from CDC,', '23.1')]
    local procedure HISGetDestFieldCaption(FieldType: option Header,Line) FieldCap: Text[250]
    var
        AllObjWithCaption: Record AllObjWithCaption;
        DocCat: Record "CDC Document Category";
        Template: Record "CDC Template";
        Text006Txt: Label 'Field in %1';
        Text007Txt: Label 'Destination Header Field';
        Text008Txt: Label 'Destination Line Field';
    begin
        if Template.Get(Rec."Template No.") then
            DocCat.Get(Template."Category Code");

        if FieldType = FieldType::Header then begin
            FieldCap := RecIDMgt.GetObjectCaption(AllObjWithCaption."Object Type"::Table, DocCat."Destination Header Table No.");
            if FieldCap = '' then
                FieldCap := Text007Txt
            else
                FieldCap := StrSubstNo(Text006Txt, FieldCap);
        end else begin
            FieldCap := RecIDMgt.GetObjectCaption(AllObjWithCaption."Object Type"::Table, DocCat."Destination Line Table No.");
            if FieldCap = '' then
                FieldCap := Text008Txt
            else
                FieldCap := StrSubstNo(Text006Txt, FieldCap);
        end;
    end;
}
