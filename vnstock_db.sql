-- Mockup Database for Vietnamese Stock Market Financial Bot
-- This file contains sample data for testing AI query functionality

-- Create database (uncomment if needed)
-- CREATE DATABASE IF NOT EXISTS vnstock_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
-- USE vnstock_db;

-- Drop tables if they exist (for clean setup)
DROP TABLE IF EXISTS financial_data;
DROP TABLE IF EXISTS vn100_listing_by_industry;
DROP TABLE IF EXISTS vn100_listing;

-- Create vn100_listing table (base table for stock symbols)
CREATE TABLE vn100_listing (
    id INT AUTO_INCREMENT PRIMARY KEY,
    symbol VARCHAR(10) NOT NULL,
    UNIQUE KEY unique_symbol (symbol)
);

-- Create vn100_listing_by_industry table
CREATE TABLE vn100_listing_by_industry (
    id INT AUTO_INCREMENT PRIMARY KEY,
    symbol VARCHAR(10) NOT NULL,
    organ_name VARCHAR(255),
    industry_name_lv2 VARCHAR(100),
    industry_code_lv2 VARCHAR(20),
    UNIQUE KEY unique_symbol (symbol),
    FOREIGN KEY (symbol) REFERENCES vn100_listing(symbol)
);

-- Create financial_data table
CREATE TABLE financial_data (
    id INT AUTO_INCREMENT PRIMARY KEY,
    symbol VARCHAR(10) NOT NULL,
    year_report INT NOT NULL,
    
    -- Balance Sheet
    cash_and_equivalents_billion_vnd DECIMAL(25,2),
    fixed_assets_billion_vnd DECIMAL(25,2),
    total_assets_billion_vnd DECIMAL(25,2),
    total_liabilities_billion_vnd DECIMAL(25,2),
    owner_equity_billion_vnd DECIMAL(25,2),
    undistributed_earnings_billion_vnd DECIMAL(25,2),
    
    -- Income Statement
    revenue_billion_vnd DECIMAL(25,2),
    revenue_growth_percent DECIMAL(10,2),
    profit_before_tax_billion_vnd DECIMAL(25,2),
    net_profit_billion_vnd DECIMAL(25,2),
    parent_company_growth_percent DECIMAL(10,2),
    
    -- Cash Flow
    cash_end_period_billion_vnd DECIMAL(25,2),
    cash_from_operations_billion_vnd DECIMAL(25,2),
    cash_from_investments_billion_vnd DECIMAL(25,2),
    
    -- Financial Ratios
    earnings_per_share_vnd DECIMAL(10,2),
    price_to_earnings DECIMAL(10,2),
    price_to_book DECIMAL(10,2),
    return_on_equity_percent DECIMAL(10,2),
    return_on_assets_percent DECIMAL(10,2),
    net_profit_margin_percent DECIMAL(10,2),
    dividend_yield_percent DECIMAL(10,2),
    
    -- Stock Price
    yearly_close_price_vnd DECIMAL(12,2),
    yearly_volume BIGINT,
    
    UNIQUE KEY unique_record (symbol, year_report),
    FOREIGN KEY (symbol) REFERENCES vn100_listing(symbol)
);

-- Insert sample stock symbols
INSERT INTO vn100_listing (symbol) VALUES
('VCB'), ('VIC'), ('VHM'), ('GAS'), ('MSN'),
('FPT'), ('VNM'), ('CTG'), ('BID'), ('TCB'),
('HPG'), ('SAB'), ('MWG'), ('PLX'), ('VRE'),
('SSI'), ('HDB'), ('POW'), ('DGC'), ('PNJ');

-- Insert industry classification data
INSERT INTO vn100_listing_by_industry (symbol, organ_name, industry_name_lv2, industry_code_lv2) VALUES
-- Banking
('VCB', 'Ngân hàng TMCP Ngoại Thương Việt Nam', 'Ngân hàng', '8300'),
('CTG', 'Ngân hàng TMCP Công Thương Việt Nam', 'Ngân hàng', '8300'),
('BID', 'Ngân hàng TMCP Đầu tư và Phát triển Việt Nam', 'Ngân hàng', '8300'),
('TCB', 'Ngân hàng TMCP Kỹ Thương Việt Nam', 'Ngân hàng', '8300'),
('HDB', 'Ngân hàng TMCP Phát triển TP.HCM', 'Ngân hàng', '8300'),

