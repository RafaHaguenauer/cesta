# Cesta - Engenharia de configuração

Fork do projeto original [celsorv/cesta](https://github.com/celsorv/cesta), usado no trabalho de Gerência de Configuração e DevOps.
A regra de negócio é a do projeto original. O que muda aqui é a parte de engenharia: histórico, Gitflow, containers, testes, pipeline e infraestrutura.

## Rodando localmente

```bash
python -m venv venv
venv/Scripts/activate
pip install -r requirements.txt
python manage.py migrate
python manage.py runserver
```

Para desenvolvimento defina `DEBUG=True`. Sem `POSTGRES_HOST` definido a aplicação usa SQLite. As variáveis aceitas estão em `.env.example`.

Healthcheck: `GET /health/`

## Rodando com Docker

```bash
cp .env.example .env
docker compose up -d --build
docker compose ps
docker compose exec app python manage.py createsuperuser
```

A aplicação fica em http://localhost:8000 e o banco é um PostgreSQL 16 com volume nomeado.

Imagem publicada: [rafaelhaguenauer/cesta](https://hub.docker.com/r/rafaelhaguenauer/cesta)

## Kubernetes (minikube)

```bash
minikube start --cpus=4 --memory=4096
minikube addons enable ingress
minikube addons enable metrics-server
kubectl apply -f k8s/00-namespace.yaml
kubectl apply -f k8s/
kubectl -n cesta get all,pvc,hpa,quota,limitrange
```

Manifestos em `k8s/`: Deployment com probes e 2 réplicas, Service, Ingress (`cesta.local`), ConfigMap, Secret, PostgreSQL como StatefulSet, Job de migração, HPA, ResourceQuota e LimitRange.
Os valores de `k8s/04-secret.yaml` são de exemplo e devem ser trocados.

## Projeto original

### Sistema web para organizar as doações de alimentos em uma igreja

[YOUTUBE: Vídeo explicativo da solução e as tecnologias empregadas](https://www.youtube.com/watch?v=YxeufeAI6jA)

Solução desenvolvida em Python e Django atendendo aos requisitos do Projeto Integrador I

## __UNIVESP__<br>
Universidade Virtual do Estado de São Paulo

![tumbnail-PI-git](https://user-images.githubusercontent.com/73009024/146322712-105f7502-f54f-4c15-bc89-2e6a0fd42e87.jpg)
