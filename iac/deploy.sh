#!/usr/bin/env bash
set -e

echo "============================================================"
echo "  Provisionamento Automatizado — PsyTalk (Lab CT-12/GEPPESI)"
echo "============================================================"

# 1. Atualizar pacotes e instalar dependências básicas
sudo apt-get update -y
sudo apt-get install -y ca-certificates curl gnupg ufw

# 2. Instalar Docker Engine e Docker Compose Plugin (caso não existam)
if ! command -v docker &> /dev/null; then
  echo "[+] Instalando Docker Engine..."
  sudo install -m 0755 -d /etc/apt/keyrings
  curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
  sudo chmod a+r /etc/apt/keyrings/docker.gpg
  echo     "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu     $(. /etc/os-release && echo "$VERSION_CODENAME") stable" |     sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
  sudo apt-get update -y
  sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
fi

# 3. Configurar arquivo .env caso ainda não exista
if [ ! -f .env ]; then
  echo "[+] Criando arquivo .env a partir de .env.example..."
  cp .env.example .env
fi

# 4. Criar diretórios persistentes
mkdir -p db-data app-storage/cache app-storage/logs app-storage/sessions app-storage/uploads
sudo chown -R 33:33 app-storage
sudo chmod -R 775 app-storage

# 5. Configurar Firewall UFW (SSH + HTTP/HTTPS)
echo "[+] Configurando regras de firewall (UFW)..."
sudo ufw allow 22/tcp
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp
sudo ufw --force enable

# 6. Subir os containers do PsyTalk
echo "[+] Iniciando containers PsyTalk (App + MariaDB)..."
sudo docker compose up -d

echo "============================================================"
echo "  Implantação concluída com sucesso!"
echo "  Acesse pelo navegador: $(grep BASE_URL .env | cut -d '=' -f2)"
echo "============================================================"
