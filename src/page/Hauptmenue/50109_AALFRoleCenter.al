
// Aktuelle Version - V1.0.0.2/11.11.2025
//
// Anpasungen: PageCust - Auftrag, Angebot, Rechnung, Lieferschein
// 16.11.25 - Tabelle Job - extension Filterabfrage für sell-to customer nr. bei neu Anlage
// 11.11.25 - RoleCenter - Hinzufügen Servicebereich
// 04.11.25 - RoleCenter - Hinzufügen Auswertung Kunden Projekte
// 28.10.25 - RoleCenter - Hinzufügen Aktionen für Stammdaten und Auftragserfassung
// 21.10.25 - RoleCenter - Grundstruktur erstellt
// 20.10.25 - Profile - AALFProfile, AALFProfileOffice, AALFProfileCustomize erstellt
page 50109 AALFRoleCenter
{
    ApplicationArea = All;
    Caption = 'AALFRoleCenter';
    PageType = RoleCenter;
    UsageCategory = Lists;
    RefreshOnActivate = true;
   
    layout
    {

        area(RoleCenter)
        {
            part(AALFRecAct; AALFRoleCenterFactBox)
            {
                ApplicationArea = All;
            }
            part(AuswertungKundenProjekte; AuswKundeProjekte)
            {
                ApplicationArea = All;
            }

        }
    }

    actions
    {

        area(Processing)
        {

            group("Stammdaten")
            {
                caption = 'Stammdaten';
                Image = Server;

                action("Kunden")
                {
                    ApplicationArea = All;
                    Caption = 'Kunden';
                    Image = Customer;
                    RunObject = Page AALFKundenListe;
                    RunPageMode = view;
                    ToolTip = 'Übersicht Kunden';
                }

                action("Lieferaten")
                {
                    ApplicationArea = All;
                    Caption = 'Lieferanten';
                    Image = Vendor;
                    RunObject = Page AALFLieferantenListe;
                    RunPageMode = view;
                    ToolTip = 'Übersicht Lieferaten';
                }


                action("Artikel")
                {
                    ApplicationArea = All;
                    Caption = 'Artikel';
                    Image = Item;
                    RunObject = Page AALFArtikelListe;
                    RunPageMode = view;
                    ToolTip = 'Übersicht Artikel';
                }

                action("Artikel-Kategorien")
                {
                    ApplicationArea = All;
                    Caption = 'Artike-Kategorien';
                    Image = ItemVariant;
                    RunObject = Page "Item Categories";
                    RunPageMode = view;
                    ToolTip = 'Übersicht Artike-Kategorien';
                }

                action("Mandant")
                {
                    ApplicationArea = All;
                    Caption = 'Mandant';
                    Image = CompanyInformation;
                    RunObject = Page "Company Information";
                    RunPageMode = view;
                    ToolTip = 'Übersicht Mandant';
                }

            }

            group("Auftragserfassung")
            {
                caption = 'Auftragserfassung';
                Image = JobJournal;

                action("Projekte")
                {
                    ApplicationArea = All;
                    Caption = 'Aufträge nach Kunden/Projekte';
                    Image = Job;
                    RunObject = Page "AALFNGProjekte";
                    ToolTip = 'Übersicht Projekte';
                }

                action("AALF: Neues Angebot")
                {
                    ApplicationArea = All;
                    Caption = 'Neues Angebot';
                    Image = NewSalesQuote;
                    RunObject = Page "Sales Quote";
                    RunPageMode = Create;
                    ToolTip = 'Neues Angebot erstellen.';
                }
                action("AALF: Neuer Auftrag")
                {
                    ApplicationArea = All;
                    Caption = 'Neuer Auftrag';
                    Image = Sales;
                    RunObject = Page "Sales Order";
                    RunPageMode = Create;
                    ToolTip = 'Neuen Auftrag erstelllen.';
                }
                action("AALF: Neue Leistung")
                {
                    ApplicationArea = All;
                    Caption = 'Neue Leistung';
                    Image = SalesShipment;
                    RunObject = Page "Sales LFLeistungen";
                    RunPageMode = Create;
                    ToolTip = 'Neue Leistung erfassen.';
                }
                action("AALF: Neue Rechnung")
                {
                    ApplicationArea = All;
                    Caption = 'Neue Rechnung';
                    Image = Invoice;
                    RunObject = Page "Sales Invoice";
                    RunPageMode = Create;
                    ToolTip = 'Neue Rechnung erstellen.';
                }
            }

            group("Service")
            {

                caption = 'Services';
                Image = Report;
                action("Serviceartikel")
                {
                    //ApplicationArea = all;
                    ApplicationArea = Service;
                    caption = 'Serviceartikel';
                    image = ServiceItem;
                    RunObject = Page "Service Item List";
                    //RunPageMode = Create;
                    ToolTip = 'Zeige die Serviceartikel';
                }
                action("Serviceveträge")
                {
                    //ApplicationArea = all;
                    ApplicationArea = Service;
                    caption = 'Serviceverträge';
                    image = ServiceAgreement;
                    RunObject = Page "Service Contracts";
                    //RunPageMode = Create;
                    ToolTip = 'Zeige die Serviceverträge';
                }
                action("Serviceaufträge")
                {
                    //ApplicationArea = all;
                    ApplicationArea = Service;
                    caption = 'Serviceaufträge';
                    image = ServiceOrderSetup;
                    RunObject = Page "Service Orders";
                    //RunPageMode = Create;
                    ToolTip = 'Zeige die Serviceaufträge';
                }
                action("Serviceaufträge erstellen")
                {
                    //ApplicationArea = all;
                    ApplicationArea = Service;
                    caption = 'Serviceaufträge erstellen';
                    image = ServiceOrderSetup;
                    RunObject = Report "create contract service orders";
                    //RunPageMode = Create;
                    ToolTip = 'Zeige die Serviceaufträge';
                }
                action("DISPO/Einsatzplanung")
                {
                    //ApplicationArea = all;
                    ApplicationArea = Service;
                    caption = 'DISPO/Einsatzplanung';
                    image = ServiceTasks;
                    RunObject = Page "Dispatch Board";
                    //RunPageMode = Create;
                    ToolTip = 'disponiere Serviceaufträge';
                }
                action("Servicemanagement")
                {
                    //ApplicationArea = all;
                    ApplicationArea = Service;
                    caption = 'Servicemanagement';
                    image = ServiceSetup;
                    RunObject = Page "Service Mgt. Setup";
                    //RunPageMode = Create;
                    ToolTip = 'Zeige die Servicemanagement Einrichtung';
                }

            }


            group("Auswertungen")
            {
                caption = 'Auswertungen';
                Image = Report;

                action("BerichtsLayoutSel")
                {
                    ApplicationArea = all;
                    caption = 'Auswahl Berichts Layout';
                    image = Report2;
                    RunObject = Page "Report Layout Selection";
                    //RunPageMode = Create;
                    ToolTip = 'Auswahl Berichts Layout';
                }

                action("BerichtsLayout")
                {
                    ApplicationArea = all;
                    caption = 'Alle Berichts Layout';
                    image = Report;
                    RunObject = Page "Report Layouts";
                    //RunPageMode = Create;
                    ToolTip = 'Alle Berichts Layout';
                }
            }


            group("Datenpflege")
            {

                caption = 'Datenpflege';
                Image = Setup;


                action("Datenübernahme")
                {
                    ApplicationArea = All;
                    Caption = 'Datenübernahme';
                    Image = Database;
                    RunObject = Page "Config. Packages";
                    ToolTip = 'Datenübernahme';
                }
                action("Einrichten-Mandant")
                {
                    ApplicationArea = All;
                    Caption = 'Einrichten-Mandant';
                    Image = CompanyInformation;
                    RunObject = Page "Company Information";
                    ToolTip = 'Einrichten-Mandant';
                }
                action("Benutzer-Verwaltung")
                {
                    ApplicationArea = All;
                    Caption = 'Benutzer-Verwaltung';
                    Image = UserSetup;
                    RunObject = Page "Users";
                    ToolTip = 'Benutzer-Verwaltung';
                }
                action("Verkäufer/Einkäufer")
                {
                    ApplicationArea = All;
                    Caption = 'Verwaltung Verkäufer/Einkäufer';
                    Image = UserSetup;
                    RunObject = Page "Salespersons/Purchasers";
                    ToolTip = 'Verwaltung Verkäufer/Einkäufer';
                }
                action("Dimensionen")
                {
                    ApplicationArea = All;
                    Caption = 'Verwaltung Dimensionen';
                    Image = UserSetup;
                    RunObject = Page "Dimensions";
                    ToolTip = 'Verwaltung Dimensionen';
                }
                action("Preislisten")
                {
                    ApplicationArea = All;
                    Caption = 'Preislisten';
                    Image = Price;
#pragma warning disable AL0432
                    RunObject = Page "Sales Line Discounts";
                    ToolTip = 'Preislisten';
                }
            }
            group("Systemverwaltung")
            {
                caption = 'Systemverwaltung';
                Image = SetupFluent;

                action("Feature")
                {
                    ApplicationArea = All;
                    Caption = 'Feature';
                    Image = Administration;
                    RunObject = Page "Feature Management";
                    ToolTip = 'Feature';
                }

                action("Fibu-Einrichtung")
                {
                    ApplicationArea = All;
                    Caption = 'Fibu-Einrichtung';
                    Image = GeneralLedger;
                    RunObject = Page "General Ledger Setup";
                    ToolTip = 'Fibu-Einrichtung';
                }


                action("MWST Buchungsmatrix")
                {
                    ApplicationArea = All;
                    Caption = 'MWST Buchungsmatrix';
                    Image = VATPostingSetup;
                    RunObject = Page "VAT Posting Setup";
                    ToolTip = 'MWST Buchungsmatrix';
                }
                action("Nummern-Serien")
                {
                    ApplicationArea = All;
                    Caption = 'Nummernserien';
                    Image = SerialNoProperties;
                    RunObject = Page "No. Series";
                    ToolTip = 'Nummernserien';
                }
                action("Mengeneinheiten")
                {
                    ApplicationArea = All;
                    Caption = 'Mengeneinheiten';
                    Image = UnitOfMeasure;
                    RunObject = Page "Units of Measure";
                    ToolTip = 'Mengeneinheiten';
                }
                action("Einrichten-Verkauf")
                {
                    ApplicationArea = All;
                    Caption = 'Einrichten-Verkauf';
                    Image = ReceivablesPayablesSetup;
                    RunObject = Page "Sales & Receivables Setup";
                    ToolTip = 'Einrichten-Verkauf';
                }
                action("Standardtext-Code")
                {
                    ApplicationArea = All;
                    Caption = 'Standardtext-Code';
                    Image = TaxSetup;
                    RunObject = Page "Standard Text Codes";
                    ToolTip = 'Standardtext-Code';
                }
                action("Manuell-Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Manulle Einrichtung';
                    Image = Setup;
                    RunObject = Page "Manual Setup";
                    ToolTip = 'Manuell Setup';
                }
                action("Lager-Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Lager Einrichtung';
                    Image = InventorySetup;
                    RunObject = Page "Inventory Setup";
                    ToolTip = 'Lager Setup';
                }
                action("Kunden-Vorlagen")
                {
                    ApplicationArea = All;
                    Caption = 'Kunden Vorlagen';
                    Image = InventorySetup;
                    RunObject = Page "Customer Templ. List";
                    ToolTip = 'Kunden Setup';
                }
            }
            Group(Zahlungen)
            {
            action("Eingang von Kundenzahlungen")
                {
                    ApplicationArea = All;
                    Caption = 'Kunden Zahlungen';
                    Image = GeneralLedger;
                    RunObject = Page "Cash Receipt Journal";
                    ToolTip = 'Zahlungen erfassen';
                }               
            }

        }
    }

}

