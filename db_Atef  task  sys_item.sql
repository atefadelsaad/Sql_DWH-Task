/*
create database db_Atef
use db_atef
go
create schema bronze
go
create schema gold
go
create schema silver
*/

create or alter procedure bronze.load2_bronze as 
begin
truncate table bronze.get_sys_item
INSERT INTO [db_Atef].[bronze].[get_sys_item](
		itemean,
		itemclass,
		section,
		itemgroup,
		department,
		a_name,
		l_name,
		shortname,
		flavor,
		brand,                  
		producerno,
		category,
		referenceno,
		color,
		size,
		measure,
		hyper_market,
		class_a,
		home_delivery,
		storeinterval,
		shelfinterval,
		goodstype,
		itemtype,
		profit,
		loss_rate,
		expirycheck,
		class_c,
		range_cal,
		ordered_from,
		zone,
		bin_location,
		class_b,
		status,
		statusdate,
		userid,
		transid,
		pluupd,
		transdate, 
		purchase_date,
		whole_sale,
		nationalty,
		big_supermarket,
		module_group,
		module_no,
		basic_item,
		entry_date,
		active,
		price_class,
		transtype,
		item_image,
		sales_tax,
		add_tax,
		Tax_level,
		Season,
		Isdraft,
		IsConsumed,
		Modified_date,
		Isloaded,
		Loadedby,
		Loadeddate,
		IsSalesOnLine,
		AdditionalInfo,
		Notes,
		Isserialized,
		IsMaterial_Internal,
		IsMaterial_Outside,
		IsFinalProduct,
		IstemperatureNeed,
		Internal_manufacturing,
		Outside_manufacturing,
		Material,
		Warranty_Period,
		Warranty_Type,
		Warranty_percentage,
		Over_Rate,
		Item_Unit,
		Item_Piece,
		Item_Put_ReorderQty,
		ItemPartNo,
		ISBN,
		Author,
		Publisher,
		Createdby,
		Reserved1,
		Reserved2,
		Reserved3,
		Reserved4,
		Reserved5,
		Reserved6,
		Reserved7,
		Reserved8,
		Reserved9,
		Reserved10,
		Reserved11,
		Reserved12,
		Reserved13,
		Reserved14,
		Reserved15,
		SourceRowVersion,
		CreatedRowVersion,
		CreatedAt,
		ModifiedAt,
		DateCreated,
		DateModified,
		Data
) 

SELECT
    itemean,
    itemclass,
    section,
    itemgroup,
    department,
    a_name,
    l_name,
    shortname,
    flavor,
    brand,
    producerno,
    category,
    referenceno,
    color,
    size,
    measure,
    hyper_market,
    class_a,
    home_delivery,
    storeinterval,
    shelfinterval,
    goodstype,
    itemtype,
    profit,
    loss_rate,
    expirycheck,
    class_c,
    range_cal,
    ordered_from,
    zone,
    bin_location,
    class_b,
    status,
    statusdate,
    userid,
    transid,
    pluupd,
    transdate, 
    purchase_date,
    whole_sale,
    nationalty,
    big_supermarket,
    module_group,
    module_no,
    basic_item,
    entry_date,
    active,
    price_class,
    transtype,
    item_image,
    sales_tax,
    add_tax,
    Tax_level,
    Season,
    Isdraft,
    IsConsumed,
    Modified_date,
    Isloaded,
    Loadedby,
    Loadeddate,
    IsSalesOnLine,
    AdditionalInfo,
    Notes,
    Isserialized,
    IsMaterial_Internal,
    IsMaterial_Outside,
    IsFinalProduct,
    IstemperatureNeed,
    Internal_manufacturing,
    Outside_manufacturing,
    Material,
    Warranty_Period,
    Warranty_Type,
    Warranty_percentage,
    Over_Rate,
    Item_Unit,
    Item_Piece,
    Item_Put_ReorderQty,
    ItemPartNo,
    ISBN,
    Author,
    Publisher,
    Createdby,
    Reserved1,
    Reserved2,
    Reserved3,
    Reserved4,
    Reserved5,
    Reserved6,
    Reserved7,
    Reserved8,
    Reserved9,
    Reserved10,
    Reserved11,
    Reserved12,
    Reserved13,
    Reserved14,
    Reserved15,
    SourceRowVersion,
    CreatedRowVersion,
    CreatedAt,
    ModifiedAt,
    DateCreated,
    DateModified,
    Data
FROM [Retail].[dbo].[sys_item];
end


create or alter procedure silver.insert_date_silver as 
begin
truncate table silver.set_sys_item
insert into silver.set_sys_item(
	itemean,
	Arabic_Name,
	Latin_Name,
	Sup_Group,
	Suppler 
)
select 
	itemean,
	trim(a_name) as Arabic_Name,
	case when l_name is null or l_name = '' then 'N/A'
	else l_name
	end Latin_Name,
	department as Sup_Group,
	producerno as Suppler
	--cast(transdate as date) as Last_Update
from bronze.get_sys_item order by itemean asc
end

if OBJECT_ID('gold.dim_sys_item','U') is not null
drop table gold.dim_sys_item;
create table gold.dim_sys_item(
	itemean char(13) ,
	Arabic_Name nvarchar(50) ,
	Latin_Name nvarchar(50) ,
	Sup_Group int ,
	Suppler int ,
	Last_Update datetime 
)

create or Alter procedure gold.sys_item as
begin
truncate table gold.dim_sys_item
insert into gold.dim_sys_item(itemean,Arabic_Name,Latin_Name,Sup_Group,Suppler,Last_Update)
select 
itemean,
Arabic_Name,
Latin_Name,
Sup_Group,
Suppler,
Last_Update
from silver.set_sys_item order by itemean desc
end


exec bronze.load2_bronze;
exec silver.insert_date_silver;
exec gold.sys_item;

select * from gold.dim_sys_item



