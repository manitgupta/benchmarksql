create table bmsql_config (
  cfg_name    string(30) not null,
  cfg_value   string(50)
) primary key (cfg_name);

create table bmsql_warehouse (
  w_id        int64   not null,
  w_ytd       numeric,
  w_tax       numeric,
  w_name      string(10),
  w_street_1  string(20),
  w_street_2  string(20),
  w_city      string(20),
  w_state     string(2),
  w_zip       string(9)
) primary key (w_id);

create table bmsql_district (
  d_w_id       int64       not null,
  d_id         int64       not null,
  d_ytd        numeric,
  d_tax        numeric,
  d_next_o_id  int64,
  d_name       string(10),
  d_street_1   string(20),
  d_street_2   string(20),
  d_city       string(20),
  d_state      string(2),
  d_zip        string(9)
) primary key (d_w_id, d_id);

create table bmsql_customer (
  c_w_id         int64        not null,
  c_d_id         int64        not null,
  c_id           int64        not null,
  c_discount     numeric,
  c_credit       string(2),
  c_last         string(16),
  c_first        string(16),
  c_credit_lim   numeric,
  c_balance      numeric,
  c_ytd_payment  numeric,
  c_payment_cnt  int64,
  c_delivery_cnt int64,
  c_street_1     string(20),
  c_street_2     string(20),
  c_city         string(20),
  c_state        string(2),
  c_zip          string(9),
  c_phone        string(16),
  c_since        timestamp,
  c_middle       string(2),
  c_data         string(500)
) primary key (c_w_id, c_d_id, c_id);

create table bmsql_history (
  h_c_id   int64,
  h_c_d_id int64,
  h_c_w_id int64,
  h_d_id   int64,
  h_w_id   int64,
  h_date   timestamp,
  h_amount numeric,
  h_data   string(24),
  h_id     string(36) DEFAULT (GENERATE_UUID())
) primary key (h_id);

create table bmsql_new_order (
  no_w_id  int64   not null,
  no_d_id  int64   not null,
  no_o_id  int64   not null
) primary key (no_w_id, no_d_id, no_o_id);

create table bmsql_oorder (
  o_w_id       int64      not null,
  o_d_id       int64      not null,
  o_id         int64      not null,
  o_c_id       int64,
  o_carrier_id int64,
  o_ol_cnt     int64,
  o_all_local  int64,
  o_entry_d    timestamp
) primary key (o_w_id, o_d_id, o_id);

create table bmsql_order_line (
  ol_w_id         int64   not null,
  ol_d_id         int64   not null,
  ol_o_id         int64   not null,
  ol_number       int64   not null,
  ol_i_id         int64   not null,
  ol_delivery_d   timestamp,
  ol_amount       numeric,
  ol_supply_w_id  int64,
  ol_quantity     int64,
  ol_dist_info    string(24)
) primary key (ol_w_id, ol_d_id, ol_o_id, ol_number);

create table bmsql_item (
  i_id     int64      not null,
  i_name   string(24),
  i_price  numeric,
  i_data   string(50),
  i_im_id  int64
) primary key (i_id);

create table bmsql_stock (
  s_w_id       int64       not null,
  s_i_id       int64       not null,
  s_quantity   int64,
  s_ytd        int64,
  s_order_cnt  int64,
  s_remote_cnt int64,
  s_data       string(50),
  s_dist_01    string(24),
  s_dist_02    string(24),
  s_dist_03    string(24),
  s_dist_04    string(24),
  s_dist_05    string(24),
  s_dist_06    string(24),
  s_dist_07    string(24),
  s_dist_08    string(24),
  s_dist_09    string(24),
  s_dist_10    string(24)
) primary key (s_w_id, s_i_id);
