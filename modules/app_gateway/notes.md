
frontend_ip_configuration
  Where users connect from the internet.

frontend_port
  Port users hit, such as 80 or 443.

http_listener
  Combines frontend IP + frontend port + protocol + optional hostname.

backend_address_pool
  Where your VM private IPs go.

backend_http_settings
  How App Gateway talks to the VMs, such as HTTP on port 80.

probe
  How App Gateway checks whether VMs are healthy.

request_routing_rule
  Connects listener → backend pool → backend HTTP settings.