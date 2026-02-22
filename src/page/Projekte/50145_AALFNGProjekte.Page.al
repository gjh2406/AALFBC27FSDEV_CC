/// <summary>
/// Page AALFNGProjekte (ID 50102).
/// </summary>
page 50145 AALFNGProjekte
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'AALF-Projekte';
    PageType = List;
    SourceTable = Job;
    CardPageId = AALFNGProjekteCard;
    Editable = false;
    RefreshOnActivate = true;
    //QueryCategory = 'Customer List';

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    Visible = false;
                }
                field(Description; Rec.Description)
                {
                    Caption = 'Projekt';
                }
                field("Sell-to Name"; Rec."Sell-to Customer Name")
                {
                    Caption = 'Kunde';
                }
                field("Sell-to Address"; Rec."Sell-to Address")
                {
                }
                field("Sell-to Post Code"; Rec."Sell-to Post Code")
                {
                }
                field("Sell-to City"; Rec."Sell-to City")
                {
                }
                field(Status; Rec.Status)
                {
                }
            }
        }

        area(factboxes)
        {
            // part(PowerBIEmbeddedReportPart; "Power BI Embedded Report Part")
            // {
            //     ApplicationArea = Basic, Suite;
            //     Visible = false;
            // }
            // part(Control1907234507; "Sales Hist. Bill-to FactBox")
            // {
            //     ApplicationArea = Jobs;
            //     SubPageLink = "No." = field("Bill-to Customer No.");
            //     Visible = false;
            // }
            // part(Control1902018507; "Customer Statistics FactBox")
            // {
            //     ApplicationArea = Jobs;
            //     SubPageLink = "No." = field("Bill-to Customer No.");
            //     Visible = false;
            // }
            // part(Control1905650007; "Job WIP/Recognition FactBox")
            // {
            //     ApplicationArea = Jobs;
            //     SubPageLink = "No." = field("No.");
            // }

            // part("Job Details"; "Job Cost Factbox")
            // {
            //     ApplicationArea = Jobs;
            //     Caption = 'Project Details';
            //     SubPageLink = "No." = field("No.");
            // }

            part("Attached Documents List"; "Doc. Attachment List Factbox")
            {
                ApplicationArea = All;
                Caption = 'Documents';
                UpdatePropagation = Both;
                SubPageLink = "Table ID" = const(Database::Job),
                              "No." = field("No.");
            }

            // systempart(Control1900383207; Links)
            // {
            //     ApplicationArea = RecordLinks;
            //     Visible = false;
            // }
            // systempart(Control1905767507; Notes)
            // {
            //     ApplicationArea = Notes;
            // }
        }

    }
    actions
    {
        area(Processing)
        {
           action("OpenCard")
            {
                Caption = 'OpenCard';
                ApplicationArea = All;
                Image = NewToDo;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                scope = Repeater;
                ShortcutKey = 'Return';
                RunObject = page "AALFNGProjekteCard";
                RunPageLink = "No." = FIELD("No.");
                RunPageMode = View;
            }

            action("AALFShowFilter")
            {
                Caption = 'AALF: Filter Kunde Projekte ...';
                ApplicationArea = All;
                Image = Filter;
                //ShowFilter = false;
            }
        }
    }    

    views
    {
        view(KundeProjekte)
            {
                Caption = 'AALF: Suche Kunde Projekte ...';
                Filters = where("Sell-to Customer Name" = filter ('*'), "Description" = filter('*'));
            }
    }

}
