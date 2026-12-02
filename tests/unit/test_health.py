import json
from unittest import mock

from django.test import RequestFactory, SimpleTestCase

from website.health import health


class HealthTest(SimpleTestCase):

    def test_health_responde_ok_quando_banco_responde(self):
        with mock.patch('website.health.connection'):
            resposta = health(RequestFactory().get('/health/'))
        self.assertEqual(resposta.status_code, 200)
        self.assertEqual(json.loads(resposta.content), {'status': 'ok'})

    def test_health_responde_503_quando_banco_falha(self):
        with mock.patch('website.health.connection') as conexao:
            conexao.cursor.side_effect = Exception('banco fora')
            resposta = health(RequestFactory().get('/health/'))
        self.assertEqual(resposta.status_code, 503)
