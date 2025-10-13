tableextension 50017 "HISCompany Information" extends "Company Information"
{
    fields
    {
        field(50000; "HISCertificate Picture"; Blob)
        {
            Caption = 'Certificate Picture';
            DataClassification = CustomerContent;
            Subtype = Bitmap;
        }
        field(50001; HISMasterDocLayoutVariant; Enum HISMasterDocLayoutVariant)
        {
            Caption = 'MasterDoc Layout Variant', Comment = 'Masterbeleg Layout Variante';
            DataClassification = CustomerContent;
        }
        field(50002; HISMasterDocFooterVariant; Enum HISMasterDocFooterVariant)
        {
            Caption = 'MasterDoc Footer Variant', Comment = 'Masterbeleg Footer Variante';
            DataClassification = CustomerContent;
        }
        field(50003; HISMasterDocLogoPaddingLeft; Decimal)
        {
            Caption = 'MasterDoc Logo Padding Left (mm)', Comment = 'Masterbeleg Logo Rand links (mm)';
            MinValue = 0;
            MaxValue = 60;
            DataClassification = CustomerContent;
        }
        field(50004; HISPurchOrderFooterExtTextCode; Code[20])
        {
            Caption = 'Purchase Order Footer Ext. Text Code', Comment = 'Textbaustein Fusstext EK Bestellung';
            DataClassification = CustomerContent;
            TableRelation = "Standard Text".Code;
        }
        field(50005; HISEnableAdvEntriesOnInv; Boolean)
        {
            Caption = 'Enable Advance Entries on Adv. Invoice', Comment = 'Anzahlungsposten auf AZ Rechnungen aktivieren';
            DataClassification = CustomerContent;
        }
        field(50006; HISHideCompanyAddress; Boolean)
        {
            Caption = 'Hide Company Address on Doc. Header', Comment = 'Firmenadresse im Belegkopf nicht anzeigen';
            DataClassification = CustomerContent;
        }
        field(50007; HISHideVATInfoInDocLines; Boolean)
        {
            Caption = 'Hide VAT Info in Document Lines', Comment = 'MwSt.-Satz in Belegzeilen nicht anzeigen';
            DataClassification = CustomerContent;
        }
        field(50008; HISPurchOrderHeaderExtTextCode; Code[20])
        {
            Caption = 'Purchase Order Header Ext. Text Code', Comment = 'Textbaustein Kopftext EK Bestellung';
            DataClassification = CustomerContent;
            TableRelation = "Standard Text".Code;
        }
        field(50009; HISPrintAddAddrBeforeDocLine; Boolean)
        {
            Caption = 'Print additional adresses before document lines', Comment = 'Zusatzadressen vor den Belegzeilen drucken';
            DataClassification = CustomerContent;
        }
        field(50010; "HISHouse Number"; Text[10])
        {
            Caption = 'House Number';
            DataClassification = CustomerContent;
        }
        field(50011; "HISFloor Number"; Text[10])
        {
            Caption = 'Floor Number';
            DataClassification = CustomerContent;
        }
        field(50012; "HISRoom Number"; Text[10])
        {
            Caption = 'Room Number';
            DataClassification = CustomerContent;
        }
        field(50013; "HISIC-Partnercode"; Code[20])
        {
            Caption = 'IC-Partnercode';
            DataClassification = CustomerContent;
        }
        field(50015; "HISWarning Message Text"; Text[150])
        {
            Caption = 'Warning Message Text';
            DataClassification = CustomerContent;
        }
        field(50016; HISWarningMessageActive; Boolean)
        {
            Caption = 'Warning Message active';
            DataClassification = CustomerContent;
            trigger OnValidate()
            var
                CompanyRec: Record Company;
                CompInf: Record "Company Information";
                DoUpdate: Boolean;
                UpdateAllCompaniesLabel: Label 'Update Warning Message for all companies?';
                DeactivateWithDifferentWarningLabel: Label 'Company %1 has a different Warning active. Do you want to deactivate it anyway?';
                ActivateWithDifferentWarningLabel: Label 'Company %1 has a different Warning active. Do you want to overwrite Settings?';


            begin
                if rec.HISWarningMessageActive then
                    if Rec."HISWarning Message Text" = '' then
                        Rec.TestField("HISWarning Message Text");

                if confirm(UpdateAllCompaniesLabel) then
                    CompanyRec.SetFilter(Name, '<>%1', CurrentCompany);
                if CompanyRec.FindSet(true) then
                    repeat
                        CompInf.ChangeCompany(CompanyRec.Name);
                        if CompInf.Get() then begin

                            DoUpdate := true;

                            if CompInf."HISWarning Message Text" <> rec."HISWarning Message Text" then begin
                                if (CompInf.HISWarningMessageActive) and (rec.HISWarningMessageActive) then
                                    if not confirm(ActivateWithDifferentWarningLabel, false, CompInf.Name) then
                                        DoUpdate := false;
                                if (CompInf.HISWarningMessageActive) and (not rec.HISWarningMessageActive) then
                                    if not confirm(DeactivateWithDifferentWarningLabel, false, CompInf.Name) then
                                        DoUpdate := false;
                            end;

                            if DoUpdate then begin
                                CompInf."HISWarning Message Text" := Rec."HISWarning Message Text";
                                CompInf.HISWarningMessageActive := Rec.HISWarningMessageActive;
                                CompInf.Modify();
                            end;
                        end;
                    until CompanyRec.Next() = 0;
            end;
        }

    }
}
