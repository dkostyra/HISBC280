report 50275 "HIS Update Company Info Env"
{
    ApplicationArea = All;
    Caption = 'Update Company Info for Environment';
    ProcessingOnly = true;
    UsageCategory = Tasks;

    dataset
    {
        dataitem(Company; Company)
        {
            trigger OnAfterGetRecord()
            var
                CompanyInfo: Record "Company Information";
                CompanyRec: Record Company;
                Prefix: Text[10];
            begin
                if not CompanyInfo.ChangeCompany(Name) then
                    exit;
                if not CompanyInfo.Get() then
                    exit;

                CompanyInfo."System Indicator" := CompanyInfo."System Indicator"::Custom;
                CompanyInfo."System Indicator Style" := GetIndicatorStyle();
                CompanyInfo.Modify(true);

                if CompanyRec.Get(Name) then
                    if not CompanyRec."Display Name".StartsWith(Prefix) then begin
                        CompanyRec."Display Name" := CopyStr(Prefix + CompanyRec."Display Name", 1, MaxStrLen(CompanyRec."Display Name"));
                        CompanyRec.Modify(true);
                    end;

                CompaniesUpdated += 1;
            end;

            trigger OnPostDataItem()
            begin
                Message('%1 Mandanten wurden aktualisiert.', CompaniesUpdated);
            end;
        }
    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(Options)
                {
                    Caption = 'Optionen';
                    field(PrefixOptionField; PrefixOption)
                    {
                        Caption = 'Umgebungstyp';
                        OptionCaption = 'Test,QS';
                        ApplicationArea = All;
                        ToolTip = 'Wählen Sie Test oder QS für das Präfix';
                    }
                    field(ColorOptionField; ColorOption)
                    {
                        Caption = 'System Indicator Farbe';
                        OptionCaption = 'Standard (Blue),Red,Green,Yellow,Blue,Dark Blue,Teal,Orange,Dark Gray,Bright Green';
                        ApplicationArea = All;
                        ToolTip = 'Wählen Sie die Farbe für den System Indicator';
                    }
                }
            }
        }
    }

    var
        PrefixOption: Option Test,QS;
        ColorOption: Option Standard,Accent1,Accent2,Accent3,Accent4,Accent5,Accent6,Accent7,Accent8,Accent9;
        CompaniesUpdated: Integer;

    local procedure GetPrefix(): Text[10]
    begin
        if PrefixOption = PrefixOption::Test then
            exit('TEST ');
        exit('QS ');
    end;

    local procedure GetIndicatorStyle(): Option
    begin
        exit(ColorOption);
    end;
}
