pageextension 50483 HISpageextension50483 extends "Soft-Terminal Passwort Cha./T"
{
    layout
    {
        modify(GtClockText)
        {
            ApplicationArea = All;
        }
        modify(GIDSEARCHINP)
        {
            ApplicationArea = All;
        }
        modify(GIDEMPLINP)
        {
            ApplicationArea = All;
        }
        modify(GIDPASSOLDINP)
        {
            ApplicationArea = All;
        }
        modify(GIDEMPLPASSOLDINP)
        {
            ApplicationArea = All;
        }
        modify(GIDPASSNEWINP)
        {
            ApplicationArea = All;
        }
        modify(GIDPASSCONINP)
        {
            ApplicationArea = All;
        }
        modify(GtName)
        {
            ApplicationArea = All;
        }
    }
    actions
    {
        modify(BtnOK)
        {
            ApplicationArea = All;
        }
        modify(BtnCancel)
        {
            ApplicationArea = All;
        }
    }

    //Unsupported feature: Property Modification (Subtype) on "GrUserLine(Variable 1113500023)".

    //var
    //>>>> ORIGINAL VALUE:
    //GrUserLine : "User Line/T";
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GrUserLine : "User Line Vol.1/T";
    //Variable type has not been exported.


    //Unsupported feature: Code Modification on "OnOpenPage".

    //trigger OnOpenPage()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    GrSetup.Get('1');
    GrSetup2.Get('1');

    GbGIDPASSOLDINPVisible := true;
    GbGIDEMPLPASSOLDINPVisible := true;
    GbGIDEMPLINPVisible := true;
    GbGIDEMPLTEXTINPVisible := true;
    GbGIDSEARCHINPVisible := true;
    GbGIDSEARCHTEXTINPVisible := true;

    GoNumberBlockActiv := GrSetup2."CC/ST FDC Number-Block active";
    if UpperCase(UserId) <> '' then begin
      GrUserLine.Reset;
      GrUserLine.SetRange(GrUserLine."User No.",UpperCase(UserId));
      if GrUserLine.Find('-') then begin
        if GrUserLine."CC/Soft-Term. Control" then begin
          GoNumberBlockActiv := GrUserLine."CC/ST FDC Number-Block active";
        end;
      end;
    end;
    {
    IF (GoNumberBlockActiv = GoNumberBlockActiv::Zeitwirtschaft) OR
       (GoNumberBlockActiv = GoNumberBlockActiv::"Zeitwirtschaft/BDE") THEN BEGIN
      CurrPage.GIDNUM1.VISIBLE(TRUE);
      CurrPage.GIDNUM2.VISIBLE(TRUE);
      CurrPage.GIDNUM3.VISIBLE(TRUE);
      CurrPage.GIDNUM4.VISIBLE(TRUE);
      CurrPage.GIDNUM5.VISIBLE(TRUE);
      CurrPage.GIDNUM6.VISIBLE(TRUE);
      CurrPage.GIDNUM7.VISIBLE(TRUE);
      CurrPage.GIDNUM8.VISIBLE(TRUE);
      CurrPage.GIDNUM9.VISIBLE(TRUE);
      CurrPage.GIDNUM0.VISIBLE(TRUE);
      CurrPage.GIDNUMENTER.VISIBLE(TRUE);
      CurrPage.GIDNUMBYTEDEL.VISIBLE(TRUE);
      CurrPage.GIDNUMFIELDDEL.VISIBLE(TRUE);
    END ELSE BEGIN
      CurrPage.GIDNUM1.VISIBLE(FALSE);
      CurrPage.GIDNUM2.VISIBLE(FALSE);
      CurrPage.GIDNUM3.VISIBLE(FALSE);
      CurrPage.GIDNUM4.VISIBLE(FALSE);
      CurrPage.GIDNUM5.VISIBLE(FALSE);
      CurrPage.GIDNUM6.VISIBLE(FALSE);
      CurrPage.GIDNUM7.VISIBLE(FALSE);
      CurrPage.GIDNUM8.VISIBLE(FALSE);
      CurrPage.GIDNUM9.VISIBLE(FALSE);
      CurrPage.GIDNUM0.VISIBLE(FALSE);
      CurrPage.GIDNUMENTER.VISIBLE(FALSE);
      CurrPage.GIDNUMBYTEDEL.VISIBLE(FALSE);
      CurrPage.GIDNUMFIELDDEL.VISIBLE(FALSE);
    END;
    }

    GbGIDEMPLPASSOLDINPVisible := false;
    GbGIDPASSOLDINPVisible := true;
    GbGIDEMPLINPVisible := false;
    GbGIDEMPLTEXTINPVisible := false;
    GbGIDSEARCHINPVisible := false;
    GbGIDSEARCHTEXTINPVisible := false;
    if GrSetup2."CC/Soft-Term. with Empl-No." then begin
      GbGIDEMPLPASSOLDINPVisible := true;
      GbGIDPASSOLDINPVisible := false;
      GbGIDEMPLINPVisible := true;
      GbGIDEMPLTEXTINPVisible := true;
    end;
    if GrSetup2."CC/Soft-Term. with Search Item" then begin
      GbGIDEMPLPASSOLDINPVisible := true;
      GbGIDPASSOLDINPVisible := false;
      GbGIDSEARCHINPVisible := true;
      GbGIDSEARCHTEXTINPVisible := true;
    end;
    if GbGIDEMPLINPVisible then begin
      //CurrPage.GIDEMPLINP.ACTIVATE;
    end else begin
      if GbGIDSEARCHINPVisible then begin
        //CurrPage.GIDSEARCHINP.ACTIVATE;
      end else begin
        //CurrPage.GIDPASSOLDINP.ACTIVATE;
      end;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..10
    #54..71
    */
    //end;
}

