
from tqdm import tqdm
import os
import subprocess
import time
import threading
import platform

class DatabaseGenerator:
    def __init__(self, SQLSrcPath):
        self.BASE_DIR = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
        if platform.system() == "Windows":
            self.SQLITE_EXE = os.path.join(self.BASE_DIR, "database", "bin", "sqlite", "sqlite3.exe")
        else:
            self.SQLITE_EXE = "sqlite3"
        self.SQLSrcPath = SQLSrcPath
        self.OutputDBPath = os.path.join(self.BASE_DIR, "database", "generated", "bus_details.db")

    def ProgressBar(self, StopEvent):
        with tqdm(total=100, desc="Generating DataBase", ncols=75, bar_format='{l_bar}{bar} | {elapsed}') as pbar:
            while not StopEvent.is_set() and pbar.n < 100:
                pbar.update(1)
                time.sleep(0.05)


    def GenerateDBfile(self):
        if os.path.exists(self.OutputDBPath):
            os.remove(self.OutputDBPath)

        command = [self.SQLITE_EXE, self.OutputDBPath]
        StopEvent = threading.Event()
        ProgressThread = threading.Thread(target=self.ProgressBar, args=(StopEvent,))
        ProgressThread.start()
        try:
            with open(self.SQLSrcPath, 'r') as sql_file:
                subprocess.run(command, stdin=sql_file, check=True)
            print(f"\nDatabase generated at: {self.OutputDBPath}")
        except subprocess.CalledProcessError as e:
            print("\nError generating database:", e)
        except FileNotFoundError as e:
            print(f"\nFile not found: {e.filename}")
        except Exception as e:
            print(f"\nUnexpected error: {e}")
        finally:
            StopEvent.set()
            ProgressThread.join()

if __name__ == "__main__":
    BASE_DIR = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
    SQL_FILE = os.path.join(BASE_DIR, "database", "src", "bus_details.sql")

    DataBaseGeneratorInst = DatabaseGenerator(SQL_FILE)
    DataBaseGeneratorInst.GenerateDBfile()
