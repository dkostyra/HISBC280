// ToDo : Missing Page "CDC Purchase Credit Memos"
// pageextension 50647 "HISCDC Purchase Credit Memos" extends "CDC Purchase Credit Memos"
// {
//     // ---------------------------------------------------------------
//     // KUMAVISION
//     // ---------------------------------------------------------------
//     // No. Date        Dev     ToDo         Description
//     // ---------------------------------------------------------------
//     // 001 2021-11-23  stw     286          New Field HISFinishEntry
//     //
//     // ---------------------------------------------------------------
//     // HÖRMANN INFORMATIONSSYSTEME GmbH
//     // ---------------------------------------------------------------
//     // No. Update  Date        Dev     ToDo         Description
//     // ---------------------------------------------------------------
//     // 001 HIS080  2020-05-11   DAKO   100054386    New Field "Purchase Order Type"
//     // 002 HIS335  2021-09-25   DAKO   HIS335       New Field "aWF Status Name"
//     layout
//     {
//         addafter("Location Code")
//         {
//             field("HISPurchase Order Type"; "Purchase Order Type")
//             {
//                 Description = 'HIS New';
//             }
//         }
//         addafter("Vendor Cr. Memo No.")
//         {
//             field("HISaWF Status Name"; "HISaWF Status Name")
//             {
//                 Description = 'HIS New';
//             }
//         }
//         addafter("Applies-to Doc. Type")
//         {
//             field("HISFinish Entry"; HISFinishEntry)
//             {
//                 Description = 'KVS New';
//             }
//         }
//     }
// }
