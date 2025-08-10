"""
Filename      : GenerateDataBase.py
Author        : Ananthu Sunil
Created By    : 2025-07-27
Last Modified : 2025-08-02
Description   : Generates the SQLite bus_details.db from SQL schema and copies it to the Java resources directory.
"""

import os
import subprocess
import platform
import logging

logger = logging.getLogger(__name__)
logger.setLevel(logging.WARNING)
formatter = logging.Formatter('[%(name)s] %(levelname)s - %(message)s')
console_handler = logging.StreamHandler()
console_handler.setFormatter(formatter)
logger.addHandler(console_handler)

class DatabaseGenerator:
    def __init__(self, SQLSrcPath):
        self.BASE_DIR           = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
        self.SQLSrcPath         = SQLSrcPath
        self.OutputDBPath       = os.path.join(self.BASE_DIR, "database", "generated", "bus_details.db")
        self.PckgDBPath         = os.path.join(self.BASE_DIR, "app", "src", "main", "resources", "database", "bus_details.db")
        if platform.system() == "Windows":
            self.SQLITE_EXE = os.path.join(self.BASE_DIR, "database", "bin", "sqlite", "sqlite3.exe")
        else:
            self.SQLITE_EXE = "sqlite3"

    def GenerateDBfile(self):
        if os.path.exists(self.OutputDBPath):
            os.remove(self.OutputDBPath)

        command = [self.SQLITE_EXE, self.OutputDBPath]
        try:
            with open(self.SQLSrcPath, 'r') as sql_file:
                subprocess.run(command, stdin=sql_file, check=True)
            logger.info(f"Database generated at: {self.OutputDBPath}")
            self.CopyDbFile()
        except subprocess.CalledProcessError as e:
            logger.error(f"Error generating database: {e}")
        except FileNotFoundError as e:
            logger.error(f"\nFile not found: {e.filename}")
        except Exception as e:
            logger.error(f"\nUnexpected error: {e}")

    def CopyDbFile(self):
        if os.path.exists(self.OutputDBPath):
            try:
                with open(self.OutputDBPath, 'rb') as src_file:
                    with open(self.PckgDBPath, 'wb') as dest_file:
                        dest_file.write(src_file.read())
                logger.info(f"Copied to: {self.PckgDBPath}")
            except Exception as e:
                logger.error(f"Error copying database file: {e}")
        else:
            logger.warning("No database file to copy.")

if __name__ == "__main__":
    BASE_DIR = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
    SQL_FILE = os.path.join(BASE_DIR, "database", "src", "bus_details.sql")

    DataBaseGeneratorInst = DatabaseGenerator(SQL_FILE)
    DataBaseGeneratorInst.GenerateDBfile()
