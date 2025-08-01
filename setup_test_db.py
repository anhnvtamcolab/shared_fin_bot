"""
Script to setup test database with mockup data
Run this before testing ai_query_exp.py
"""

import os
import mysql.connector
from mysql.connector import Error
from dotenv import load_dotenv

load_dotenv(override=True)

def setup_test_database():
    """Setup test database with mockup data"""
    try:
        # Connect to MySQL
        connection = mysql.connector.connect(
            host=os.getenv('MYSQL_HOST'),
            port=os.getenv('MYSQL_PORT'),
            user=os.getenv('MYSQL_USER'),
            password=os.getenv('MYSQL_PASSWORD'),
            database=os.getenv('MYSQL_DB')
        )
        
        if connection.is_connected():
            cursor = connection.cursor()
            
            # Read and execute SQL file
            with open('vnstock_db.sql', 'r', encoding='utf-8') as file:
                sql_content = file.read()
                
            # Split SQL statements and execute
            statements = sql_content.split(';')
            
            for statement in statements:
                statement = statement.strip()
                if statement and not statement.startswith('--'):
                    try:
                        cursor.execute(statement)
                        print(f"✅ Executed: {statement[:50]}...")
                    except Error as e:
                        if "already exists" not in str(e).lower():
                            print(f"❌ Error executing statement: {e}")
            
            connection.commit()
            print("\n✅ Database setup completed successfully!")
            
            # Verify data
            cursor.execute("SELECT COUNT(*) FROM vn100_listing")
            stock_count = cursor.fetchone()[0]
            
            cursor.execute("SELECT COUNT(*) FROM vn100_listing_by_industry")
            industry_count = cursor.fetchone()[0]
            
            cursor.execute("SELECT COUNT(*) FROM financial_data")
            financial_count = cursor.fetchone()[0]
            
            print(f"📊 Data verification:")
            print(f"   - Stocks: {stock_count}")
            print(f"   - Industry mappings: {industry_count}")
            print(f"   - Financial records: {financial_count}")
            
    except Error as e:
        print(f"❌ Error connecting to MySQL: {e}")
    finally:
        if connection.is_connected():
            cursor.close()
            connection.close()
            print("🔌 MySQL connection closed")

if __name__ == "__main__":
    setup_test_database()