page 50111 AALFRoleCenterMobile
{

    ApplicationArea = All;
    Caption = 'AALFRoleCenterMobile';
    PageType = RoleCenter;
    UsageCategory = Lists;
    RefreshOnActivate = true;

    layout
    {

        area(RoleCenter)
        {
            part(AALFRecActMobile; AALFRoleCenterFactBoxMobile)
            {
                ApplicationArea = All;
          
            }
        }
    }
    actions
    {

        area(Processing)
        {

            group("Stammdaten")
            {
                caption = 'Stammdaten';
                Image = Server;

                action("Kunden")
                {
                    ApplicationArea = All;
                    Caption = 'Kunden';
                    Image = Customer;
                    RunObject = Page AALFKundenListe;
                    RunPageMode = view;
                    ToolTip = 'Übersicht Kunden';
                }

                action("Artikel")
                {
                    ApplicationArea = All;
                    Caption = 'Artikel';
                    Image = Item;
                    RunObject = Page AALFArtikelListe;
                    RunPageMode = view;
                    ToolTip = 'Übersicht Artikel';
                }

            }
        }
    }
}

codeunit 50117 WorkDateHandle
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"System Initialization", OnAfterLogin, '', false, false)]
    local procedure "System Initialization_OnAfterLogin"();
    var
        GeneralLedgerSetup: Record "General Ledger Setup";
    begin
        if GeneralLedgerSetup.Get() then
            if GeneralLedgerSetup.DefaultWorkDate <> 0D then
                WorkDate(GeneralLedgerSetup.DefaultWorkDate)
            else
                WorkDate(Today);
    end;
}
tableextension 50117 GeneralLedgerSetupExt extends "General Ledger Setup"
{
    fields
    {
        field(50100; DefaultWorkDate; Date)
        {
            Caption = 'AALF-Default Work Date';
            DataClassification = CustomerContent;
        }
    }
}
pageextension 50117 GeneralLedgerSetupExt extends "General Ledger Setup"
{
    layout
    {
        addafter("Allow Posting To")
        {
            field(DefaultWorkDate; Rec.DefaultWorkDate)
            {
                ApplicationArea = All;
                Caption = 'AALF-Default Arbeitsdatum';
            }
        }
    }
}

