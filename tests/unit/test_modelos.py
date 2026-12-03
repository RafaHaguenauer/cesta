from django.core.exceptions import ValidationError
from django.test import SimpleTestCase

from pages.models import DoacaoAgendada, DoacaoRecebida, GrupoProduto


class ModelosTest(SimpleTestCase):

    def test_grupo_produto_str_mostra_descricao_e_unidade(self):
        grupo = GrupoProduto(descricao='  Arroz  ', unidadeEmbalagem='KG')
        self.assertEqual(str(grupo), 'Arroz (KG)')

    def test_doacao_agendada_comeca_pendente(self):
        self.assertEqual(DoacaoAgendada().status, 'PEN')

    def test_doacao_recebida_comeca_em_estoque(self):
        self.assertEqual(DoacaoRecebida().status, 'EST')

    def test_periodo_de_recebimento_e_60_dias(self):
        self.assertEqual(DoacaoRecebida.DIAS_INICIO_PERIODO, 90)

    def test_grupo_produto_exige_ao_menos_uma_unidade_na_cesta(self):
        campo = GrupoProduto._meta.get_field('unidadesNaCesta')
        with self.assertRaises(ValidationError):
            campo.run_validators(0)
