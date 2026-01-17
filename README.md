# 🚀 Laboratório Prático: Terraform com AWS

Um projeto hands-on para aprender **Infrastructure as Code (IaC)** usando Terraform para provisionar recursos na AWS.

## 📋 Sobre o Projeto

Este laboratório demonstra como usar Terraform para automatizar a criação e gerenciamento de infraestrutura na AWS, incluindo:

- ✅ Criação de uma **VPC completa** (Virtual Private Cloud)
- ✅ Subnets públicas e privadas em múltiplas zonas de disponibilidade
- ✅ Provisionamento de uma **instância EC2** com Ubuntu
- ✅ Configuração de Internet Gateway, Route Tables e Security Groups
- ✅ Migração de state remoto (HCP Terraform) para state local

## 🏗️ Arquitetura

```
┌─────────────────────────────────────────────┐
│           AWS - Região us-west-2            │
├─────────────────────────────────────────────┤
│                                             │
│  VPC: 10.0.0.0/16                          │
│  ├─ Public Subnet:   10.0.101.0/24          │
│  │  └─ IGW (Internet Gateway)               │
│  │                                          │
│  ├─ Private Subnet A: 10.0.1.0/24           │
│  │  └─ EC2 Instance (App Server)            │
│  │                                          │
│  └─ Private Subnet B: 10.0.2.0/24           │
│                                             │
│  Security Group: Acesso controlado          │
│                                             │
└─────────────────────────────────────────────┘
```

## 📁 Estrutura de Arquivos

```
.
├── main.tf                  # Configuração principal (provider, recursos, módulos)
├── terraform.tf            # Bloco terraform (backend, providers, versões)
├── variables.tf            # Variáveis de entrada (instance_name, instance_type)
├── outputs.tf              # Outputs (outputs do EC2)
├── terraform.tfstate       # Estado local (gerenciado automaticamente)
├── terraform.tfstate.backup # Backup do state anterior
├── .terraform.lock.hcl     # Lock file (rastreia versões dos providers/módulos)
└── README.md              # Este arquivo
```

## 🔧 Configurações Principais

### Providers
- **AWS Provider** (~> 5.92): Suporta toda a configuração necessária para AWS

### Módulos Utilizados
- **terraform-aws-modules/vpc/aws** (v5.19.0): Módulo oficial para criação de VPCs

### Recursos
- **aws_instance**: EC2 instance (t3.small)
- **aws_ami (data source)**: Busca a AMI mais recente do Ubuntu 24.04

### Variáveis
| Variável | Tipo | Padrão | Descrição |
|----------|------|--------|-----------|
| `instance_name` | string | "learn-terraform" | Nome da instância |
| `instance_type` | string | "t3.small" | Tipo de instância (t3.small, t3.medium, etc) |

### Outputs
| Output | Descrição |
|--------|-----------|
| `instance_hostname` | DNS privado da instância EC2 |

## 🚀 Como Usar

### Pré-requisitos
- Terraform >= 1.2.0
- AWS CLI configurada com credenciais válidas
- AWS Account com permissões para criar recursos

### Inicialização
```bash
# Inicializar o diretório do Terraform
terraform init
```

### Planejamento
```bash
# Ver o que será criado
terraform plan
```

### Aplicação
```bash
# Criar os recursos na AWS
terraform apply
```

### Destruição
```bash
# Deletar todos os recursos criados
terraform destroy
```

## 📊 Especificações da Infraestrutura

**VPC:**
- CIDR Block: `10.0.0.0/16`
- DNS Hostnames: Habilitado
- DNS Support: Habilitado

**Subnets Públicas:**
- `10.0.101.0/24` em `us-west-2a`

**Subnets Privadas:**
- `10.0.1.0/24` em `us-west-2a`
- `10.0.2.0/24` em `us-west-2b`

**EC2 Instance:**
- AMI: Ubuntu 24.04 LTS (mais recente)
- Type: `t3.small` (1 vCPU, 2 GiB RAM)
- Region: `us-west-2`
- Subnet: Private (10.0.1.0/24)

## 🔄 Migração de State Remoto para Local

Este projeto foi migrado de **HCP Terraform (Terraform Cloud)** para **state local**. Se você enfrentar o erro:

```
Error: Migrating state from HCP Terraform or Terraform Enterprise to another backend is not yet implemented.
```

Siga estes passos:

1. **Remova configuração remota:**
   ```bash
   rm -f ~/.terraformrc
   ```

2. **Restaure o state do backup:**
   ```bash
   cp terraform.tfstate.backup terraform.tfstate
   ```

3. **Limpe o cache do Terraform:**
   ```bash
   rm -rf .terraform .terraform.lock.hcl
   ```

4. **Reinicialize:**
   ```bash
   terraform init
   ```

## 💡 Conceitos-Chave Aprendidos

✔️ **Infrastructure as Code (IaC)** - Versionar e controlar infraestrutura como código  
✔️ **Modules** - Reutilizar componentes de infraestrutura  
✔️ **State Management** - Rastrear estado dos recursos  
✔️ **Variables & Outputs** - Parametrizar configurações  
✔️ **Data Sources** - Referenciar recursos existentes  
✔️ **Backend Migration** - Migrar entre diferentes backends de state  

## 🔐 Segurança & Best Practices

- ✅ State file local (não expor credenciais em versionamento)
- ✅ Uso de variáveis para valores configuráveis
- ✅ Separação de concerns (main, variables, outputs)
- ✅ Subnets privadas para aplicações sensíveis
- ✅ Security Groups controlados
- ✅ Versões fixas de providers e módulos

## 📚 Próximos Passos

- [ ] Adicionar Auto Scaling Groups
- [ ] Implementar Load Balancer
- [ ] Integrar RDS Database
- [ ] Adicionar CloudWatch Monitoring
- [ ] Implementar CI/CD com Terraform
- [ ] Usar remote backend (S3 + DynamoDB)

## 📖 Referências

- [Terraform Official Docs](https://www.terraform.io/docs)
- [AWS Provider Docs](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [Terraform AWS VPC Module](https://registry.terraform.io/modules/terraform-aws-modules/vpc/aws)
- [HashiCorp Learn - Terraform AWS](https://learn.hashicorp.com/terraform?track=aws)

## 👤 Autor

Laboratório prático de Terraform - AWS

## 📄 License

Este projeto é livre para uso educacional.

---

**Última atualização:** Janeiro 2026  
**Status:** ✅ Funcionando perfeitamente com backend local
