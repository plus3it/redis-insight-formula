redis-insight:
  lookup:
    {%- if grains.os_family == "RedHat" %}
    pkg:
      name: redisinsight
      download_uri: ''
      download_sig: ''
    {%- endif %}
