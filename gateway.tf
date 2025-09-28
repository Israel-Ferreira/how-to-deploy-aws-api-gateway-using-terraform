resource "aws_api_gateway_rest_api" "api" {
    name = "proximo-trem-motiva"
    description = "API para consultar o próximo trem da Motiva"
    body = file("${path.module}/openapi/proximo-trem-motiva.yml")
}

resource "aws_api_gateway_deployment" "deployment" {
    depends_on = [aws_api_gateway_rest_api.api]
    rest_api_id = aws_api_gateway_rest_api.api.id
    stage_name  = "v1"

    triggers = {
        redeployment = sha1(file("${path.module}/openapi/proximo-trem-motiva.yml"))
    }

    lifecycle {
        create_before_destroy = true
    }
}
