
Create Table dim_customer ( 
    customerSK serial primary key,
    customer_id bpchar(5) not null,
    company_name character varying(40),
    contact_name character varying(30),
    contact_title character varying(30),
    address character varying(60),
    city character varying(15), 
    region character varying(15),
    country character varying(15), 
    effectivedate date default current_date, 
    enddate date, 
	isCurrent boolean default true ); 

Create Table dim_employee (
      employeeSK serial primary key,
	  employee_id smallint not null,
	  last_name character varying(20), 
	  first_name character varying(10),
	  title character varying(30), 
	  hireDate date, 
	  region character varying(15) 
	  ); 

Create Table Dim_Product (
    productSK serial primary key,
    product_id smallint not null,
    product_name character varying(40),
    company_name character varying(40), 
    category_name character varying(15),  
    unit_price numeric(10,2),
    unit_in_stock smallint,
    effectivedate date default current_date,
    enddate date,
    isCurrent boolean default true
);

	
Create Table Dim_Date ( 
    date_id serial primary key,
	fulldate date unique, 
	day smallint,
	month smallint,
	quarter smallint,
	year int
);


Create Table Dim_Shipper (
    shipperSK serial primary key,
    shipper_id smallint not null,          
    company_name varchar(40),
    phone varchar(24)

);

create schema if not exists dim;
create schema if not exists fact;

alter table dim_customer set schema dim;
alter table dim_product set schema dim;
alter table dim_employee set schema dim;
alter table dim_shipper set schema dim;
alter table dim_date set schema dim;

    Create Table fact_orders (
    order_id smallint,
    customerSK int,
    productSK int,
    employeeSK int,
    shipperSK int,	
    order_date_id int,
    required_date_id int,
    shipped_date_id int,
    unit_price numeric(10,2),
	quantity smallint,
    discount real,
    total_amount numeric(12,2),
	primary key (order_id, productsk),
    foreign key (productsk) references dim.dim_product(productsk),
    foreign key (customersk) references dim.dim_customer(customersk),
    foreign key (employeesk) references dim.dim_employee(employeesk),
    foreign key (shippersk) references dim.dim_shipper(shippersk),
    foreign key (order_date_id) references dim.dim_date(date_id),
    foreign key (required_date_id) references dim.dim_date(date_id),
    foreign key (shipped_date_id) references dim.dim_date(date_id)
);


alter table fact_orders set schema fact;



