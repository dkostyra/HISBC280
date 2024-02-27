/*
// ToDo : Extend enum for Usage in Report Selection if necessary
tableextension 50110 "HISCustom Report Selection" extends "Custom Report Selection"
{
    // #1..51
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-10  stw     270          Insert usage for Sales Proforma Cr. M.
    fields
    {
        modify(Usage)
        {
            OptionCaption = 'S.Quote,S.Order,S.Invoice,S.Cr.Memo,S.Test,P.Quote,P.Order,P.Invoice,P.Cr.Memo,P.Receipt,P.Ret.Shpt.,P.Test,B.Stmt,B.Recon.Test,B.Check,Reminder,Fin.Charge,Rem.Test,F.C.Test,Prod.Order,S.Blanket,P.Blanket,M1,M2,M3,M4,Inv1,Inv2,Inv3,SM.Quote,SM.Order,SM.Invoice,SM.Credit Memo,SM.Contract Quote,SM.Contract,SM.Test,S.Return,P.Return,S.Shipment,S.Ret.Rcpt.,S.Work Order,Invt.Period Test,SM.Shipment,S.Test Prepmt.,P.Test Prepmt.,S.Arch.Quote,S.Arch.Order,P.Arch.Quote,P.Arch.Order,S.Arch.Return,P.Arch.Return,Asm.Order,P.Asm.Order,S.Order Pick Instruction,S.Adv.Inv,S.Adv.Cr.M,S.Adv.Cl.Cr.M,P.Adv.Inv,P.Adv.Cr.M,P.Adv.Cl.Cr.M,,S.Prof.Cr.M

,,,,,,S.Contr.Conf.,,,,,,,,,,,,,,,,,P.V.Remit., C.Statement, V.Remittance, JQ, S.Invoice Draft, Pro Forma S. Invoice, S.Arch.Blanket, P.Arch.Blanket, Phys.Invt.Order Test, Phys.Invt.Order, P.Phys.Invt.Order, Phys.Invt.Rec., P.Phys.Invt.Rec.';

            //Unsupported feature: Property Modification (OptionString) on "Usage(Field 3)".
        }
    }
}
*/
