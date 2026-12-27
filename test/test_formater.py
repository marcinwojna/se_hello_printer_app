from hello_world.formater import plain_text_upper_case
from hello_world.formater import format_to_json
import json
import unittest


class TestFormater(unittest.TestCase):
    def test_plain_uppercase(self):
        r = plain_text_upper_case("wwww", "EEEMSG")
        name = r.split(" ")[0]
        msg = r.split(" ")[1]
        self.assertTrue(name.isupper())
        self.assertTrue(msg.isupper())

    def test_format_to_json(self):
        r = format_to_json("Hello World!", "Marcin")
        d = json.loads(r)
        self.assertEqual(d["imie"], "Marcin")
        self.assertEqual(d["msg"], "Hello World!")
