from unittest import mock

from django.test import TestCase

from pages.models import DoacaoAgendada
from services.doacao_service import DoacaoService


class FecharCestasTest(TestCase):
    fixtures = ['data.json']

    def test_fechar_cestas_cancela_agendamentos_sem_erro(self):
        with mock.patch.object(DoacaoService, '_DoacaoService__getQtdeCestasCompletas', return_value=0):
            DoacaoService.fecharCestas()
        self.assertFalse(DoacaoAgendada.objects.filter(status='CAN').exists())
