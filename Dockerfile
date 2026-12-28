FROM maptiler/tileserver-gl:v5.8.0

# The hosts that links in responses can point to. Set here because
# tileserver-gl 5.8.0 ignores "allowedHosts" in config.json
ENV TILESERVER_GL_ALLOWED_HOSTS=tileserver.prod.digitalearthpacific.io,tileserver.staging.digitalearthpacific.io,localhost

# Styles made with each coastlines release. Downloaded here, not at startup,
# because tileserver-gl carries on without any style it can't fetch. Keep the
# version the same as the coastlines tiles in config.json
ADD --chmod=644 https://dep-public-data.s3.us-west-2.amazonaws.com/dep_ls_coastlines/dep_ls_coastlines_0.9.1_style.json /data/coastlines_style.json
ADD --chmod=644 https://dep-public-data.s3.us-west-2.amazonaws.com/dep_ls_coastlines/dep_ls_coastlines_0.9.1_rates_of_change_style.json /data/coastlines_rates_of_change_style.json
ADD --chmod=644 https://dep-public-data.s3.us-west-2.amazonaws.com/dep_ls_coastlines/dep_ls_coastlines_0.9.1_shorelines_annual_style.json /data/coastlines_shorelines_annual_style.json

ADD config.json buildings_style.json /data/
