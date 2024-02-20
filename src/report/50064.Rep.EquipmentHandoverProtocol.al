report 50064 "HISEquipment Handover Protocol"
{
    ApplicationArea = All;
    Caption = 'HISEquipment Handover Protocol';
    DefaultLayout = RDLC;
    PreviewMode = PrintLayout;
    RDLCLayout = './src/layout/EquipmentHandoverProtocol.rdlc';
    dataset
    {
        dataitem(Equipment; HISEquipment)
        {
            CalcFields = "Vendor Name";
            column(Eq_ID; Equipment."Equipment No.")
            {
            }
            column(Eq_No; "No.")
            {
            }
            column(Eq_Type; Type)
            {
            }
            dataitem(CopyLoop; "Integer")
            {
                DataItemTableView = sorting(Number);
                column(OutputNo; OutputNo) { }
                dataitem(PageLoop; "Integer")
                {
                    DataItemTableView = sorting(Number) where(Number = const(1));
                    column(ContinuedCaption; ContinuedCaptionLbl)
                    {
                    }
                    column(Eq_Acq_Date; Equipment."Acquisition date")
                    {
                    }
                    column(Eq_Acquisition_Date; Equipment."Acquisition date")
                    {
                    }
                    column(Eq_Description; Equipment.Description)
                    {
                    }
                    column(Eq_Detail_Descr; Equipment.Accessories)
                    {
                    }
                    column(Eq_Guarantee_Date; Equipment."Guarantee Ending Date")
                    {
                    }
                    column(Eq_Manufacturer; Equipment.Manufacturer)
                    {
                    }
                    column(Eq_Model; Equipment.Model)
                    {
                    }
                    column(Eq_Picture; Equipment.Picture)
                    {
                    }
                    column(Eq_Purch_Price; Equipment."Purchase Price")
                    {
                    }
                    column(Eq_Responsible_from; Equipment."Responsible from")
                    {
                    }
                    column(Eq_Responsible_Name; Equipment."Responsible Name")
                    {
                    }
                    column(Eq_Responsible_No; Equipment.Responsible)
                    {
                    }
                    column(Eq_Responsible_to; Equipment."Responsible to")
                    {
                    }
                    column(Eq_SerialNo; Equipment."Serial No.")
                    {
                    }
                    column(Eq_SerNo_Manufacturer; Equipment."Serial No. Manufacturer")
                    {
                    }
                    column(Eq_Test_mandatory; Equipment."Test Mandatory")
                    {
                    }
                    column(Eq_VendorName; Equipment."Vendor Name")
                    {
                    }
                    column(FooterText_Left1; DocTextTranslation."Footer Text Left 1")
                    {
                    }
                    column(FooterText_Left2; DocTextTranslation."Footer Text Left 2")
                    {
                    }
                    column(FooterText_Left3; DocTextTranslation."Footer Text Left 3")
                    {
                    }
                    column(FooterText_Left4; DocTextTranslation."Footer Text Left 4")
                    {
                    }
                    column(FooterText_Left5; DocTextTranslation."HISFooter Text Left 5")
                    {
                    }
                    column(FooterText_Left6; DocTextTranslation."HISFooter Text Left 6")
                    {
                    }
                    column(FooterText_Left7; DocTextTranslation."HISFooter Text Left 7")
                    {
                    }
                    column(FooterText_Right1; DocTextTranslation."Footer Text Right 1")
                    {
                    }
                    column(FooterText_Right2; DocTextTranslation."Footer Text Right 2")
                    {
                    }
                    column(FooterText_Right3; DocTextTranslation."Footer Text Right 3")
                    {
                    }
                    column(FooterText_Right4; DocTextTranslation."Footer Text Right 4")
                    {
                    }
                    column(FooterText_Right5; DocTextTranslation."HISFooter Text Right 5")
                    {
                    }
                    column(FooterText_Right6; DocTextTranslation."HISFooter Text Right 6")
                    {
                    }
                    column(FooterText_Right7; DocTextTranslation."HISFooter Text Right 7")
                    {
                    }
                    column(PageLoop_Number; Number)
                    {
                    }
                    column(ShowKFZ; ShowKFZ)
                    {
                    }
                    column(ShowSpareParts; ShowSpareParts)
                    {
                    }
                    column(ShowTests; ShowTests)
                    {
                    }
                    dataitem(Resource; Resource)
                    {
                        DataItemLink = "No." = field(Responsible);
                        DataItemLinkReference = Equipment;
                        column(Res_GlobalDim1Cdoe; Resource."Global Dimension 1 Code")
                        {
                        }
                    }
                    dataitem("Equipment Spare Part"; "HISEquipment Spare Part")
                    {
                        DataItemLink = "No." = field("Equipment No.");
                        DataItemLinkReference = Equipment;
                        DataItemTableView = sorting("No.", Code) order(ascending) where(Hidden = const(false));
                        column(Sp_Description; "Equipment Spare Part".Description)
                        {
                        }
                        column(Sp_Eq_ID; "Equipment Spare Part"."Equipment No.")
                        {
                        }
                        column(Sp_Quantity; "Equipment Spare Part".Quantity)
                        {
                        }
                    }
                    dataitem("Equipment Check Entry"; "HISEquipment Check Entry")
                    {
                        DataItemLink = "Equipment No." = field("Equipment No.");
                        DataItemLinkReference = Equipment;
                        DataItemTableView = sorting(Date) order(ascending) where("Entry Type" = const(Test), Open = const(true));
                        column(Check_Date; "Equipment Check Entry".Date)
                        {
                        }
                        column(Check_Description; "Equipment Check Entry"."Test Description")
                        {
                        }
                        column(Check_Internal; "Equipment Check Entry"."Internal Test")
                        {
                        }
                        column(Check_Type; "Equipment Check Entry"."Test Type")
                        {
                        }
                    }
                }

                trigger OnPreDataItem()
                begin
                    NoOfLoops := Abs(NoOfCopies) + 1;
                    CopyText := '';
                    SetRange(Number, 1, NoOfLoops);
                    OutputNo := 0;
                end;
            }

            trigger OnAfterGetRecord()
            begin
                CalcFields(Picture, "Vendor Name");
                ShowSpareParts := false;

                EqSpareParts.SetRange("No.", Equipment."Equipment No.");
                EqSpareParts.SetRange(Hidden, false);
                if EqSpareParts.FindFirst() then
                    ShowSpareParts := true;
                ShowSpareParts := not ShowSpareParts;

                ShowTests := false;
                EqCheckEntry.SetRange("Equipment No.", Equipment."Equipment No.");
                EqCheckEntry.SetRange("Entry Type", EqCheckEntry."Entry Type"::Test);
                EqCheckEntry.SetRange(Open, true);
                if EqCheckEntry.FindFirst() then
                    ShowTests := true;
                ShowTests := not ShowTests;

                ShowKFZ := false;
                if Equipment."Dimension Code" = 'KFZ' then
                    ShowKFZ := true;
                ShowKFZ := not ShowKFZ;
            end;
        }
        dataitem(StaticData; "Integer")
        {
            DataItemTableView = sorting(Number) where(Number = const(1));
            column(LogoPicture; CompanyInfo.Picture)
            {
            }
        }
    }

    labels
    {
    }

    trigger OnPreReport()
    begin
        CompanyInfo.Get();
        CompanyInfo.CalcFields(Picture);
        DocTextTranslation.GetLanguage('');
        //NoOfCopies := 2;
    end;

    var
        CompanyInfo: Record "Company Information";
        EqCheckEntry: Record "HISEquipment Check Entry";
        EqSpareParts: Record "HISEquipment Spare Part";
        DocTextTranslation: Record KVSKBADocumentTextTranslation;
        ShowKFZ: Boolean;
        ShowSpareParts: Boolean;
        ShowTests: Boolean;
        NoOfCopies: Integer;
        NoOfLoops: Integer;
        OutputNo: Integer;
        ContinuedCaptionLbl: Label 'Continued';
        CopyText: Text[30];
}