-- Technology
('FPT', 'Tập đoàn FPT', 'Công nghệ thông tin', '6200'),
('SSI', 'Công ty Cổ phần Chứng khoán SSI', 'Công nghệ thông tin', '6200'),

-- Real Estate
('VIC', 'Tập đoàn Vingroup', 'Bất động sản', '6800'),
('VHM', 'Công ty Cổ phần Vinhomes', 'Bất động sản', '6800'),
('VRE', 'Công ty Cổ phần Vincom Retail', 'Bất động sản', '6800'),
('DGC', 'Tập đoàn Đức Giang', 'Bất động sản', '6800'),

-- Oil & Gas
('GAS', 'Tổng công ty Khí Việt Nam', 'Dầu khí', '1900'),
('PLX', 'Tập đoàn Xăng dầu Việt Nam', 'Dầu khí', '1900'),
('POW', 'Tổng Công ty Điện lực miền Nam', 'Điện', '3500'),

-- Consumer Goods
('MSN', 'Tập đoàn Masan', 'Hàng tiêu dùng', '1000'),
('VNM', 'Công ty Cổ phần Sữa Việt Nam', 'Hàng tiêu dùng', '1000'),
('SAB', 'Tổng công ty Sabeco', 'Đồ uống', '1100'),
('MWG', 'Công ty Cổ phần Đầu tư Thế Giới Di Động', 'Bán lẻ', '4700'),
('PNJ', 'Công ty Cổ phần Vàng bạc Đá quý Phú Nhuận', 'Bán lẻ', '4700'),

-- Manufacturing
('HPG', 'Công ty Cổ phần Tập đoàn Hòa Phát', 'Sản xuất', '2400');

-- Insert financial data for 2023-2024
-- Banking sector data
INSERT INTO financial_data (
    symbol, year_report, cash_and_equivalents_billion_vnd, fixed_assets_billion_vnd, 
    total_assets_billion_vnd, total_liabilities_billion_vnd, owner_equity_billion_vnd,
    revenue_billion_vnd, revenue_growth_percent, profit_before_tax_billion_vnd, 
    net_profit_billion_vnd, return_on_equity_percent, return_on_assets_percent,
    net_profit_margin_percent, yearly_close_price_vnd, yearly_volume
) VALUES
-- VCB (Vietcombank) - Strong performance
('VCB', 2024, 125000.00, 8500.00, 1450000.00, 1280000.00, 170000.00, 
 65000.00, 12.50, 28000.00, 25000.00, 0.1471, 0.0172, 0.3846, 85000.00, 125000000),
('VCB', 2023, 110000.00, 8200.00, 1350000.00, 1200000.00, 150000.00,
 58000.00, 15.20, 25000.00, 22000.00, 0.1467, 0.0163, 0.3793, 78000.00, 140000000),

-- CTG (VietinBank)
('CTG', 2024, 95000.00, 7200.00, 1250000.00, 1120000.00, 130000.00,
 48000.00, 8.30, 20000.00, 18000.00, 0.1385, 0.0144, 0.3750, 45000.00, 89000000),
('CTG', 2023, 88000.00, 7000.00, 1180000.00, 1060000.00, 120000.00,
 44000.00, 10.50, 18500.00, 16500.00, 0.1375, 0.0140, 0.3750, 42000.00, 95000000),

-- BID (BIDV)
('BID', 2024, 85000.00, 6800.00, 1180000.00, 1060000.00, 120000.00,
 42000.00, 7.80, 18000.00, 16200.00, 0.1350, 0.0137, 0.3857, 52000.00, 78000000),
