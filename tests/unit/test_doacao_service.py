from types import SimpleNamespace
from unittest import mock

from django.test import SimpleTestCase

from services.doacao_service import DoacaoService


def item(agendado, recebido, unidades_na_cesta):
    return SimpleNamespace(agendado=agendado, recebido=recebido, unidNaCesta=unidades_na_cesta)


class CestasTest(SimpleTestCase):

    def test_quantidade_de_cestas_e_limitada_pelo_item_mais_escasso(self):
        itens = [item(10, 8, 2), item(6, 9, 3)]
        with mock.patch.object(DoacaoService, 'itensCestas', return_value=itens):
            completas, agendadas, _ = DoacaoService.cestas()
        self.assertEqual(completas, 3)
        self.assertEqual(agendadas, 2)

    def test_sem_doacao_nao_ha_cesta(self):
        itens = [item(0, 0, 2), item(5, 5, 1)]
        with mock.patch.object(DoacaoService, 'itensCestas', return_value=itens):
            completas, agendadas, _ = DoacaoService.cestas()
        self.assertEqual(completas, 0)
        self.assertEqual(agendadas, 0)
