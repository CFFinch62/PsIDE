"""
SCAT (Source Code Analysis Tool) Integration for PsIDE

This module provides integration between PsIDE and SCAT for code complexity analysis.
Since PsIDE doesn't use tabs, this provides a dialog-based interface optimized for Pseudocode.
"""

import sys
from pathlib import Path
from typing import Dict, Any

from PyQt6.QtWidgets import (QDialog, QVBoxLayout, QHBoxLayout, QTextEdit,
                            QLabel, QSplitter, QTableWidget,
                            QTableWidgetItem, QHeaderView, QGroupBox,
                            QProgressBar, QMessageBox, QDialogButtonBox)
from PyQt6.QtCore import Qt, QThread, pyqtSignal
from PyQt6.QtGui import QFont, QColor


class SCATAnalysisThread(QThread):
    """Thread for running SCAT analysis without blocking the UI."""

    analysis_complete = pyqtSignal(dict)
    analysis_error = pyqtSignal(str)

    def __init__(self, code: str, language: str = "pseudocode"):
        super().__init__()
        self.code = code
        self.language = language

    def run(self):
        """Run the SCAT analysis in a separate thread."""
        try:
            # Add SCAT directory to path
            scat_path = Path(__file__).parent.parent / "SCAT"
            if scat_path.exists():
                sys.path.insert(0, str(scat_path))

            # Import SCAT analyzer
            from launcher import analyze_code_direct

            # Perform analysis
            result = analyze_code_direct(self.code, self.language)

            if result:
                self.analysis_complete.emit(result)
            else:
                self.analysis_error.emit("Analysis failed - no result returned")

        except ImportError as e:
            self.analysis_error.emit(f"SCAT not found: {str(e)}")
        except Exception as e:
            self.analysis_error.emit(f"Analysis error: {str(e)}")


class SCATResultsTable(QTableWidget):
    """Table widget for displaying SCAT analysis results."""

    def __init__(self):
        super().__init__()
        self.setup_table()

    def setup_table(self):
        """Set up the results table."""
        self.setColumnCount(4)
        self.setHorizontalHeaderLabels([
            "Line", "Function/Loop", "Time Complexity", "Space Complexity"
        ])

        # Configure table appearance
        header = self.horizontalHeader()
        header.setSectionResizeMode(QHeaderView.ResizeMode.Stretch)

        self.setAlternatingRowColors(True)
        self.setSelectionBehavior(QTableWidget.SelectionBehavior.SelectRows)
        self.setEditTriggers(QTableWidget.EditTrigger.NoEditTriggers)

        # Apply dark theme styling
        self.setStyleSheet("""
            QTableWidget {
                background-color: #2A2A2A;
                color: #FFFFFF;
                gridline-color: #555555;
                border: 1px solid #555555;
            }
            QTableWidget::item {
                padding: 5px;
                border-bottom: 1px solid #555555;
            }
            QTableWidget::item:selected {
                background-color: #0078D7;
            }
            QHeaderView::section {
                background-color: #333333;
                color: #FFFFFF;
                padding: 5px;
                border: 1px solid #555555;
                font-weight: bold;
            }
        """)

    def populate_results(self, results: Dict[str, Any]):
        """Populate the table with analysis results."""
        detailed_results = results.get('detailed_results', [])

        self.setRowCount(len(detailed_results))

        for row, result in enumerate(detailed_results):
            # Line number
            line_item = QTableWidgetItem(str(result.get('line_number', 'N/A')))
            self.setItem(row, 0, line_item)

            # Function/Loop name
            name_item = QTableWidgetItem(result.get('function_name', 'N/A'))
            self.setItem(row, 1, name_item)

            # Time complexity
            time_complexity = result.get('time_complexity', 'N/A')
            time_item = QTableWidgetItem(time_complexity)

            # Color code based on complexity
            if time_complexity in ['O(1)', 'O(log n)']:
                time_item.setBackground(QColor('#4CAF50'))  # Green
            elif time_complexity in ['O(n)', 'O(n log n)']:
                time_item.setBackground(QColor('#FFC107'))  # Amber
            elif time_complexity in ['O(n²)', 'O(n³)']:
                time_item.setBackground(QColor('#FF5722'))  # Red
            elif time_complexity in ['O(2ⁿ)', 'O(n!)']:
                time_item.setBackground(QColor('#9C27B0'))  # Purple

            self.setItem(row, 2, time_item)

            # Space complexity
            space_item = QTableWidgetItem(result.get('space_complexity', 'N/A'))
            self.setItem(row, 3, space_item)