('BID', 2023, 80000.00, 6500.00, 1120000.00, 1010000.00, 110000.00,
 39000.00, 9.20, 16800.00, 15000.00, 0.1364, 0.0134, 0.3846, 48000.00, 85000000),

-- Technology sector
-- FPT - High growth tech company
('FPT', 2024, 8500.00, 15000.00, 85000.00, 45000.00, 40000.00,
 68000.00, 18.50, 12500.00, 11200.00, 0.2800, 0.1318, 0.1647, 125000.00, 45000000),
('FPT', 2023, 7200.00, 14000.00, 78000.00, 42000.00, 36000.00,
 57000.00, 22.30, 10800.00, 9600.00, 0.2667, 0.1231, 0.1684, 110000.00, 52000000),

-- SSI (Securities)
('SSI', 2024, 3200.00, 2800.00, 28000.00, 18000.00, 10000.00,
 8500.00, 15.60, 3200.00, 2850.00, 0.2850, 0.1018, 0.3353, 42000.00, 35000000),
('SSI', 2023, 2800.00, 2600.00, 25000.00, 16500.00, 8500.00,
 7350.00, 20.80, 2800.00, 2500.00, 0.2941, 0.1000, 0.3401, 38000.00, 42000000),

-- Real Estate
-- VIC (Vingroup) - Large conglomerate
('VIC', 2024, 12000.00, 180000.00, 420000.00, 280000.00, 140000.00,
 185000.00, 5.20, 8500.00, 7200.00, 0.0514, 0.0171, 0.0389, 45000.00, 68000000),
('VIC', 2023, 11500.00, 175000.00, 400000.00, 265000.00, 135000.00,
 175000.00, 8.90, 9200.00, 8100.00, 0.0600, 0.0203, 0.0463, 48000.00, 75000000),

-- VHM (Vinhomes)
('VHM', 2024, 18000.00, 25000.00, 285000.00, 165000.00, 120000.00,
 95000.00, -8.50, 28000.00, 25000.00, 0.2083, 0.0877, 0.2632, 52000.00, 85000000),
('VHM', 2023, 20000.00, 24000.00, 295000.00, 175000.00, 120000.00,
 104000.00, 12.80, 32000.00, 28500.00, 0.2375, 0.0966, 0.2740, 58000.00, 95000000),

-- Oil & Gas
-- GAS (PetroVietnam Gas)
('GAS', 2024, 8500.00, 85000.00, 125000.00, 45000.00, 80000.00,
 125000.00, 8.70, 28000.00, 25000.00, 0.3125, 0.2000, 0.2000, 85000.00, 25000000),
('GAS', 2023, 8000.00, 82000.00, 118000.00, 42000.00, 76000.00,
 115000.00, 15.20, 26500.00, 23500.00, 0.3092, 0.1992, 0.2043, 78000.00, 28000000),

-- PLX (Petrolimex)
('PLX', 2024, 5500.00, 28000.00, 68000.00, 42000.00, 26000.00,
 185000.00, 12.80, 8500.00, 7500.00, 0.2885, 0.1103, 0.0405, 38000.00, 45000000),
('PLX', 2023, 5200.00, 27000.00, 64000.00, 40000.00, 24000.00,
 164000.00, 18.50, 7800.00, 6800.00, 0.2833, 0.1063, 0.0415, 35000.00, 52000000),

-- Consumer Goods
-- VNM (Vinamilk)
('VNM', 2024, 12000.00, 48000.00, 78000.00, 28000.00, 50000.00,
 68000.00, 3.80, 18500.00, 16800.00, 0.3360, 0.2154, 0.2471, 62000.00, 38000000),
('VNM', 2023, 11500.00, 46000.00, 75000.00, 26000.00, 49000.00,
 65500.00, 5.20, 17800.00, 16200.00, 0.3306, 0.2160, 0.2473, 58000.00, 42000000),

-- MSN (Masan)
('MSN', 2024, 8500.00, 35000.00, 95000.00, 52000.00, 43000.00,
 125000.00, 15.80, 8500.00, 7200.00, 0.1674, 0.0758, 0.0576, 85000.00, 55000000),
