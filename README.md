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

## Terraform (Floci)

A infraestrutura é criada num emulador local da AWS, o [Floci](https://github.com/floci-io/floci).

```bash
docker run -d --name floci -p 4566:4566 -p 7001-7010:7001-7010 -v /var/run/docker.sock:/var/run/docker.sock -u root floci/floci:latest
cd infra/terraform
echo 'db_senha = "troque-esta-senha"' > terraform.tfvars
terraform init
terraform plan -out plano.tfplan
terraform apply plano.tfplan
```

Módulos em `infra/terraform/modules`: `network` (VPC, subnets, internet gateway e security group), `compute` (key pair e instância EC2) e `database` (RDS PostgreSQL).
O apply gera o inventário do Ansible a partir dos outputs. O state, o `terraform.tfvars` e a chave SSH ficam fora do Git.

## Ansible

O playbook instala o sistema na instância criada pelo Terraform, usando o inventário gerado no apply. As senhas ficam em `group_vars/app/vault.yml`, criptografado com Ansible Vault; a senha do vault fica no arquivo `.vault_pass`, fora do Git.

```bash
cd infra/ansible
docker build -t cesta-ansible .
docker run --rm -v "$(pwd):/src" cesta-ansible ansible-playbook playbook.yml
```

Rodando de novo, o playbook termina com `changed=0`. O sistema fica em http://localhost:30000.

## Projeto original

### Sistema web para organizar as doações de alimentos em uma igreja

[YOUTUBE: Vídeo explicativo da solução e as tecnologias empregadas](https://www.youtube.com/watch?v=YxeufeAI6jA)

Solução desenvolvida em Python e Django atendendo aos requisitos do Projeto Integrador I

## __UNIVESP__<br>
Universidade Virtual do Estado de São Paulo

![tumbnail-PI-git](https://user-images.githubusercontent.com/73009024/146322712-105f7502-f54f-4c15-bc89-2e6a0fd42e87.jpg)
