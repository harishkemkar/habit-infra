resource "aws_lb_listener_rule" "api" {

  listener_arn = aws_lb_listener.http.arn

  priority = 100

  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.habit_api_tg.arn
  }

  condition {
    path_pattern {
      values = [
        "/api/*",
        "/docs",
        "/openapi.json"
      ]
    }
  }
}