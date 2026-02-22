
page 50108 AALFRoleCenterFactBox
{
    caption = 'Aktuelle Status Übersicht über alle Aufträge';
    PageType = CardPart;
    RefreshOnActivate = true;
    SourceTable = "Sales Header";

    layout
    {
        area(Content)
        {

            cuegroup("Anzahl Angebote")
            {
                Caption = 'ANGEBOTE';
                ShowCaption = true;
                field("Anzahl offene Angebote"; rec."ALLE Angebote Offen")
                {
                    caption = 'offene Angebote';
                    ApplicationArea = All;
                    DrillDownPageID = "AALFNGSalesQuotePageList";

                }
                field("Anzahl freigebenen Angebote"; rec."ALLE Angebote freigegeben")
                {

                    caption = 'freigegebene Angebote';
                    ApplicationArea = All;
                    DrillDownPageID = "AALFNGSalesQuotePageList";
                }
                field("Anzahl gedruckte/versendete Angebote"; rec."ALLE Angebote gedruckt")
                {

                    caption = 'gedruckte/versendete Angebote';
                    ApplicationArea = All;
                    DrillDownPageID = "AALFNGSalesQuotePageList";
                }

            }



            cuegroup("Anzahl Aufträge")
            {
                Caption = 'AUFTRÄGE';
                ShowCaption = true;
                field("Anzahl offene Aufträge"; rec."ALLE Aufträge Offen")
                {
                    caption = 'offene Aufträge';
                    ApplicationArea = All;
                    DrillDownPageID = "AALFNGSalesOrderPageList";

                }
                field("Anzahl freigebenen Aufträge"; rec."ALLE Aufträge freigegeben")
                {

                    caption = 'freigegebene Aufträge';
                    ApplicationArea = All;
                    DrillDownPageID = "AALFNGSalesOrderPageList";
                }
                field("Anzahl gedruckte/versendete Aufträge"; rec."ALLE Aufträge gedruckt")
                {

                    caption = 'gedruckte/versendete Aufträge';
                    ApplicationArea = All;
                    DrillDownPageID = "AALFNGSalesOrderPageList";
                }
            }

            cuegroup("Anzahl Leistungen")
            {
                Caption = 'LEISTUNGEN';
                ShowCaption = true;
                field("Anzahl offene Leistungen"; rec."ALLE Leistungen Offen")
                {
                    caption = 'offene Leistungen';
                    ApplicationArea = All;
                    DrillDownPageID = "AALFSaleLFLeistungPageList";

                }
                field("Anzahl freigebenen Leistunnge"; rec."ALLE Leistungen freigegeben")
                {

                    caption = 'freigegebene Leistungen';
                    ApplicationArea = All;
                    DrillDownPageID = "AALFSaleLFLeistungPageList";
                }
                field("Anzahl gedruckte/versendete Leistungen"; rec."ALLE Leistungen gedruckt")
                {

                    caption = 'gedruckte/versendete Leistungen';
                    ApplicationArea = All;
                    DrillDownPageID = "AALFSaleLFLeistungPageList";
                }
            }

            cuegroup("Anzahl Rechnugen")
            {
                Caption = 'RECHNUNGEN';
                ShowCaption = true;
                field("Anzahl offene Rechnungen"; rec."ALLE Rechnungen Offen")
                {
                    caption = 'offene Rechnungen';
                    ApplicationArea = All;
                    DrillDownPageID = "AALFSalesInvoicePageList";

                }
                field("Anzahl freigebenen Rechnungen"; rec."ALLE Rechnungen freigegeben")
                {

                    caption = 'freigegebene Rechnungen';
                    ApplicationArea = All;
                    DrillDownPageID = "AALFSalesInvoicePageList";
                }
                field("Anzahl gedruckte/versendete Rechnungen"; rec."ALLE Rechnungen gedruckt")
                {

                    caption = 'gedruckte/versendete Rechnungen';
                    ApplicationArea = All;
                    DrillDownPageID = "AALFSalesInvoicePageList";
                }
            }

            cuegroup(SalesKundeActionontainer)
            {
                Caption = 'Kunden erstellen';

                actions
                {
                    action(NeuerKunde)
                    {
                        ApplicationArea = All;
                        Image = TileNew;
                        RunObject = page "AALFKundenCard";
                        RunPageMode = Create;
                    }
                }
            }
            cuegroup(SalesQuotaActionontainer)
            {
                Caption = 'Angebot erstellen';

                actions
                {
                    action(NeuesAngebot)
                    {
                        ApplicationArea = All;
                        Image = TileNew;
                        // trigger OnAction()
                        // begin
                        //     _ProjektnummerAufNull();
                        //     page.run(PAGE::"Sales Quote");
                        // end;
                        RunObject = page "Sales Quote";
                        RunPageMode = Create;
                    }
                }
            }

            cuegroup(SalesQrderActionontainer)
            {
                Caption = 'Auftrag erstellen';

                actions
                {
                    action(NeuerAufrag)
                    {
                        ApplicationArea = All;
                        Image = TileNew;
                        RunObject = page "Sales Order";
                        RunPageMode = Create;
                    }
                }
            }
            cuegroup(SalesLFActionontainer)
            {
                Caption = 'Leistung erstellen';

                actions
                {
                    action(NeueLeistung)
                    {
                        ApplicationArea = All;
                        Image = TileNew;
                        RunObject = page "Sales LFLeistungen";
                        RunPageMode = Create;
                    }
                }
            }
            cuegroup(SalesInvoiceActionontainer)
            {
                Caption = 'Rechnung erstellen';

                actions
                {
                    action(NeueRechnung)
                    {
                        ApplicationArea = All;
                        Image = TileNew;
                        RunObject = page "Sales Invoice";
                        RunPageMode = Create;
                    }
                }
            }
            cuegroup(SalesProjektActionontainer)
            {
                Caption = 'Projekt erstellen';

                actions
                {
                    action(NeuesProjekt)
                    {
                        ApplicationArea = All;
                        Image = TileNew;
                        //RunObject = codeunit ProjectNrReset;
                        RunObject = page "AALFNGProjekteCard";
                        RunPageMode = Create;
                    }
                }
            }
        }

    }


    trigger OnOpenPage()
    var
        PostingNotifi: Notification;
        PostingNotilbl: Label 'Arbeitsdatum ist unterschiedlich vom Systemdatum. Bitte prüfen Sie Ihre Datumseinstellungen.';
        CheckArbeitsdatum: label 'Prüfe-Arbeitsdatum?';
    begin
        _ProjektnummerAufNull();
        if WorkDate <> Today then begin
            PostingNotifi.message(PostingNotilbl);
            PostingNotifi.scope := NotificationScope::LocalScope;
            PostingNotifi.AddAction(CheckArbeitsdatum, Codeunit::"NotificationHandler", 'OpenMySetting');
            PostingNotifi.Send();
        end;
    end;

    procedure _ProjektnummerAufNull()
    var
        _PNR: Code[20];
    // Wir setzten die Projektnummer auf Null
    begin
        SetPrNr.SPN(_PNR);
    end;

    var
        SetPrNr: Codeunit SetGetPrNr;

}

