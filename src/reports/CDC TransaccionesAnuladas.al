report 50606 "Transacciones Anuladas"
{
    ApplicationArea = All;
    Caption = 'CDC Transacciones Anuladas';
    UsageCategory = ReportsAndAnalysis;
    RDLCLayout = './src/layouts/CDCFacturasAnuladas.rdlc';
    AdditionalSearchTerms = 'anulaciones,factura,anulacion,CDC';
    dataset
    {
        dataitem("LSC Transaction Header"; "LSC Transaction Header")
        {
            DataItemTableView = where("Sale Is Return Sale" = const(true));
            dataitem(Factura; "LSC Transaction Header")
            {
                RequestFilterFields = "Store No.", Date;
                DataItemLink = "Receipt No." = field("Retrieved from Receipt No.");

                column(StoreNo; "Store No.") { }
                column(StoreName; store.Name) { }
                column(POSTerminalNo; "POS Terminal No.") { }
                column(ReceiptNo; "Receipt No.") { }
                column(Date; "Date") { }
                column(NetAmount; "Net Amount") { }
                column(GrossAmount; "Gross Amount") { }
                column(IncomeExpAmount; "Income/Exp. Amount") { }
                column(NCF_Nos__OPT; "NCF Nos. OPT") { }
                column(NCF_OPT; "NCF OPT") { }
            }

            //Funcion que ayuda a cargar solamente los NCF con nota de credito
            trigger OnPreDataItem()
            begin
                    SetRange("NCF Nos. OPT", 'POS-NOTACRE');
            end;

            //Extraccion de tablas temporales
            trigger OnAfterGetRecord()
            begin
                // Custom logic to execute after each record is retrieved
                Store.Get("Store No.");
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                }
            }
        }
        actions
        {
            area(Processing)
            {
            }
        }
    }

    var
        Store: Record "LSC Store";
}
