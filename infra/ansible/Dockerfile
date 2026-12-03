FROM python:3.12-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends openssh-client \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/* \
    && pip install --no-cache-dir --only-binary :all: ansible-core==2.18.1 \
    && useradd --create-home ansible \
    && mkdir /ansible \
    && chown ansible /ansible

COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod 755 /usr/local/bin/entrypoint.sh

USER ansible
WORKDIR /ansible
ENTRYPOINT ["entrypoint.sh"]
