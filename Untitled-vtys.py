import pyodbc
from pymongo import MongoClient
import time

# --- AYARLAR ---
# Server kısmında sadece 'localhost' kullanıyoruz
conn_str = (
    "Driver={SQL Server};"
    "Server=localhost;"
    "Database=CDC_Odevi;"
    "Trusted_Connection=yes;"
)

# MongoDB bağlantısı [cite: 54, 55]
client = MongoClient("mongodb://localhost:27017/")
db_mongo = client["CDC_Odevi"]
collection = db_mongo["logs"]

def cdc_baslat():
    try:
        conn = pyodbc.connect(conn_str)
        cursor = conn.cursor()
        print("Bağlantı başarılı! Değişiklikler izleniyor...")

        while True:
            # İşlenmemiş logları SQL'den al [cite: 28-30]
            cursor.execute("SELECT * FROM dbo.Orders_log WHERE is_processed = 0")
            rows = cursor.fetchall()

            for row in rows:
                # MongoDB için döküman yapısı [cite: 15-25]
                doc = {
                    "operation": row.operation,
                    "table": "Orders",
                    "order_id": row.order_id,
                    "customer_id": row.customer_id,
                    "product": row.product,
                    "amount": float(row.amount),
                    "status": row.status,
                    "changed_at": row.changed_at.isoformat()
                }
                
                collection.insert_one(doc)
                
                # İşlendi olarak işaretle
                cursor.execute("UPDATE dbo.Orders_log SET is_processed = 1 WHERE log_id = ?", (row.log_id,))
                conn.commit()
                print(f"[{row.operation}] işlemi aktarıldı (Order ID: {row.order_id})")

            time.sleep(5) # Periyodik kontrol [cite: 30]
    except Exception as e:
        print(f"Hata: {e}")

if __name__ == "__main__":
    cdc_baslat()