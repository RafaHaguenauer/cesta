FROM python:3.12-slim

RUN apt-get update     && apt-get install -y --no-install-recommends openssh-client     && apt-get clean     && pip install --no-cache-dir ansible-core==2.18.1

COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

WORKDIR /ansible
ENTRYPOINT ["entrypoint.sh"]
