sudo snap install ubuntu-frame
sudo snap install ubuntu-frame-osk
sudo snap set ubuntu-frame config="cursor=null"
sudo snap set ubuntu-frame daemon=true
sudo snap install chromium
sudo snap set chromium url=http://localhost:8123
sudo snap set chromium daemon=true
sudo snap connect chromium:wayland