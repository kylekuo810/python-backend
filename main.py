# 以 # 開頭的文字是註解，Python 執行程式時會略過它。
# from ... import ... 會從 fastapi 套件匯入 FastAPI 類別，供下一行建立應用程式。
from fastapi import FastAPI

# FastAPI() 會建立一個應用程式物件；等號將這個物件指派給名稱 app。
app = FastAPI()

# @ 是裝飾器語法。Python 載入這個檔案時，app.get("/hello") 會將下方函式登記為路由處理函式。
# 當用戶端以 HTTP GET 方法請求 /hello 路徑時，FastAPI 就會呼叫這個函式。
@app.get("/hello")
# def 用來定義函式，hello 是函式名稱，空括號表示不需要傳入參數。
# 行末的冒號表示接下來是函式內容，屬於函式的程式碼要向右縮排。
def hello():
    # return 會結束函式並回傳結果。大括號建立字典，冒號左邊是鍵，右邊是對應的值。
    # 這裡的鍵和值都是字串。FastAPI 會把字典轉成 JSON，並以 HTTP 回應傳回用戶端。
    return {"message": "Hello, Kyle!"}
