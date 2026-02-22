
page 50119 AALFKundenListe
{
    ApplicationArea = All;
    Caption = 'AALF-Kunden-Liste';
    PageType = List;

    QueryCategory = 'AALF Kunden List';
    RefreshOnActivate = true;
    SourceTable = Customer;
    UsageCategory = Lists;
    // CardPageId = "AALFKundenCard";
    InsertAllowed = false;
    Editable = false;
    DeleteAllowed = false;
    AnalysisModeEnabled = false;
    ModifyAllowed = false;



    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Search Name"; Rec."Search Name")
                {

                }
                field(Name; Rec.Name)
                {
                    Caption = 'Name';
                }
                field(Address; Rec.Address)
                {
                }
                field(PLZ; Rec.City)
                {
                }
                field("Phone No."; Rec."Phone No.")
                {
                }
            }

        }
    }

    actions
    {
        // area(Processing)
        // {
        //    action("OpenCard")
        //     {
        //         Caption = 'OpenCard';
        //         ApplicationArea = All;
        //         Image = NewCustomer;
        //         Promoted = true;
        //         PromotedOnly = true;
        //         PromotedCategory = Process;
        //         scope = Repeater;
        //         ShortcutKey = 'Return';
        //         RunObject = page "AALFKundenCard";
        //         RunPageLink = "No." = FIELD("No.");
        //         RunPageMode = View;
        //     }
        // }    

        // area(Processing)
        // {
        //  action("Kunde Hinzufügen")
        //     {
        //         Caption = 'Hinzufügen Kunde';
        //         ApplicationArea = All;
        //         Image = NewCustomer;
        //         Promoted = true;
        //         PromotedOnly = true;
        //         PromotedCategory = Process;
        //         scope = Repeater;
        //         RunObject = page "AALFKundenCard";
        //         RunPageMode = create;
        //     }

        //     action("Kunde ansehen")
        //     {
        //         Caption = 'Ansehen Kunde';
        //         ApplicationArea = All;
        //         Image = Customer;
        //         Promoted = true;
        //         PromotedOnly = true;
        //         PromotedCategory = Process;
        //         scope = Repeater;
        //         ShortcutKey = 'Return';
        //         RunObject = page "AALFKundenCard";
        //         RunPageLink = "No." = FIELD("No.");
        //         RunPageMode = View;
        //     }


        // } 
        area(Navigation)
        {
            action("Neuer Kunde")
            {
                Caption = 'Neuer Kunde';
                ApplicationArea = All;
                Image = NewCustomer;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                scope = Repeater;
                RunObject = page "AALFKundenCard";
                RunPageMode = create;
            }

            action("OpenCard")
            {
                Caption = 'Anzeigen Kunde';
                ApplicationArea = All;
                Image = Customer;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                scope = Repeater;
                ShortcutKey = 'Return';
                RunObject = page "AALFKundenCard";
                RunPageLink = "No." = FIELD("No.");
                RunPageMode = View;
            }

            // action("Suche Kunde")
            // {
            //     Caption = 'Suche Kunden';
            //     ApplicationArea = All;
            //     Promoted = true;
            //     PromotedCategory = Process;
            //     trigger OnAction()
            //     var
            //         varFilterPageBuilder: FilterPageBuilder;
            //         Customer: Record Customer;
            //         CustomerCard: Page "AALFKundenCard";
            //     begin
            //         varFilterPageBuilder.AddRecord('Kunden', Customer);
            //         varFilterPageBuilder.Addfield('Kunden', Customer."Search Name");
            //         // varFilterPageBuilder.Addfield('Kunden', Customer.Name);
            //         varFilterPageBuilder.PageCaption := 'Suche nach Kunden';
            //         if varFilterPageBuilder.RunModal() then begin
            //             Customer.SetView(varFilterPageBuilder.GetView('Kunden'));
            //             Page.Run(Page::"AALFKundenCard", Customer);
            //             //CustomerCard.SetRecord(Customer);
            //             //CustomerCard.Editable := false;
            //             //CustomerCard.Run();
            //         end else begin
            //             Message('Kunde nicht gefunden!!');
            //         end;
            //     end;
            // }

            // action("LOE Kunde")
            // {
            //     Caption = 'LOE Kunden';
            //     ApplicationArea = All;
            //     Promoted = true;
            //     PromotedCategory = Process;
            //     PromotedIsBig = true;
            //     trigger OnAction()
            //     var
            //         KSL: Record  "Customer";
            //         //varFilterPageBuilder: FilterPageBuilder;
            //         //Customer: Record Customer;

            //     begin
            //         //APES.APE(NC);
            //         //customer.insert();
            //         //Page.Run(Page::"AALFKundenCard", Customer);
            //         KSL.setrange("Search Name", 'TEST');

            //         if KSL.FindLast() then begin
            //             KSL.Delete();
            //         end;
            //     end;
            // }

        }

    }

    trigger OnOpenPage()
    begin
        // hier wir als Init für die Anzeige der KudenCard auf False gesetzt, damit die KundeCard in ViewMode angezeigt wird!!
        NC := 'KC';
        apes.APS(NC);
    end;

    var
        APES: Codeunit AALFPagesEditSave;

    var
        NC: text;

    var
        CP: page "AALFKundenCard";

}
