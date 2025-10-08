#!/usr/bin/env python3
"""
Main entry point for the Pseudocode Interpreter IDE.
"""

import sys
import os
from PyQt6.QtWidgets import QApplication
from PyQt6.QtGui import QIcon
from pseudocode_interpreter.gui import PseudocodeIDE

def main():
    """Main function to start the application."""
    app = QApplication(sys.argv)

    # Set application icon
    icon_path = os.path.join(os.path.dirname(__file__), "Pside.png")
    if os.path.exists(icon_path):
        app.setWindowIcon(QIcon(icon_path))

    window = PseudocodeIDE()
    window.show()
    sys.exit(app.exec())

if __name__ == "__main__":
    main()