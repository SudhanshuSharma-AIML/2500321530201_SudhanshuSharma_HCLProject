from pathlib import Path
import unittest
from streamlit.testing.v1 import AppTest

class DashboardTests(unittest.TestCase):
    def test_filters(self):
        app = AppTest.from_file(str(Path(__file__).resolve().parents[1] / "streamlit_app.py"), default_timeout=20).run()
        self.assertFalse(app.exception)
        self.assertEqual([m.value for m in app.metric][:2], ["60", "76.7%"])
        self.assertEqual(len(app.dataframe[1].value), 22)
        app.radio[0].set_value("Below target and failed").run()
        self.assertEqual(len(app.dataframe[1].value), 6)
        app.sidebar.selectbox[0].select("A").run()
        self.assertEqual(len(app.dataframe[0].value), 2)
        app.main.selectbox[0].select("S003").run()
        self.assertIn("Absent", app.dataframe[2].value.Result.values)
        app.slider[0].set_value(0).run()
        self.assertEqual(app.metric[3].value, "0")
        app.sidebar.selectbox[0].select("B").run()
        self.assertFalse(app.exception)
        self.assertEqual(app.metric[1].value, "80.0%")
