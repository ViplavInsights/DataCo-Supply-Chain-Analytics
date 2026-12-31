// DataCo | Reconstructed from the raw CSV and checked against the cleaned export.
// Change RawFile in your local Excel query to point to the raw CSV.
let
    RawFile = "C:\Data\DataCoSupplyChainDataset.csv",
    Source = Csv.Document(File.Contents(RawFile),
        [Delimiter=",", Encoding=28591, QuoteStyle=QuoteStyle.Csv]),
    Headers = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    Mapping = {
        {"Order Item Id", "order_item_id"},
        {"Order Id", "order_id"},
        {"shipping date (DateOrders)", "shipping_date"},
        {"Order Status", "order_status"},
        {"Customer Id", "customer_id"},
        {"Customer Segment", "customer_segment"},
        {"Market", "market"},
        {"order date (DateOrders)", "order_date"},
        {"Order Region", "order_region"},
        {"Order Country", "order_country"},
        {"Department Name", "department_name"},
        {"Category Id", "category_id"},
        {"Category Name", "category_name"},
        {"Product Card Id", "product_id"},
        {"Product Name", "product_name"},
        {"Shipping Mode", "shipping_mode"},
        {"Delivery Status", "delivery_status"},
        {"Late_delivery_risk", "late_delivery_risk"},
        {"Days for shipping (real)", "days_shipping_real"},
        {"Days for shipment (scheduled)", "days_shipping_scheduled"},
        {"Order Item Quantity", "quantity"},
        {"Order Item Product Price", "unit_price"},
        {"Sales", "gross_sales"},
        {"Order Item Discount", "discount_amount"},
        {"Order Item Discount Rate", "discount_rate"},
        {"Order Item Total", "net_sales"},
        {"Order Profit Per Order", "order_item_profit"}
    },
    Selected = Table.SelectColumns(Headers, List.Transform(Mapping, each _{0})),
    Renamed = Table.RenameColumns(Selected, Mapping),
    TextFields = {"order_status", "customer_segment", "market", "order_region", "order_country", "department_name", "category_name", "product_name", "shipping_mode", "delivery_status"},
    WholeFields = {"order_item_id", "order_id", "customer_id", "category_id", "product_id", "late_delivery_risk", "days_shipping_real", "days_shipping_scheduled", "quantity"},
    AmountFields = {"unit_price", "gross_sales", "discount_amount", "discount_rate", "net_sales", "order_item_profit"},
    Trimmed = Table.TransformColumns(Renamed,
        List.Transform(TextFields, each {_, Text.Trim, type text})),
    Typed = Table.TransformColumnTypes(Trimmed,
        List.Transform(WholeFields, each {_, Int64.Type}) &
        List.Transform(AmountFields, each {_, type number}) &
        {{"shipping_date", type datetime}, {"order_date", type datetime}}, "en-US"),
    Result = Table.AddColumn(Typed, "shipping_variance_days",
        each if [delivery_status] = "Shipping canceled" then null
             else [days_shipping_real] - [days_shipping_scheduled], Int64.Type)
in
    Result