Profile AALFProfile
{
    ProfileDescription = 'AALF-Profile';
    RoleCenter = AALFRoleCenter;
    Caption = 'AALF-Profile (Admin)';
    Promoted = true;
    Enabled = true;
    Customizations = AALFCustSalesQuoteSubForm, AALFCustSalesQuote, AALFCustSalesOrderSubForm, AALFCustSalesOrder, AALFCustSalesInvoice, AALFCustSalesInvoiceSub, AALFCustSalesLFLeistungSub, AALFCustServiceOrders;
}

Profile AALFProfileOffice
{
    ProfileDescription = 'AALF-Profile Office';
    RoleCenter = AALFRoleCenter;
    Caption = 'AALF-Profile (Office)';
    Promoted = true;
    Enabled = true;
    Customizations = AALFCustSalesQuoteSubForm, AALFCustSalesQuote, AALFCustSalesOrderSubForm, AALFCustSalesOrder, AALFCustSalesInvoice, AALFCustSalesInvoiceSub, AALFCustSalesLFLeistungSub, AALFCustServiceOrders;
}
Profile AALFProfileCustomize
{
    ProfileDescription = 'AALF-Profile Customize';
    RoleCenter = AALFRoleCenter;
    Caption = 'AALF-Profile (Customize)';
    Promoted = true;
    Enabled = true;
    Customizations = AALFCustSalesQuoteSubForm, AALFCustSalesQuote, AALFCustSalesOrderSubForm, AALFCustSalesOrder, AALFCustSalesInvoice, AALFCustSalesInvoiceSub, AALFCustSalesLFLeistungSub, AALFCustServiceOrders;
}

Profile AALFProfileMobile
{
    ProfileDescription = 'AALF-Profile Mobile';
    RoleCenter = AALFRoleCenterMobile;
    Caption = 'AALF-Profile (Mobile)';
    Promoted = true;
    Enabled = true;
    Customizations = AALFCustSalesQuoteSubForm, AALFCustSalesQuote, AALFCustSalesOrderSubForm, AALFCustSalesOrder, AALFCustSalesInvoice, AALFCustSalesInvoiceSub, AALFCustSalesLFLeistungSub, AALFCustServiceOrders;
}