('MSN', 2023, 7800.00, 33000.00, 88000.00, 48000.00, 40000.00,
 108000.00, 12.50, 7500.00, 6500.00, 0.1625, 0.0739, 0.0602, 78000.00, 62000000),

-- Manufacturing
-- HPG (Hoa Phat)
('HPG', 2024, 15000.00, 125000.00, 185000.00, 85000.00, 100000.00,
 185000.00, 8.20, 28000.00, 25000.00, 0.2500, 0.1351, 0.1351, 28000.00, 125000000),
('HPG', 2023, 14000.00, 118000.00, 175000.00, 80000.00, 95000.00,
 171000.00, 12.80, 26500.00, 23500.00, 0.2474, 0.1343, 0.1374, 25000.00, 140000000);

-- Add more years of historical data for trend analysis
-- Add 2022 data for key companies
INSERT INTO financial_data (
    symbol, year_report, cash_and_equivalents_billion_vnd, fixed_assets_billion_vnd, 
    total_assets_billion_vnd, total_liabilities_billion_vnd, owner_equity_billion_vnd,
    revenue_billion_vnd, revenue_growth_percent, profit_before_tax_billion_vnd, 
    net_profit_billion_vnd, return_on_equity_percent, return_on_assets_percent,
    net_profit_margin_percent, yearly_close_price_vnd, yearly_volume
) VALUES
-- VCB 2022
('VCB', 2022, 98000.00, 7800.00, 1250000.00, 1110000.00, 140000.00,
 51000.00, 18.20, 22000.00, 19500.00, 0.1393, 0.0156, 0.3824, 72000.00, 158000000),

-- FPT 2022
('FPT', 2022, 6500.00, 12500.00, 68000.00, 38000.00, 30000.00,
 47000.00, 25.80, 8500.00, 7500.00, 0.2500, 0.1103, 0.1596, 95000.00, 68000000),

-- VNM 2022
('VNM', 2022, 10800.00, 44000.00, 72000.00, 25000.00, 47000.00,
 62000.00, 8.50, 16500.00, 15000.00, 0.3191, 0.2083, 0.2419, 55000.00, 48000000);

-- Create some additional sample data for better testing

-- Add 2021 data for trend analysis
INSERT INTO financial_data (
    symbol, year_report, revenue_billion_vnd, net_profit_billion_vnd, 
    return_on_equity_percent, net_profit_margin_percent, revenue_growth_percent
) VALUES
('FPT', 2021, 37500.00, 6200.00, 0.2380, 0.1653, 28.50),
('VCB', 2021, 43000.00, 16500.00, 0.1325, 0.3837, 16.80),
('VNM', 2021, 57000.00, 13800.00, 0.3043, 0.2421, 6.20);

-- Add some companies with poor performance for comparison
INSERT INTO vn100_listing (symbol) VALUES ('ABC'), ('DEF');

INSERT INTO vn100_listing_by_industry (symbol, organ_name, industry_name_lv2, industry_code_lv2) VALUES
('ABC', 'Công ty ABC', 'Công nghệ thông tin', '6200'),
('DEF', 'Công ty DEF', 'Bất động sản', '6800');

INSERT INTO financial_data (
    symbol, year_report, total_assets_billion_vnd, owner_equity_billion_vnd,
    revenue_billion_vnd, net_profit_billion_vnd, return_on_equity_percent, 
    net_profit_margin_percent, revenue_growth_percent
) VALUES
-- Poor performing tech company
('ABC', 2024, 15000.00, 8000.00, 12000.00, 500.00, 0.0625, 0.0417, -5.20),
('ABC', 2023, 16000.00, 8500.00, 12800.00, 650.00, 0.0765, 0.0508, -8.50),

-- Poor performing real estate company  
('DEF', 2024, 85000.00, 35000.00, 25000.00, 1200.00, 0.0343, 0.0480, -15.80),
('DEF', 2023, 95000.00, 38000.00, 29500.00, 1800.00, 0.0474, 0.0610, -12.30);