class SCATAnalysisDialog(QDialog):
    """SCAT analysis dialog for PsIDE."""

    def __init__(self, parent=None, code="", language="pseudocode"):
        super().__init__(parent)
        self.parent_window = parent
        self.analysis_thread = None
        self.initial_code = code
        self.initial_language = language

        self.setWindowTitle("SCAT - Source Code Analysis Tool")
        self.setModal(False)  # Allow interaction with main window
        self.resize(900, 700)

        self.setup_ui()

        # If code was provided, start analysis immediately
        if self.initial_code.strip():
            self.start_analysis(self.initial_code, self.initial_language)

    def setup_ui(self):
        """Set up the user interface."""
        layout = QVBoxLayout(self)

        # Header section - simplified for PsIDE
        header_layout = QHBoxLayout()

        # Title
        title_label = QLabel("SCAT - Source Code Analysis Tool")
        title_label.setFont(QFont("Arial", 14, QFont.Weight.Bold))
        title_label.setStyleSheet("color: #FFFFFF; font-weight: bold;")
        header_layout.addWidget(title_label)

        header_layout.addStretch()

        # Language indicator (read-only)
        lang_label = QLabel(f"Language: {self.initial_language.title()}")
        lang_label.setStyleSheet("color: #CCCCCC; font-style: italic;")
        header_layout.addWidget(lang_label)

        layout.addLayout(header_layout)

        # Progress bar
        self.progress_bar = QProgressBar()
        self.progress_bar.setVisible(False)
        self.progress_bar.setStyleSheet("""
            QProgressBar {
                background-color: #333333;
                border: 1px solid #555555;
                text-align: center;
                color: #FFFFFF;
            }
            QProgressBar::chunk {
                background-color: #0078D7;
            }
        """)
        layout.addWidget(self.progress_bar)

        # Main content splitter
        splitter = QSplitter(Qt.Orientation.Vertical)

        # Summary section
        summary_group = QGroupBox("Analysis Summary")
        summary_group.setStyleSheet("""
            QGroupBox {
                color: #FFFFFF;
                font-weight: bold;
                border: 2px solid #555555;
                margin: 5px;
                padding-top: 10px;
            }
            QGroupBox::title {
                subcontrol-origin: margin;
                left: 10px;
                padding: 0 5px 0 5px;
            }
        """)
        summary_layout = QVBoxLayout(summary_group)

        self.summary_text = QTextEdit()
        self.summary_text.setMaximumHeight(150)
        self.summary_text.setReadOnly(True)
        self.summary_text.setStyleSheet("""
            QTextEdit {
                background-color: #2A2A2A;
                color: #FFFFFF;
                border: 1px solid #555555;
                padding: 5px;
            }
        """)
        summary_layout.addWidget(self.summary_text)

        splitter.addWidget(summary_group)

        # Detailed results section
        results_group = QGroupBox("Detailed Results")
        results_group.setStyleSheet("""
            QGroupBox {
                color: #FFFFFF;
                font-weight: bold;
                border: 2px solid #555555;
                margin: 5px;
                padding-top: 10px;
            }
            QGroupBox::title {
                subcontrol-origin: margin;
                left: 10px;
                padding: 0 5px 0 5px;
            }
        """)
        results_layout = QVBoxLayout(results_group)

        self.results_table = SCATResultsTable()
        results_layout.addWidget(self.results_table)

        splitter.addWidget(results_group)

        # Warnings and suggestions section
        warnings_group = QGroupBox("Warnings & Suggestions")
        warnings_group.setStyleSheet("""
            QGroupBox {
                color: #FFFFFF;
                font-weight: bold;
                border: 2px solid #555555;
                margin: 5px;
                padding-top: 10px;
            }
            QGroupBox::title {
                subcontrol-origin: margin;
                left: 10px;
                padding: 0 5px 0 5px;
            }
        """)
        warnings_layout = QVBoxLayout(warnings_group)

        self.warnings_text = QTextEdit()
        self.warnings_text.setMaximumHeight(120)
        self.warnings_text.setReadOnly(True)
        self.warnings_text.setStyleSheet("""
            QTextEdit {
                background-color: #2A2A2A;
                color: #FFFFFF;
                border: 1px solid #555555;
                padding: 5px;
            }
        """)
        warnings_layout.addWidget(self.warnings_text)

        splitter.addWidget(warnings_group)

        # Set initial splitter sizes
        splitter.setSizes([150, 300, 120])

        layout.addWidget(splitter)

        # Button box
        button_box = QDialogButtonBox(QDialogButtonBox.StandardButton.Close)
        button_box.setStyleSheet("""
            QDialogButtonBox QPushButton {
                background-color: #333333;
                color: #FFFFFF;
                border: 1px solid #555555;
                padding: 8px 16px;
            }
            QDialogButtonBox QPushButton:hover {
                background-color: #444444;
            }
        """)
        button_box.rejected.connect(self.close)
        layout.addWidget(button_box)

        # Apply dark theme to dialog
        self.setStyleSheet("""
            QDialog {
                background-color: #1E1E1E;
                color: #FFFFFF;
            }
        """)

    def start_analysis(self, code: str, language: str):
        """Start the SCAT analysis in a separate thread."""
        # Show progress
        self.progress_bar.setVisible(True)
        self.progress_bar.setRange(0, 0)  # Indeterminate progress

        # Clear previous results
        self.clear_results()

        # Start analysis thread
        self.analysis_thread = SCATAnalysisThread(code, language)
        self.analysis_thread.analysis_complete.connect(self.on_analysis_complete)
        self.analysis_thread.analysis_error.connect(self.on_analysis_error)
        self.analysis_thread.start()

    def on_analysis_complete(self, results: Dict[str, Any]):
        """Handle completed analysis."""
        self.progress_bar.setVisible(False)

        # Display results
        self.display_results(results)

    def on_analysis_error(self, error_message: str):
        """Handle analysis error."""
        self.progress_bar.setVisible(False)

        QMessageBox.critical(self, "Analysis Error", error_message)

    def display_results(self, results: Dict[str, Any]):
        """Display the analysis results."""
        # Summary
        summary = f"""
Language: {results.get('language', 'Unknown')}
Overall Time Complexity: {results.get('overall_time_complexity', 'N/A')}
Overall Space Complexity: {results.get('overall_space_complexity', 'N/A')}
Quality Score: {results.get('quality_score', 'N/A')}/100
Performance Rating: {results.get('performance_rating', 'N/A')}
Code Length: {results.get('code_length', 'N/A')} lines
        """.strip()

        self.summary_text.setPlainText(summary)

        # Detailed results
        self.results_table.populate_results(results)

        # Warnings and suggestions
        warnings = results.get('warnings', [])
        suggestions = results.get('suggestions', [])

        warnings_text = ""
        if warnings:
            warnings_text += "⚠️ Warnings:\n" + "\n".join(f"• {w}" for w in warnings) + "\n\n"

        if suggestions:
            warnings_text += "💡 Suggestions:\n" + "\n".join(f"• {s}" for s in suggestions)

        if not warnings_text:
            warnings_text = "No warnings or suggestions."

        self.warnings_text.setPlainText(warnings_text)

    def clear_results(self):
        """Clear all analysis results."""
        self.summary_text.clear()
        self.results_table.setRowCount(0)
        self.warnings_text.clear()
