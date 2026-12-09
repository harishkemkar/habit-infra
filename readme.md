Habit Tracker Infrastructure
Overview

This repository contains the infrastructure layer for the Habit Tracker application.

The infrastructure is provisioned using Terraform and deployed on AWS. The repository follows Infrastructure as Code (IaC) principles and provides a reusable, modular foundation for deploying a cloud-native habit tracking platform.

The Habit Tracker application consists of:

React Frontend
FastAPI Backend
DynamoDB Database
ECS Fargate Runtime
Application Load Balancer
CI/CD using GitHub Actions

This repository is responsible only for infrastructure provisioning. Application deployment resources such as ECS task definitions and ECS services are maintained separately.

High-Level Architecture
Browser
    │
    ▼
Application Load Balancer
    │
 ┌──┴─────────────┐
 │                │
 ▼                ▼
React UI      FastAPI API
(ECS)         (ECS)
 │                │
 └──────┬─────────┘
        ▼
    DynamoDB

Infrastructure Architecture
AWS Account
│
├── VPC
│   ├── Public Subnets
│   ├── Private Subnets
│   ├── Internet Gateway
│   └── NAT Gateway
│
├── Application Load Balancer
│   ├── HTTP Listener
│   ├── API Target Group
│   └── UI Target Group
│
├── ECS Fargate
│   ├── ECS Cluster
│   ├── API Service
│   └── UI Service
│
├── ECR
│   ├── habit-api-repo
│   └── habit-ui-repo
│
├── DynamoDB
│   ├── habit-habits
│   └── habit-completions
│
├── IAM
│   ├── ECS Execution Role
│   └── ECS Task Role
│
└── CloudWatch
    └── Application Logs

Repository Structure
habit-infra/

├── modules/
│   ├── networking/
│   ├── security/
│   ├── alb/
│   ├── ecs/
│   ├── dynamodb/
│   └── iam/
│
├── main.tf
├── provider.tf
├── variables.tf
├── outputs.tf
└── versions.tf

Infrastructure Modules
Networking Module

Responsible for creating:

VPC
Public Subnets
Private Subnets
Internet Gateway
NAT Gateway
Route Tables
Route Associations


Purpose:

Provide network isolation and support private ECS workloads.

Resources provisioned:

AWS VPC
AWS Subnets
AWS Internet Gateway
AWS NAT Gateway
AWS Route Tables

Security Module

Responsible for:

Security Groups
Ingress Rules
Egress Rules


Security Groups control communication between:

Internet
↓
Application Load Balancer
↓
ECS Fargate Tasks

Application Load Balancer Module

Responsible for:

Application Load Balancer

Listeners

Target Groups

Routing Rules


Routing configuration:

/api/*
/docs
/openapi.json
        ↓
    FastAPI

All Other Requests
        ↓
      React UI


Purpose:

Provide a single public entry point into the platform.

ECS Module

Responsible for:

ECS Cluster

ECR Repositories


Repositories:

habit-api-repo

habit-ui-repo


Purpose:

Store application container images and provide runtime infrastructure.

DynamoDB Module
habit-habits

Stores habit definitions.

Example:

{
  "user_id": "harish",
  "habit_id": "reading",
  "title": "Reading",
  "frequency": "daily",
  "status": "active"
}


Purpose:

Track habit metadata.

habit-completions

Stores completion history.

Example:

{
  "habit_id": "reading",
  "completion_date": "2026-12-08"
}


Purpose:

Support:

Completion Tracking
Weekly Progress
Streak Calculations
Activity Heatmaps
Habit Analytics
IAM Module
ECS Execution Role

Used by ECS itself.

Permissions include:

Amazon ECR Image Pull

CloudWatch Log Publishing


Purpose:

Allow ECS to:

Pull Container Images

Send Logs

ECS Task Role

Used by application code.

Permissions include:

DynamoDB GetItem
DynamoDB PutItem
DynamoDB UpdateItem
DynamoDB DeleteItem
DynamoDB Scan
DynamoDB Query


Purpose:

Allow FastAPI applications running inside ECS to access DynamoDB securely.

Infrastructure Outputs

This repository exports outputs consumed by the deployment layer through Terraform Remote State.

Examples:

ecs_cluster_name

api_ecr_repository_url

ui_ecr_repository_url

ecs_execution_role_arn

ecs_task_role_arn

private_subnet_ids

alb_sg_id

habit_api_target_group_arn

habit_ui_target_group_arn

Deployment Strategy

The Habit Tracker infrastructure is intentionally split into two Terraform layers.

Layer 1: Infrastructure

Repository:

habit-infra


Responsible for:

Networking

Security

Load Balancer

ECS Cluster

IAM

DynamoDB

ECR


These resources change infrequently.

Layer 2: Deployment

Repository:

habit-ecs-tasks


Responsible for:

CloudWatch

Task Definitions

ECS Services


These resources change frequently as applications evolve.

CI/CD Integration

Container images are built automatically using GitHub Actions.

API Deployment
Source Code
↓
GitHub Actions
↓
Docker Build
↓
habit-api-repo
↓
ECS Fargate

UI Deployment
Source Code
↓
GitHub Actions
↓
Docker Build
↓
habit-ui-repo
↓
ECS Fargate

Key Design Decisions
Separate Repositories

Two separate ECR repositories were created:

habit-api-repo

habit-ui-repo


Benefits:

Easier deployments
Independent versioning
Simplified troubleshooting
Remote State Architecture

Infrastructure outputs are exposed through Terraform Remote State.

Benefits:

Environment Separation

State Isolation

Safer Deployments

Reduced Coupling

ECS Fargate

ECS Fargate was selected because:

No EC2 Management

Managed Scaling

Simplified Operations

Reduced Infrastructure Overhead

Technology Stack

Infrastructure:

Terraform
HCP Terraform

Cloud:

AWS

Compute:

ECS Fargate

Networking:

VPC
Load Balancer
Security Groups

Container Registry:

Amazon ECR

Database:

DynamoDB

Identity:

IAM

Monitoring:

CloudWatch

CI/CD:

GitHub Actions
Author

Harish Kemkar

Habit Tracker Infrastructure Repository

Cloud-Native Learning Project and Personal Productivity Platform
