alter table bmsql_district drop constraint d_warehouse_fkey;
alter table bmsql_customer drop constraint c_district_fkey;
alter table bmsql_history drop constraint h_customer_fkey;
alter table bmsql_history drop constraint h_district_fkey;
alter table bmsql_new_order drop constraint no_order_fkey;
alter table bmsql_oorder drop constraint o_customer_fkey;
alter table bmsql_order_line drop constraint ol_order_fkey;
alter table bmsql_order_line drop constraint ol_stock_fkey;
alter table bmsql_stock drop constraint s_warehouse_fkey;
alter table bmsql_stock drop constraint s_item_fkey;

drop index bmsql_customer_idx1;
drop index bmsql_oorder_idx1;

drop table bmsql_order_line;
drop table bmsql_new_order;
drop table bmsql_oorder;
drop table bmsql_history;
drop table bmsql_stock;
drop table bmsql_item;
drop table bmsql_customer;
drop table bmsql_district;
drop table bmsql_warehouse;
drop table bmsql_config;
