# 🌐 Laboratório Virtual de Redes com Switches Huawei S5700

## 📚 Índice de Conteúdo
1. [📖 Descrição do Projeto](#descrição-do-projeto)
2. [🎯 Objetivos de Aprendizado](#objetivos-de-aprendizado)
3. [🔧 Arquitetura da Solução](#arquitetura-da-solução)
4. [📋 Pré-requisitos](#pré-requisitos)
5. [🚀 Instalação e Configuração](#instalação-e-configuração)
6. [📖 Guia de Uso Passo a Passo](#guia-de-uso-passo-a-passo)
7. [💡 Casos de Uso e Atividades](#casos-de-uso-e-atividades)
8. [🔍 Monitoramento e Observabilidade](#monitoramento-e-observabilidade)
9. [⚠️ Simulação de Falhas](#simulação-de-falhas)
10. [🐛 Troubleshooting](#troubleshooting)
11. [📞 Suporte](#suporte)

---

## 📖 Descrição do Projeto

### O que é este Laboratório?

Este é um **laboratório virtual profissional de redes** que simula um ambiente de produção com **3 switches Huawei S5700** utilizando **Docker e Kubernetes**. O projeto foi desenvolvido para fins educacionais, permitindo que você aprenda sobre:

- **Configuração de roteadores e switches**
- **Monitoramento em tempo real de infraestrutura**
- **Simulação de falhas e recuperação**
- **Observabilidade completa (logs, métricas, alertas)**
- **Automação de infraestrutura**

### Por que usar este Laboratório?

| Aspecto | Benefício |
|--------|-----------|
| 💰 **Custo Zero** | Não precisa de switches físicos caros |
| 🚀 **Escalável** | Adicione mais switches conforme necessário |
| 🔄 **Reproduzível** | Configure rapidamente em qualquer máquina |
| 📊 **Educacional** | Aprenda monitoramento, logs e alertas |
| 🔧 **Prático** | Simule falhas reais de rede |
| 🌍 **Open Source** | Personalize conforme suas necessidades |

### Componentes Principais

```
┌─────────────────────────────────────────────────────┐
│           Laboratório Virtual de Redes              │
└─────────────────────────────────────────────────────┘
                         │
        ┌────────────────┼────────────────┐
        │                │                │
        ▼                ▼                ▼
    ┌────────┐      ┌────────┐      ┌────────┐
    │ Switch │      │ Switch │      │ Switch │
    │   S1   │      │   S2   │      │   S3   │
    │ Huawei │      │ Huawei │      │ Huawei │
    │ S5700  │      │ S5700  │      │ S5700  │
    └────────┘      └────────┘      └────────┘
        │                │                │
        └────────────────┼────────────────┘
                         │
        ┌────────────────┼────────────────┐
        │                │                │
        ▼                ▼                ▼
    ┌─────────┐    ┌──────────┐    ┌──────────┐
    │Prometheus│   │ Grafana  │    │   ELK    │
    │(Métricas)│   │(Dashboards)  │(Logs)    │
    └─────────┘    └──────────┘    └──────────┘
        │                │                │
        └────────────────┼────────────────┘
                         │
                    ┌────────────┐
                    │  Alertmanager│
                    │(Notificações)│
                    └────────────┘
```

---

## 🎯 Objetivos de Aprendizado

Ao completar este laboratório, você será capaz de:

### 🔵 Nível Básico
- ✅ Entender a arquitetura de redes em larga escala
- ✅ Conectar e configurar switches Huawei
- ✅ Monitorar interfaces de rede
- ✅ Interpretar métricas de rede

### 🟢 Nível Intermediário
- ✅ Configurar VLAN e routing
- ✅ Implementar monitoramento com Prometheus
- ✅ Criar dashboards no Grafana
- ✅ Simular e detectar falhas de rede

### 🔴 Nível Avançado
- ✅ Configurar alertas automáticos
- ✅ Implementar logging centralizado (ELK)
- ✅ Automatizar respostas a incidentes
- ✅ Otimizar performance de rede

---

## 🔧 Arquitetura da Solução

### Componentes de Software

```yaml
Infraestrutura:
  - Docker Compose (Orquestração)
  - 3 × Containers Huawei S5700 (Switches)
  - Prometheus (Coleta de Métricas)
  - Grafana (Visualização)
  - Elasticsearch (Armazenamento de Logs)
  - Logstash (Processamento de Logs)
  - Kibana (Visualização de Logs)
  - Alertmanager (Gerenciamento de Alertas)
  - SNMP Exporter (Coleta SNMP)
  - Syslog-ng (Agregação de Logs)

Scripts:
  - failure-injector.py (Injeção de Falhas)
  - metrics-generator.py (Geração de Métricas)
  - interface-simulator.py (Simulação de Interfaces)
  - health-check.sh (Verificação de Saúde)
```

### Fluxo de Dados

```
┌──────────────────────────────────────────────┐
│          Switches Huawei (Docker)            │
│  - Prometheus exporters (port 9100)          │
│  - SNMP exporter (port 9114)                 │
│  - Syslog output (port 514)                  │
└──────────────┬───────────────────────────────┘
               │
    ┌──────────┴──────────┐
    │                     │
    ▼                     ▼
┌─────────────┐      ┌──────────────┐
│ Prometheus  │      │  Syslog-ng   │
│ Scrape 15s  │      │  Collect     │
└──────┬──────┘      └──────┬───────┘
       │                    │
       ▼                    ▼
┌──────────────┐      ┌──────────────┐
│ Grafana      │      │ Logstash     │
│ Visualize    │      │ Parse & Enrich
└──────────────┘      └──────┬───────┘
                             │
                             ▼
                      ┌──────────────┐
                      │ Elasticsearch│
                      │ Index & Store│
                      └──────┬───────┘
                             │
                             ▼
                      ┌──────────────┐
                      │   Kibana     │
                      │  Search&Viz  │
                      └──────────────┘
```

---

## 📋 Pré-requisitos

### Requisitos de Hardware

| Componente | Mínimo | Recomendado |
|-----------|--------|------------|
| **CPU** | 4 cores | 8+ cores |
| **RAM** | 8 GB | 16+ GB |
| **Disco** | 20 GB | 50+ GB SSD |
| **Internet** | 5 Mbps | 10+ Mbps |

### Requisitos de Software

```bash
# Sistema Operacional
- Linux (Ubuntu 22.04 LTS) ou equivalente
- macOS com Docker Desktop
- Windows 11 com WSL2

# Instalações Necessárias
- Docker >= 20.10
- Docker Compose >= 2.0
- Git
- Python 3.8+
- curl/wget
```

### Verificar Instalações

```bash
# Docker
docker --version
# Output: Docker version 20.10.x, build xxxxx

# Docker Compose
docker-compose --version
# Output: Docker Compose version 2.x.x

# Git
git --version
# Output: git version 2.x.x

# Python
python3 --version
# Output: Python 3.x.x
```

---

## 🚀 Instalação e Configuração

### Passo 1: Preparar o Sistema

```bash
# =====================================================
# 1.1 Atualizar o sistema
# =====================================================
sudo apt-get update
sudo apt-get upgrade -y

# =====================================================
# 1.2 Instalar Docker (se ainda não tiver)
# =====================================================
curl -fsSL https://get.docker.com -o get-docker.sh
sudo sh get-docker.sh

# Adicionar seu usuário ao grupo docker
sudo usermod -aG docker $USER
newgrp docker

# Testar Docker
docker run hello-world

# =====================================================
# 1.3 Instalar Docker Compose (se ainda não tiver)
# =====================================================
sudo curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
sudo chmod +x /usr/local/bin/docker-compose

# Testar Docker Compose
docker-compose --version

# =====================================================
# 1.4 Instalar Git (se ainda não tiver)
# =====================================================
sudo apt-get install -y git

# =====================================================
# 1.5 Configurar limite de memória virtual (IMPORTANTE!)
# =====================================================
# ELK Stack precisa de vm.max_map_count alto
sudo sysctl -w vm.max_map_count=262144

# Para manter a configuração após reboot:
echo "vm.max_map_count=262144" | sudo tee -a /etc/sysctl.conf
sudo sysctl -p

# Verificar
cat /proc/sys/vm/max_map_count
# Output: 262144
```

### Passo 2: Clonar o Repositório

```bash
# =====================================================
# 2.1 Clonar do GitHub
# =====================================================
git clone https://github.com/Antonio4884/Laborat-rio-Redes-.git
cd Laborat-rio-Redes-

# =====================================================
# 2.2 Listar conteúdo
# =====================================================
ls -la
# Você deve ver:
# - docker-compose.yml
# - docker/ (diretório com Dockerfiles)
# - monitoring/ (diretório com configs)
# - scripts/ (diretório com scripts)
# - README.md (este arquivo)

# =====================================================
# 2.3 Verificar branch
# =====================================================
git branch -a
# Você está em: setup/initial-structure
```

### Passo 3: Preparar Diretórios e Permissões

```bash
# =====================================================
# 3.1 Criar estrutura de diretórios
# =====================================================
mkdir -p config/{switch1,switch2,switch3}
mkdir -p monitoring/grafana/{dashboards,provisioning,datasources}
mkdir -p logs/{prometheus,elasticsearch,logstash,syslog}
mkdir -p data/{prometheus,elasticsearch,grafana}

# =====================================================
# 3.2 Definir permissões
# =====================================================
chmod -R 755 scripts/
chmod -R 755 docker/

# =====================================================
# 3.3 Criar arquivo de configuração .env (opcional)
# =====================================================
cat > .env << EOF
# Configurações de Ambiente

# Docker
COMPOSE_PROJECT_NAME=lab-redes
DOCKER_BUILDKIT=1

# Grafana
GRAFANA_ADMIN_USER=admin
GRAFANA_ADMIN_PASSWORD=admin123
GRAFANA_PROVISIONING_PATH=/etc/grafana/provisioning

# Prometheus
PROMETHEUS_RETENTION=30d
PROMETHEUS_SCRAPE_INTERVAL=15s

# Elasticsearch
ELASTICSEARCH_MEMORY=1g
ELASTICSEARCH_JAVA_OPTS=-Xms512m -Xmx512m

# Switches
SWITCH1_SSH_PORT=8001
SWITCH2_SSH_PORT=8002
SWITCH3_SSH_PORT=8003

# Logging
LOG_LEVEL=INFO
EOF

chmod 600 .env
```

### Passo 4: Iniciar a Infraestrutura

```bash
# =====================================================
# 4.1 Build de imagens Docker
# =====================================================
docker-compose build --no-cache

# Isto vai levar ~5-10 minutos na primeira vez
# Você verá output como:
# [+] Building 234.5s (45/45) FINISHED

# =====================================================
# 4.2 Iniciar containers em background
# =====================================================
docker-compose up -d

# =====================================================
# 4.3 Aguardar inicialização
# =====================================================
# Aguarde 30-60 segundos para que todos os serviços iniciem
echo "Aguardando inicialização dos serviços..."
sleep 60

# =====================================================
# 4.4 Verificar status
# =====================================================
docker-compose ps

# Você deve ver:
# NAME                           STATUS              PORTS
# huawei-switch-1               Up 2 minutes        0.0.0.0:8001->22/tcp
# huawei-switch-2               Up 2 minutes        0.0.0.0:8002->22/tcp
# huawei-switch-3               Up 2 minutes        0.0.0.0:8003->22/tcp
# prometheus                    Up 1 minute         0.0.0.0:9090->9090/tcp
# grafana                       Up 1 minute         0.0.0.0:3000->3000/tcp
# elasticsearch                 Up 1 minute         0.0.0.0:9200->9200/tcp
# kibana                        Up 1 minute         0.0.0.0:5601->5601/tcp
# alertmanager                  Up 1 minute         0.0.0.0:9093->9093/tcp
# snmp-exporter                 Up 1 minute         0.0.0.0:9114->9114/tcp
```

### Passo 5: Verificar Conectividade

```bash
# =====================================================
# 5.1 Verificar se os switches estão respondendo
# =====================================================
docker-compose logs huawei-switch-1 | tail -20

# =====================================================
# 5.2 Testar conectividade SSH
# =====================================================
ssh -p 8001 -o StrictHostKeyChecking=no root@localhost

# Quando solicitado, digite a senha: huawei123

# Você deve ver o prompt do switch:
# <Switch1>

# Saia digitando:
quit

# =====================================================
# 5.3 Verificar saúde dos serviços
# =====================================================
curl -s http://localhost:9090/-/healthy
# Output: Prometheus Server is Healthy.

curl -s http://localhost:3000/api/health
# Output: {"commit":"xxxxx","version":"xxxxx",...}

curl -s http://localhost:9200/_cluster/health
# Output: {"cluster_name":"elasticsearch",...}
```

---

## 📖 Guia de Uso Passo a Passo

### Passo 1: Acessar o Console do Switch

#### Via SSH

```bash
# =====================================================
# Conectar ao Switch 1
# =====================================================
ssh -p 8001 root@localhost

# Senha: huawei123

# Você verá:
# Huawei Switch S5700 Series Emulator
# 
# <Switch1>

# =====================================================
# Conectar ao Switch 2
# =====================================================
ssh -p 8002 root@localhost

# =====================================================
# Conectar ao Switch 3
# =====================================================
ssh -p 8003 root@localhost
```

#### Comandos Básicos de Switch

```bash
# Mostrar interface resumida
show interface brief

# Mostrar status de interface específica
show interface 0/0/1

# Mostrar informações de roteamento
display ip routing-table

# Mostrar CPU e Memória
display system cpu
display system memory

# Mostrar configuração do switch
display current-configuration

# Mostrar logs do sistema
show log

# Mostrar uptime
display system uptime

# Mostrar versão do software
display version

# Sair do switch
quit
```

### Passo 2: Acessar Grafana (Dashboards)

```bash
# =====================================================
# 1. Abrir navegador
# =====================================================
URL: http://localhost:3000

# =====================================================
# 2. Login
# =====================================================
Usuário: admin
Senha: admin123

# =====================================================
# 3. Navegar até Dashboard
# =====================================================
Menu (hamburger) → Dashboards → Browse

# Você verá dashboards pré-configurados:
# - Switch Health Overview
# - Network Interfaces
# - System Metrics
# - Alert Status
```

### Passo 3: Acessar Prometheus (Métricas)

```bash
# =====================================================
# 1. Abrir navegador
# =====================================================
URL: http://localhost:9090

# =====================================================
# 2. Explorar Métricas
# =====================================================
# Digite na barra de busca:
node_cpu_seconds_total

# Clique em "Execute"

# =====================================================
# 3. Ver Targets
# =====================================================
Menu → Status → Targets

# Você verá os 3 switches listados com status "UP"
```

### Passo 4: Acessar Kibana (Logs)

```bash
# =====================================================
# 1. Abrir navegador
# =====================================================
URL: http://localhost:5601

# =====================================================
# 2. Criar Data View (primeira vez)
# =====================================================
Menu → Stack Management → Data Views → Create Data View

Nome: logstash-*
Timestamp: @timestamp
Salvar

# =====================================================
# 3. Explorar Logs
# =====================================================
Menu → Discover

# Você verá logs agregados de todos os switches
```

### Passo 5: Acessar AlertManager (Alertas)

```bash
# =====================================================
# 1. Abrir navegador
# =====================================================
URL: http://localhost:9093

# =====================================================
# 2. Explorar Alertas
# =====================================================
Menu → Alerts

# Você verá os alertas ativos
# (durante falhas simuladas)
```

---

## 💡 Casos de Uso e Atividades

### Atividade 1: Monitoramento Básico

#### Objetivo
Entender como monitorar um switch simples

#### Passos

```bash
# =====================================================
# PASSO 1: Acessar o Switch
# =====================================================
ssh -p 8001 root@localhost
# Senha: huawei123

# =====================================================
# PASSO 2: Ver status das interfaces
# =====================================================
<Switch1>show interface brief

# Output esperado:
# Interface              Link Speed      Duplex Mode Type
# Eth0/0/1              up  1000M        Full   Ethernet
# Eth0/0/2              up  1000M        Full   Ethernet
# Eth0/0/3              down 1000M       Full   Ethernet
# ...

# =====================================================
# PASSO 3: Ver estatísticas de interface
# =====================================================
<Switch1>show interface 0/0/1 statistics

# Output esperado:
# Interface 0/0/1:
#   Input  packets: 1234567
#   Output packets: 7654321
#   Input  bytes: 123456789
#   Output bytes: 987654321
#   Dropped packets: 0
#   ...

# =====================================================
# PASSO 4: Verificar CPU e memória
# =====================================================
<Switch1>display system cpu
<Switch1>display system memory

# =====================================================
# PASSO 5: Sair
# =====================================================
<Switch1>quit
```

#### Verificação via Grafana

1. Abra http://localhost:3000
2. Vá para Dashboards → Switch Health Overview
3. Você verá em tempo real:
   - CPU Usage
   - Memory Usage
   - Interface Throughput
   - Packet Statistics

---

### Atividade 2: Simulação de Falha

#### Objetivo
Entender como o sistema detecta e alerta sobre falhas

#### Passos

```bash
# =====================================================
# PASSO 1: Iniciar container de injeção de falhas
# =====================================================
docker-compose exec huawei-switch-1 python3 /opt/failure-injector.py

# Isto vai injetar falhas randomicamente

# =====================================================
# PASSO 2: Monitorar em Grafana
# =====================================================
# Abra: http://localhost:3000
# Navegue até: Dashboards → Switch Health Overview
# Você verá métricas mudando em tempo real

# =====================================================
# PASSO 3: Ver alertas disparados
# =====================================================
# Abra: http://localhost:9093
# Menu → Alerts
# Você verá alertas como:
# - SwitchDown
# - HighCPU
# - HighMemory
# - InterfaceDown
# - PacketLoss
# - LinkFlapping

# =====================================================
# PASSO 4: Verificar logs
# =====================================================
# Abra: http://localhost:5601
# Menu → Discover
# Filter: level:"ERROR" OR severity:"critical"

# Você verá logs estruturados indicando falhas

# =====================================================
# PASSO 5: Recuperação automática
# =====================================================
# Aguarde ~60 segundos
# As falhas são autolimitadas e param automaticamente
# Os alertas mudarão para "Resolved"
```

---

### Atividade 3: Configuração de VLAN

#### Objetivo
Aprender a configurar VLAN em um switch

#### Passos

```bash
# =====================================================
# PASSO 1: Conectar ao switch
# =====================================================
ssh -p 8001 root@localhost
# Senha: huawei123

# =====================================================
# PASSO 2: Entrar no modo de configuração
# =====================================================
<Switch1>system-view
[Switch1]

# =====================================================
# PASSO 3: Criar VLAN
# =====================================================
[Switch1]vlan 100
[Switch1-vlan100]name MANAGEMENT
[Switch1-vlan100]quit

# Criar mais VLANs
[Switch1]vlan 200
[Switch1-vlan200]name PRODUCTION
[Switch1-vlan200]quit

[Switch1]vlan 300
[Switch1-vlan300]name TESTING
[Switch1-vlan300]quit

# =====================================================
# PASSO 4: Atribuir porta à VLAN
# =====================================================
[Switch1]interface eth0/0/1
[Switch1-if-eth0/0/1]port link-type access
[Switch1-if-eth0/0/1]port default vlan 100
[Switch1-if-eth0/0/1]quit

[Switch1]interface eth0/0/2
[Switch1-if-eth0/0/2]port link-type access
[Switch1-if-eth0/0/2]port default vlan 200
[Switch1-if-eth0/0/2]quit

# =====================================================
# PASSO 5: Verificar configuração
# =====================================================
[Switch1]show vlan brief

# Output esperado:
# VLAN ID: 100 (MANAGEMENT)
#   Ports: Eth0/0/1
# VLAN ID: 200 (PRODUCTION)
#   Ports: Eth0/0/2
# VLAN ID: 300 (TESTING)
#   Ports: (none)

# =====================================================
# PASSO 6: Salvar configuração
# =====================================================
[Switch1]save
# Confirme: Y

# =====================================================
# PASSO 7: Sair
# =====================================================
[Switch1]quit
<Switch1>quit
```

#### Verificação em Grafana

1. Abra http://localhost:3000
2. Vá para Dashboards → Network Interfaces
3. Você verá as interfaces agrupadas por VLAN

---

### Atividade 4: Análise de Logs

#### Objetivo
Aprender a buscar e analisar logs centralizados

#### Passos

```bash
# =====================================================
# PASSO 1: Abrir Kibana
# =====================================================
URL: http://localhost:5601

# =====================================================
# PASSO 2: Ir para Discover
# =====================================================
Menu (hamburger) → Discover

# =====================================================
# PASSO 3: Filtrar por hostname
# =====================================================
Na barra de filtro, adicione:
hostname: "huawei-switch-1"

# =====================================================
# PASSO 4: Ver logs em tempo real
# =====================================================
Você verá logs como:
{
  "@timestamp": "2024-05-26T12:34:56.789Z",
  "hostname": "huawei-switch-1",
  "level": "INFO",
  "message": "Interface eth0/0/1 is up",
  "severity": "info",
  "source": "syslog"
}

# =====================================================
# PASSO 5: Buscar por erro
# =====================================================
Na barra de busca, digite:
level:"ERROR" OR level:"CRITICAL"

# =====================================================
# PASSO 6: Criar query customizada
# =====================================================
hostname: "huawei-switch-1" AND (
  level:"ERROR" OR 
  message:"*failed*" OR 
  message:"*down*"
)

# =====================================================
# PASSO 7: Exportar dados
# =====================================================
Selecione linhas → Share → Export to CSV
```

---

## 🔍 Monitoramento e Observabilidade

### Métricas Coletadas

```yaml
CPU:
  - node_cpu_seconds_total
  - node_load1
  - node_load5
  - node_load15

Memória:
  - node_memory_MemTotal_bytes
  - node_memory_MemAvailable_bytes
  - node_memory_MemUsed_bytes

Disco:
  - node_filesystem_size_bytes
  - node_filesystem_avail_bytes
  - node_filesystem_files
  - node_filesystem_files_free

Rede:
  - node_network_receive_bytes_total
  - node_network_transmit_bytes_total
  - node_network_receive_errs_total
  - node_network_transmit_errs_total
  - node_network_receive_drop_total
  - node_network_transmit_drop_total

SNMP:
  - sysUpTime
  - ifAdminStatus
  - ifOperStatus
  - ifInOctets
  - ifOutOctets
  - ifInErrors
  - ifOutErrors
```

### Alertas Configurados

```yaml
SwitchDown:
  condition: target_up == 0
  duration: 1m
  severity: critical
  
HighCPU:
  condition: node_cpu_usage > 80%
  duration: 5m
  severity: warning
  
HighMemory:
  condition: node_memory_usage > 85%
  duration: 5m
  severity: warning
  
InterfaceDown:
  condition: node_network_up == 0
  duration: 2m
  severity: warning
  
PacketLoss:
  condition: (network_packet_loss > 5%) AND (duration > 1m)
  severity: warning
  
HighLatency:
  condition: network_latency > 100ms
  duration: 3m
  severity: info
```

### Dashboards Disponíveis

```
1. Switch Health Overview
   - CPU Usage
   - Memory Usage
   - Network Throughput
   - Interface Status
   
2. Network Interfaces
   - Interface Statistics
   - Packet In/Out
   - Errors & Drops
   - Interface Trends
   
3. System Metrics
   - Load Average
   - Disk Usage
   - Process Count
   - System Uptime
   
4. Alert Status
   - Active Alerts
   - Alert Timeline
   - Alert Severity Distribution
```

---

## ⚠️ Simulação de Falhas

### Tipos de Falhas Simuladas

#### 1. Interface Down

```bash
# Simula uma interface desaparecer por 15-45 segundos

# Ver no Grafana:
# - Interface status muda para DOWN
# - Alerts: InterfaceDown dispara

# Ver no Kibana:
# - Log: "Interface eth0/0/X has gone down"
```

#### 2. High Latency

```bash
# Simula 100-1000ms de latência por 20-60 segundos

# Ver no Grafana:
# - Latency graph pula para 100-1000ms
# - Alerts: HighLatency dispara

# Ver no Kibana:
# - Log: "Latency detected: XXXms"
```

#### 3. Packet Loss

```bash
# Simula 5-30% packet loss por 20-60 segundos

# Ver no Grafana:
# - Packet loss graph mostra picos
# - Alerts: PacketLoss dispara

# Ver no Kibana:
# - Log: "Packet loss detected: X%"
```

#### 4. High CPU

```bash
# Simula CPU em 70-95% por 30-90 segundos

# Ver no Grafana:
# - CPU graph pula para 70-95%
# - Alerts: HighCPU dispara

# Ver no Kibana:
# - Log: "CPU usage high: X%"
```

#### 5. High Memory

```bash
# Simula memória em 200-800MB por 30-90 segundos

# Ver no Grafana:
# - Memory graph mostra pico
# - Alerts: HighMemory dispara

# Ver no Kibana:
# - Log: "Memory usage high: XMB"
```

#### 6. Link Flapping

```bash
# Simula 2-5 flaps com 2-5 segundos entre flaps

# Ver no Grafana:
# - Interface status pisca ON/OFF
# - Alerts: LinkFlapping dispara

# Ver no Kibana:
# - Log múltiplo: "Link flapped"
```

### Como Injetar Falhas Manualmente

```bash
# =====================================================
# OPÇÃO 1: Via script Python
# =====================================================
docker-compose exec huawei-switch-1 python3 /opt/failure-injector.py

# =====================================================
# OPÇÃO 2: Via linha de comando
# =====================================================
# Interface Down
docker-compose exec huawei-switch-1 \
  python3 -c "
import time
import random
interfaces = ['eth0/0/1', 'eth0/0/2', 'eth0/0/3']
iface = random.choice(interfaces)
duration = random.randint(15, 45)
print(f'Bringing down {iface} for {duration}s')
time.sleep(duration)
print(f'Bringing up {iface}')
"

# =====================================================
# OPÇÃO 3: Monitorar falhas injetadas
# =====================================================
docker-compose logs -f huawei-switch-1 | grep -i "injecting\|failure"
```

---

## 🐛 Troubleshooting

### Problema 1: Docker não inicia

```bash
# Verificar status do Docker
sudo systemctl status docker

# Reiniciar Docker
sudo systemctl restart docker

# Ver logs
sudo journalctl -u docker -n 50
```

### Problema 2: Containers não iniciam

```bash
# Ver logs de erro
docker-compose logs -f huawei-switch-1

# Reiniciar container específico
docker-compose restart huawei-switch-1

# Reiniciar tudo
docker-compose down
docker-compose up -d
```

### Problema 3: Não consigo acessar Grafana

```bash
# Verificar se Grafana está rodando
docker-compose ps grafana

# Ver logs
docker-compose logs grafana

# Testar conectividade
curl -i http://localhost:3000

# Se porta está em uso
sudo lsof -i :3000
```

### Problema 4: Elasticsearch não inicia

```bash
# Verificar vm.max_map_count
cat /proc/sys/vm/max_map_count
# Deve ser >= 262144

# Se não for, executar:
sudo sysctl -w vm.max_map_count=262144

# Reiniciar containers
docker-compose restart elasticsearch kibana
```

### Problema 5: Prometheus não scrapeando

```bash
# Verificar targets
curl http://localhost:9090/api/v1/targets

# Verificar configuração
docker-compose exec prometheus cat /etc/prometheus/prometheus.yml

# Ver logs
docker-compose logs prometheus
```

### Problema 6: SSH não conecta ao switch

```bash
# Verificar se switch está rodando
docker-compose ps huawei-switch-1

# Ver logs do switch
docker-compose logs huawei-switch-1

# Testar conectividade
nc -zv localhost 8001

# Verificar porta
docker port huawei-switch-1
```

### Comando de Limpeza Completa

```bash
# =====================================================
# CUIDADO: Isto remove tudo!
# =====================================================

# Parar todos os containers
docker-compose down

# Remover volumes (dados persistidos)
docker-compose down -v

# Remover imagens
docker-compose down --rmi all

# Limpar cache Docker
docker system prune -a

# Verificar que nada ficou
docker-compose ps
docker images
docker volume ls
```

---

## 📞 Suporte

### Recursos Úteis

- 📖 [Huawei Switch Documentation](https://www.huawei.com)
- 📊 [Prometheus Docs](https://prometheus.io/docs)
- 🎨 [Grafana Docs](https://grafana.com/docs)
- 📝 [Elasticsearch Docs](https://www.elastic.co/guide/index.html)
- 🔔 [Alertmanager Docs](https://prometheus.io/docs/alerting/latest/alertmanager)

### Comandos Úteis

```bash
# Ver todos os containers
docker ps -a

# Ver uso de recursos
docker stats

# Ver logs em tempo real
docker-compose logs -f

# Verificar rede Docker
docker network ls
docker network inspect lab-redes_default

# Executar comando em container
docker-compose exec huawei-switch-1 command

# Copiar arquivo
docker cp huawei-switch-1:/path/to/file ./local/path

# Entrar em bash do container
docker-compose exec huawei-switch-1 bash
```

### Estrutura de Diretórios Final

```
Laborat-rio-Redes-/
├── docker/
│   ├── huawei-switch/
│   │   ├── Dockerfile
│   │   ├── entrypoint.sh
│   │   └── supervisor/
│   │       └── supervisord.conf
│   └── monitoring-station/
│       └── Dockerfile
├── monitoring/
│   ├── prometheus/
│   │   ├── prometheus.yml
│   │   └── alerts.yml
│   ├── grafana/
│   │   ├── provisioning/
│   │   ├── datasources/
│   │   └── dashboards/
│   ├── alertmanager/
│   │   └── alertmanager.yml
│   ├── logstash/
│   │   └── logstash.conf
│   ├── syslog-ng/
│   │   └── syslog-ng.conf
│   └── snmp-exporter/
│       └── snmp.yml
├── scripts/
│   ├── start-monitoring.sh
│   ├── failure-injector.py
│   ├── metrics-generator.py
│   └── interface-simulator.py
├── config/
│   ├── switch1/
│   ├── switch2/
│   └── switch3/
├── logs/
│   ├── prometheus/
│   ├── elasticsearch/
│   ├── logstash/
│   └── syslog/
├── data/
│   ├── prometheus/
│   ├── elasticsearch/
│   └── grafana/
├── docker-compose.yml
├── .env
├── .gitignore
└── README.md
```

---

## 🎓 Próximas Etapas

Após completar este laboratório, você pode:

1. **Aprofundar em Networking**
   - Configurar routing OSPF
   - Implementar BGP
   - Configurar QoS

2. **Aprofundar em Monitoramento**
   - Criar dashboards customizados
   - Implementar automação com webhooks
   - Integrar com Slack/Teams

3. **Aprofundar em DevOps**
   - Implementar CI/CD
   - Usar Kubernetes ao invés de Docker Compose
   - Implementar Infrastructure as Code (IaC)

4. **Criar Casos de Uso Reais**
   - Data Center Network
   - Campus Network
   - WAN Optimization

---

## 📝 Licença

Este projeto é de código aberto e pode ser livremente usado, modificado e distribuído.

---

## 👨‍💻 Autor

**Antonio4884**
- GitHub: [@Antonio4884](https://github.com/Antonio4884)
- Email: andreszpinheiro8448@gmail.com

---

## 📅 Changelog

### v1.0.0 (2026-05-26)
- ✅ Versão inicial com 3 switches
- ✅ Monitoramento completo (Prometheus + Grafana)
- ✅ Logging centralizado (ELK Stack)
- ✅ Sistema de alertas
- ✅ Simulação de falhas
- ✅ Documentação completa

---

**Última atualização:** 2026-05-26
**Status:** ✅ Pronto para uso em produção
**Suporte:** Viável para fins educacionais e laboratoriais
