from __future__ import annotations
import csv
from pathlib import Path
from typing import List, Dict

class CsvDataLibrary:
    def load_csv_data(self, path: str) -> List[Dict[str, str]]:
        csv_path = Path(path).expanduser().resolve()
        with csv_path.open('r', encoding='utf-8-sig', newline='') as handle:
            reader = csv.DictReader(handle)
            rows = []
            for row in reader:
                if row is None:
                    continue
                normalized = {str(k).strip(): (v if v is not None else '') for k, v in row.items()}
                if not any(str(value).strip() for value in normalized.values()):
                    continue
                rows.append(normalized)
        return rows

    def string_to_boolean(self, value) -> bool:
        if isinstance(value, bool):
            return value
        return str(value).strip().lower() in {'true', '1', 'yes', 'y'}
