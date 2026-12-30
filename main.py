"""Trama Bíblica: padrões e matemática da Bíblia.  Execute:  python main.py"""
import sys
from pathlib import Path

if sys.stderr is None:                      # aberto pelo iniciar.bat, sem terminal: avisos e erros vão para um arquivo
    try:
        sys.stdout = sys.stderr = open(Path(__file__).with_name("trama.log"), "w", encoding="utf-8", buffering=1)
    except OSError:
        pass
if sys.version_info < (3, 10):
    sys.exit("É preciso Python 3.10 ou mais novo. / Python 3.10 or newer is required.")
try:
    import matplotlib, networkx, numpy, scipy, PySide6  # noqa: F401,E401
except ImportError as e:
    sys.exit(f"Falta a biblioteca '{e.name}'. / Missing library.\n\n    python -m pip install -r requirements.txt\n")

from PySide6.QtWidgets import QApplication

from trama.ui.window import Window


def main():
    qt = QApplication(sys.argv)
    qt.setStyle("Fusion")
    window = Window()
    window.show()
    sys.exit(qt.exec())


if __name__ == "__main__":
    main()