page 50112 AALFRoleCenterFactBoxMobile
{
    caption = 'Aktuelle Status Übersicht über alle Aufträge';
    PageType = CardPart;
    RefreshOnActivate = true;
    SourceTable = "Sales Header";

    layout
    {
        area(Content)
        {

            cuegroup("Anzahl Leistungen")
            {
                Caption = 'LEISTUNGEN';
                ShowCaption = true;
                field("Anzahl offene Leistungen"; rec."ALLE Leistungen Offen")
                {
                    caption = 'offene Leistungen';
                    ApplicationArea = All;
                    DrillDownPageID = "AALFSaleLFLeistungPageList";

                }
                field("Anzahl freigebenen Leistunnge"; rec."ALLE Leistungen freigegeben")
                {

                    caption = 'freigegebene Leistungen';
                    ApplicationArea = All;
                    DrillDownPageID = "AALFSaleLFLeistungPageList";
                }
                field("Anzahl gedruckte/versendete Leistungen"; rec."ALLE Leistungen gedruckt")
                {

                    caption = 'gedruckte/versendete Leistungen';
                    ApplicationArea = All;
                    DrillDownPageID = "AALFSaleLFLeistungPageList";
                }
            }

             cuegroup(SalesLFActionontainer)
            {
                Caption = 'Leistung erstellen';

                actions
                {
                    action(NeueLeistung)
                    {
                        ApplicationArea = All;
                        Image = TileNew;
                        RunObject = page "Sales LFLeistungen";
                        RunPageMode = Create;
                    }
                }
            }
        }

    }


    trigger OnOpenPage()
    var
        PostingNotifi: Notification;
        PostingNotilbl: Label 'Arbeitsdatum ist unterschiedlich vom Systemdatum. Bitte prüfen Sie Ihre Datumseinstellungen.';
        CheckArbeitsdatum: label 'Prüfe-Arbeitsdatum?';
    begin
        _ProjektnummerAufNull();
        if WorkDate <> Today then begin
            PostingNotifi.message(PostingNotilbl);
            PostingNotifi.scope := NotificationScope::LocalScope;
            PostingNotifi.AddAction(CheckArbeitsdatum, Codeunit::"NotificationHandler", 'OpenMySetting');
            PostingNotifi.Send();
        end;
    end;

    procedure _ProjektnummerAufNull()
    var
        _PNR: Code[20];
    // Wir setzten die Projektnummer auf Null
    begin
        SetPrNr.SPN(_PNR);
    end;

    var
        SetPrNr: Codeunit SetGetPrNr;

}

codeunit 50109 NotificationHandler
{
    Procedure OpenMySetting(PostingNotif: Notification)
    begin
        page.run(page::"User Settings"); // Seite Arbeitsdatum Einstellungen
    end;
}

codeunit 50108 ProjectNrReset
{
    trigger OnRun()
    var
        _jobs: Record Job;
    begin
        SetPrNr.SPN(_PNR);
        _jobs.Reset();
        page.Run(page::"AALFNGProjekteCard", _jobs);
    end;

    var
        SetPrNr: Codeunit SetGetPrNr;
        _PNR: Code[20];
}

