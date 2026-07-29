output "cluster_id" {
  value = aws_ecs_cluster.this.id
}

output "cluster_name" {
  value = aws_ecs_cluster.this.name
}
output "execution_role_arn" {
  value = aws_iam_role.ecs_execution_role.arn
}

output "log_group_name" {
  value = aws_cloudwatch_log_group.ecs_logs.name
}
output "task_definition_arn" {
  value = aws_ecs_task_definition.app.arn
}