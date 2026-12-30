#!/usr/bin/env bash
set -euo pipefail

VPC_ID="${1:?Usage: $0 <vpc-id>}"
REGION="${AWS_REGION:-us-east-1}"

echo "=== VPC Summary ==="
aws ec2 describe-vpcs \
  --region "$REGION" \
  --vpc-ids "$VPC_ID" \
  --query 'Vpcs[].{VpcId:VpcId,Cidr:CidrBlock,State:State}' \
  --output table

echo "=== Route Tables ==="
aws ec2 describe-route-tables \
  --region "$REGION" \
  --filters "Name=vpc-id,Values=$VPC_ID" \
  --query 'RouteTables[].{RouteTableId:RouteTableId,Routes:Routes[].{Dst:DestinationCidrBlock,Gateway:GatewayId,Nat:NatGatewayId,State:State}}' \
  --output table

echo "=== Network ACLs ==="
aws ec2 describe-network-acls \
  --region "$REGION" \
  --filters "Name=vpc-id,Values=$VPC_ID" \
  --query 'NetworkAcls[].{NaclId:NetworkAclId,Default:IsDefault,Entries:Entries[].{Rule:RuleNumber,Protocol:Protocol,Egress:Egress,Action:RuleAction,PortRange:PortRange}}' \
  --output table

echo "=== Security Groups ==="
aws ec2 describe-security-groups \
  --region "$REGION" \
  --filters "Name=vpc-id,Values=$VPC_ID" \
  --query 'SecurityGroups[].{GroupId:GroupId,Name:GroupName}' \
  --output table