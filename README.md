# Simulando um Ataque de Brute Force de Senhas com Medusa e Kali Linux

<p align="center">
  <img src="https://img.shields.io/badge/Bootcamp-Santander%20Ciberseguran%C3%A7a-red?style=for-the-badge" alt="Santander Cibersegurança">
  <img src="https://img.shields.io/badge/DIO-Digital%20Innovation%20One-blue?style=for-the-badge" alt="DIO">
  <img src="https://img.shields.io/badge/Kali%20Linux-Operating%20System-darkblue?style=for-the-badge&logo=kali-linux" alt="Kali Linux">
  <img src="https://img.shields.io/badge/Ferramenta-Medusa-orange?style=for-the-badge" alt="Medusa">
</p>

---

## 📌 Descrição do Desafio

Este repositório contém a implementação prática, documentação e análise de cenários de simulação de ataque de força bruta (*Brute Force*) e *Password Spraying* utilizando o **Kali Linux** e a ferramenta **Medusa**, direcionados contra ambientes vulneráveis de teste (**Metasploitable 2** e **DVWA - Damn Vulnerable Web Application**).

O objetivo é exercitar a compreensão técnica de ataques a serviços de autenticação (FTP, HTTP/Web e SMB), identificação de vetores de vulnerabilidade e aplicação de práticas de mitigação e defesa.

---

## 🛠️ Configuração do Ambiente de Laboratório

O laboratório foi estruturado em ambiente isolado utilizando **VirtualBox**:

- **Atacante:** Máquina Virtual **Kali Linux**
  - IP de exemplo: `192.168.56.101`
- **Alvo:** Máquina Virtual **Metasploitable 2** (Contendo serviços vulneráveis e DVWA hospedado)
  - IP de exemplo: `192.168.56.102`
- **Rede:** Configurada como **Rede Interna** (*Host-only*) para garantir total isolamento e segurança.

---

## ⚔️ Ataques Simulados e Execução

### 1. Brute Force em Serviço FTP
Ataque contra o serviço FTP do Metasploitable 2 utilizando dicionários de usuários e senhas:

```bash
# Comando executado:
medusa -h 192.168.56.102 -U wordlists/usuarios_comuns.txt -P wordlists/senhas_teste.txt -M ftp
