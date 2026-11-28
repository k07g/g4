# NOTE: dev環境のRDS(PostgreSQL)とDATABASE_URLシークレットはk07g/aws-bootstrapで
# 管理する方針に変更したため、このリポジトリからは削除した。aws-bootstrap側でDBが
# 作成されたら、ECSタスク定義のsecretsにDATABASE_URLを追加し直すこと。

resource "aws_secretsmanager_secret" "cognito_client_secret" {
  name                    = "${var.project_name}/dev/cognito-client-secret"
  recovery_window_in_days = 0

  tags = {
    Project   = var.project_name
    ManagedBy = "terraform"
  }
}

resource "aws_secretsmanager_secret_version" "cognito_client_secret" {
  secret_id     = aws_secretsmanager_secret.cognito_client_secret.id
  secret_string = module.cognito.app_client_secret
}
