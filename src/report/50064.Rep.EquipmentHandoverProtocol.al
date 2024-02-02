report 50064 "HISEquipment Handover Protocol"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/EquipmentHandoverProtocol.rdlc';
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem(Equipment; HISEquipment)
        {
            CalcFields = "Vendor Name";
            column(Eq_ID; Equipment."Equipment No.")
            {
            }
            column(Eq_Type; Type)
            {
            }
            column(Eq_No; "No.")
            {
            }
            dataitem(CopyLoop; "Integer")
            {
                DataItemTableView = SORTING(Number);
                column(OutputNo; OutputNo) { }
                dataitem(PageLoop; "Integer")
                {
                    DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                    column(PageLoop_Number; Number)
                    {
                    }
                    column(Eq_Description; Equipment.Description)
                    {
                    }
                    column(Eq_Manufacturer; Equipment.Manufacturer)
                    {
                    }
                    column(Eq_SerialNo; Equipment."Serial No.")
                    {
                    }
                    column(Eq_Model; Equipment.Model)
                    {
                    }
                    column(Eq_SerNo_Manufacturer; Equipment."Serial No. Manufacturer")
                    {
                    }
                    column(Eq_Responsible_No; Equipment.Responsible)
                    {
                    }
                    column(Eq_Responsible_Name; Equipment."Responsible Name")
                    {
                    }
                    column(Eq_Responsible_from; Equipment."Responsible from")
                    {
                    }
                    column(Eq_Responsible_to; Equipment."Responsible to")
                    {
                    }
                    column(Eq_Acquisition_Date; Equipment."Acquisition date")
                    {
                    }
                    column(Eq_Test_mandatory; Equipment."Test Mandatory")
                    {
                    }
                    column(Eq_Detail_Descr; Equipment.Accessories)
                    {
                    }
                    column(Eq_Purch_Price; Equipment."Purchase Price")
                    {
                    }
                    column(Eq_Guarantee_Date; Equipment."Guarantee Ending Date")
                    {
                    }
                    column(Eq_VendorName; Equipment."Vendor Name")
                    {
                    }
                    column(Eq_Acq_Date; Equipment."Acquisition date")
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
                    column(Eq_Picture; Equipment.Picture)
                    {
                    }
                    column(ContinuedCaption; ContinuedCaptionLbl)
                    {
                    }
                    column(ShowSpareParts; ShowSpareParts)
                    {
                    }
                    column(ShowTests; ShowTests)
                    {
                    }
                    column(ShowKFZ; ShowKFZ)
                    {
                    }
                    dataitem(Resource; Resource)
                    {
                        DataItemLink = "No." = FIELD(Responsible);
                        DataItemLinkReference = Equipment;
                        column(Res_GlobalDim1Cdoe; Resource."Global Dimension 1 Code")
                        {
                        }
                    }
                    dataitem("Equipment Spare Part"; "HISEquipment Spare Part")
                    {
                        DataItemLink = "No." = FIELD("Equipment No.");
                        DataItemLinkReference = Equipment;
                        DataItemTableView = SORTING("No.", Code) ORDER(Ascending) WHERE(Hidden = CONST(false));
                        column(Sp_Eq_ID; "Equipment Spare Part"."Equipment No.")
                        {
                        }
                        column(Sp_Description; "Equipment Spare Part".Description)
                        {
                        }
                        column(Sp_Quantity; "Equipment Spare Part".Quantity)
                        {
                        }
                    }
                    dataitem("Equipment Check Entry"; "HISEquipment Check Entry")
                    {
                        DataItemLink = "Equipment No." = FIELD("Equipment No.");
                        DataItemLinkReference = Equipment;
                        DataItemTableView = SORTING(Date) ORDER(Ascending) WHERE("Entry Type" = CONST(test), Open = CONST(true));
                        column(Check_Date; "Equipment Check Entry".Date)
                        {
                        }
                        column(Check_Type; "Equipment Check Entry"."Test Type")
                        {
                        }
                        column(Check_Description; "Equipment Check Entry"."Test Description")
                        {
                        }
                        column(Check_Internal; "Equipment Check Entry"."Internal Test")
                        {
                        }
                    }
                }

                trigger OnAfterGetRecord()
                var
                    PrepmtPurchLine: Record "Purchase Line" temporary;
                    TempPurchLine: Record "Purchase Line" temporary;
                begin
                end;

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
                if EqSpareParts.FindFirst then
                    ShowSpareParts := true;
                ShowSpareParts := not ShowSpareParts;

                ShowTests := false;
                EqCheckEntry.SetRange("Equipment No.", Equipment."Equipment No.");
                EqCheckEntry.SetRange("Entry Type", EqCheckEntry."Entry Type"::test);
                EqCheckEntry.SetRange(Open, true);
                if EqCheckEntry.FindFirst then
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
            DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
            column(LogoPicture; CompanyInfo.Picture)
            {
            }
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnPreReport()
    begin
        CompanyInfo.Get;
        CompanyInfo.CalcFields(Picture);
        DocTextTranslation.GetLanguage('');
        //NoOfCopies := 2;
    end;

    var
        CompanyInfo: Record "Company Information";
        DocTextTranslation: Record KVSKBADocumentTextTranslation;
        ContinuedCaptionLbl: Label 'Continued';
        NoOfCopies: Integer;
        NoOfLoops: Integer;
        CopyText: Text[30];
        OutputNo: Integer;
        FirstPage: Boolean;
        ShowSpareParts: Boolean;
        ShowTests: Boolean;
        ShowKFZ: Boolean;
        EqSpareParts: Record "HISEquipment Spare Part";
        EqCheckEntry: Record "HISEquipment Check Entry";
}

