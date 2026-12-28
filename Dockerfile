FROM maptiler/tileserver-gl:v5.8.0

# The hosts that links in responses can point to. Set here because
# tileserver-gl 5.8.0 ignores "allowedHosts" in config.json
ENV TILESERVER_GL_ALLOWED_HOSTS=tileserver.prod.digitalearthpacific.io,tileserver.staging.digitalearthpacific.io,localhost

ADD config.json buildings_style.json /data/
