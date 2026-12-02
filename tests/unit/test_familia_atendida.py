from datetime import date

from django.core.exceptions import ValidationError
from django.test import SimpleTestCase

from pages.models import FamiliaAtendida


class FamiliaAtendidaCleanTest(SimpleTestCase):

    def test_familia_ativa_limpa_data_desativacao(self):
        familia = FamiliaAtendida(nome='Silva', ativo=True, dataDesativacao=date(2024, 1, 10))
        familia.clean()
        self.assertIsNone(familia.dataDesativacao)

    def test_familia_inativa_sem_data_gera_erro(self):
        familia = FamiliaAtendida(nome='Silva', ativo=False, dataDesativacao=None)
        with self.assertRaises(ValidationError):
            familia.clean()

    def test_familia_inativa_com_data_e_valida(self):
        data = date(2024, 1, 10)
        familia = FamiliaAtendida(nome='Silva', ativo=False, dataDesativacao=data)
        familia.clean()
        self.assertEqual(familia.dataDesativacao, data)
