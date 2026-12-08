# FROM 指定建置的起點。python 是官方 Python 映像檔，冒號後的 3.13-slim 是標籤。
# 3.13 指定 Python 版本系列，slim 表示使用精簡的系統環境，以縮小映像檔體積。
FROM python:3.13-slim

# WORKDIR 設定後續指令的工作目錄。Docker 會在映像檔內建立 /app（若尚未存在）。
# 後面的複製目的地 ./、安裝指令及啟動指令都會以 /app 為目前目錄。
WORKDIR /app

# COPY 的第一個參數是來源檔案，路徑相對於建置時提供的目錄（此處為專案資料夾）。
# 第二個參數 ./ 代表容器內目前的工作目錄，因此檔案會放在 /app/requirements.txt。
COPY requirements.txt ./

# RUN 在建置映像檔時執行指令。python -m pip 表示用目前的 Python 執行 pip 套件管理工具。
# install 表示安裝套件，--no-cache-dir 讓 pip 略過下載快取，以減少映像檔占用的空間。
# -r requirements.txt 表示從該檔讀取套件清單，安裝 fastapi、uvicorn 及它們所需的相依套件。
RUN python -m pip install --no-cache-dir -r requirements.txt

# 將專案的 main.py 複製到 /app/main.py。將這一步放在安裝之後，
# 可讓 Docker 在只有程式碼變更時重用先前的套件安裝層，加快重新建置的速度。
COPY main.py ./

# EXPOSE 在映像檔中宣告服務預計使用容器內的 8000 連接埠，預設通訊協定是 TCP。
# 這項宣告供工具及使用者參考。實際監聽由 Uvicorn 負責，主機連接埠的發布則在啟動容器時設定。
# 例如 docker run 的 -p 8080:8000 會把送到主機 8080 埠的流量轉送到容器的 8000 埠。
EXPOSE 8000

# CMD 設定容器啟動時的預設命令。JSON 陣列的第一個字串是執行檔，其餘字串各是一個參數。
# Docker 會直接啟動 uvicorn，由這個網頁伺服器接收 HTTP 請求並交給 FastAPI 處理。
# main:app 採用「模組名稱:物件名稱」格式。main 對應工作目錄下的 main.py，模組名稱省略 .py。
# app 對應該檔案中由 app = FastAPI() 建立的物件。Uvicorn 會匯入 main 並載入其中的 app。
# --host 指定監聽位址。0.0.0.0 表示監聽容器內所有 IPv4 網路介面，以便接收轉送到容器的連線。
# --port 指定 Uvicorn 實際監聽的連接埠。8000 與上方 EXPOSE 宣告及轉送範例的容器端埠號一致。
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
