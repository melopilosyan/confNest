command which -s gnome-extensions pipx || sudo apt install -y gnome-shell-extension-manager pipx
command which -s gext || pipx install gnome-extensions-cli --system-site-packages

# Enable user extensions
gsettings set org.gnome.shell disable-user-extensions false

# Turn off default Ubuntu extensions
gnome-extensions disable ubuntu-appindicators@ubuntu.com
gnome-extensions disable web-search-provider@ubuntu.com
gnome-extensions disable snapd-prompting@canonical.com
gnome-extensions disable snapd-search-provider@canonical.com
gnome-extensions disable ding@rastersoft.com

# Pause to assure user is ready to accept confirmations
[[ -z $GEXT_TESTING ]] &&
  gum confirm "To install Gnome extensions, you need to accept confirmations." --affirmative "OK" --negative ""

readarray -t exts < <(gnome-extensions list)
installed_exts=" ${exts[*]} " # Space surrounded extension names

install_if_missing() {
  local ext="$1" schema="$2"
  [[ "$installed_exts" == *" $ext "* ]] && return

  gext install "$ext"
  [[ -z $schema ]] && return

  sudo cp ~/.local/share/gnome-shell/extensions/"$ext"/schemas/org.gnome.shell.extensions."$schema".gschema.xml \
    /usr/share/glib-2.0/schemas/
  compile_schemas=1
}

# Install new extensions
install_if_missing tactile@lundal.io tactile
install_if_missing just-perfection-desktop@just-perfection just-perfection
install_if_missing blur-my-shell@aunetx blur-my-shell
install_if_missing emoji-copy@felipeftn
install_if_missing Vitals@CoreCoding.com vitals

# Compile gsettings schemas in order to be able to set them
[[ -n $compile_schemas ]] && sudo glib-compile-schemas /usr/share/glib-2.0/schemas/
unset compile_schemas

# Configure Tactile
gsettings set org.gnome.shell.extensions.tactile col-0 1
gsettings set org.gnome.shell.extensions.tactile col-1 2
gsettings set org.gnome.shell.extensions.tactile col-2 1
gsettings set org.gnome.shell.extensions.tactile col-3 0
gsettings set org.gnome.shell.extensions.tactile row-0 1
gsettings set org.gnome.shell.extensions.tactile row-1 6
gsettings set org.gnome.shell.extensions.tactile row-2 1
gsettings set org.gnome.shell.extensions.tactile layout-2-col-1 10
gsettings set org.gnome.shell.extensions.tactile layout-2-col-3 0
gsettings set org.gnome.shell.extensions.tactile layout-2-row-1 14
gsettings set org.gnome.shell.extensions.tactile layout-3-col-0 2
gsettings set org.gnome.shell.extensions.tactile layout-3-col-1 3
gsettings set org.gnome.shell.extensions.tactile layout-3-col-2 2
gsettings set org.gnome.shell.extensions.tactile layout-3-col-3 0
gsettings set org.gnome.shell.extensions.tactile layout-3-row-0 2
gsettings set org.gnome.shell.extensions.tactile layout-3-row-1 6
gsettings set org.gnome.shell.extensions.tactile layout-3-row-2 2
gsettings set org.gnome.shell.extensions.tactile layout-4-row-1 14
gsettings set org.gnome.shell.extensions.tactile gap-size 12

# Configure Just Perfection
gsettings set org.gnome.shell.extensions.just-perfection animation 0
gsettings set org.gnome.shell.extensions.just-perfection dash-app-running true
gsettings set org.gnome.shell.extensions.just-perfection workspace true
gsettings set org.gnome.shell.extensions.just-perfection workspace-popup false

# Configure Blur My Shell
gsettings set org.gnome.shell.extensions.blur-my-shell.appfolder blur false
gsettings set org.gnome.shell.extensions.blur-my-shell.lockscreen blur false
gsettings set org.gnome.shell.extensions.blur-my-shell.screenshot blur false
gsettings set org.gnome.shell.extensions.blur-my-shell.window-list blur false
gsettings set org.gnome.shell.extensions.blur-my-shell.applications blur false
gsettings set org.gnome.shell.extensions.blur-my-shell.overview blur true
gsettings set org.gnome.shell.extensions.blur-my-shell.overview style-components 0
gsettings set org.gnome.shell.extensions.blur-my-shell.overview pipeline 'pipeline_default'
gsettings set org.gnome.shell.extensions.blur-my-shell.panel blur true
gsettings set org.gnome.shell.extensions.blur-my-shell.panel style-panel 0
gsettings set org.gnome.shell.extensions.blur-my-shell.panel static-blur true
gsettings set org.gnome.shell.extensions.blur-my-shell.panel unblur-in-overview true
gsettings set org.gnome.shell.extensions.blur-my-shell.panel override-background true
gsettings set org.gnome.shell.extensions.blur-my-shell.panel pipeline 'pipeline_default'
gsettings set org.gnome.shell.extensions.blur-my-shell.dash-to-dock blur true
gsettings set org.gnome.shell.extensions.blur-my-shell.dash-to-dock static-blur true
gsettings set org.gnome.shell.extensions.blur-my-shell.dash-to-dock style-dash-to-dock 0
gsettings set org.gnome.shell.extensions.blur-my-shell.dash-to-dock unblur-in-overview true
gsettings set org.gnome.shell.extensions.blur-my-shell.dash-to-dock pipeline 'pipeline_default'
gsettings set org.gnome.shell.extensions.blur-my-shell pipelines "{
'pipeline_default': {'name': <'Default'>, 'effects': <[
  <{'type': <'dual_kawase_blur'>, 'id': <'effect_11'>, 'params': <{
    'unscaled_radius': <30>, 'brightness': <0.85>}>}>,
  <{'type': <'luminosity'>, 'id': <'effect_12'>, 'params': <{
    'brightness_shift': <0>, 'brightness_multiplicator': <1>, 'contrast': <0.9>,
    'contrast_center': <0.5>, 'saturation_multiplicator': <1.1>}>}>
]>},
'pipeline_liquid_glass': {'name': <'Liquid Glass'>, 'effects': <[
  <{'type': <'luminosity'>, 'id': <'effect_21'>, 'params': <{'saturation_multiplicator': <1.1>}>}>,
  <{'type': <'refraction'>, 'id': <'effect_22'>, 'params': <{'tint': <0>}>}>,
  <{'type': <'noise'>, 'id': <'effect_23'>, 'params': <{'noise': <0.1>}>}>
]>},
'pipeline_vapor_glass': {'name': <'Vapor Glass'>, 'effects': <[
  <{'type': <'luminosity'>, 'id': <'effect_31'>, 'params': <{'saturation_multiplicator': <1.1>}>}>,
  <{'type': <'wave'>, 'id': <'effect_32'>, 'params': <@a{sv} {}>}>,
  <{'type': <'refraction'>, 'id': <'effect_33'>, 'params': <{'tint': <0>}>}>,
  <{'type': <'noise'>, 'id': <'effect_34'>, 'params': <{'noise': <0.1>}>}>
]>},
'pipeline_classic_light_background': {'name': <'Classic Light Background'>, 'effects': <[
  <{'type': <'dual_kawase_blur'>, 'id': <'effect_41'>, 'params': <{
    'unscaled_radius': <30>, 'brightness': <0.5>}>}>,
  <{'type': <'color'>, 'id': <'effect_42'>, 'params': <{
    'color': <(1.0, 1.0, 1.0, 0.25)>, 'blend_mode': <17>}>}>
]>},
'pipeline_classic_dark_background': {'name': <'Classic Dark Background'>, 'effects': <[
  <{'type': <'dual_kawase_blur'>, 'id': <'effect_51'>, 'params': <{
    'unscaled_radius': <30>, 'brightness': <0.5>}>}>,
  <{'type': <'color'>, 'id': <'effect_52'>, 'params': <{
    'color': <(0.4, 0.4, 0.4, 0.3)>, 'blend_mode': <17>}>}>
]>},
'pipeline_popups': {'name': <'Popups'>, 'effects': <[
  <{'type': <'wave'>, 'id': <'effect_61'>, 'params': <{
    'frequency': <36>, 'octaves': <1>, 'vapor_octaves': <2>, 'vapor_speed': <1.03>, 'grain': <30>,
    'brightness': <1.1>, 'dispersion': <20>, 'flow_speed_factor': <0.35>}>}>,
  <{'type': <'refraction'>, 'id': <'effect_62'>, 'params': <{
    'tint': <0.15>, 'tint_color': <(0.141176, 0.156863, 0.231373, 1.0)>}>}>
]>}}"

# Configure Vitals
gsettings set org.gnome.shell.extensions.vitals alphabetize true
gsettings set org.gnome.shell.extensions.vitals battery-slot 0
gsettings set org.gnome.shell.extensions.vitals fixed-widths true
gsettings set org.gnome.shell.extensions.vitals hide-icons true
gsettings set org.gnome.shell.extensions.vitals hide-zeros false
gsettings set org.gnome.shell.extensions.vitals hot-sensors "[
  '__network-rx_max__', '__network-tx_max__', '_processor_usage_', '_memory_free_',
  '_battery_time_left_'
]"
gsettings set org.gnome.shell.extensions.vitals icon-style 0
gsettings set org.gnome.shell.extensions.vitals include-public-ip true
gsettings set org.gnome.shell.extensions.vitals include-static-gpu-info false
gsettings set org.gnome.shell.extensions.vitals include-static-info false
gsettings set org.gnome.shell.extensions.vitals memory-measurement 1
gsettings set org.gnome.shell.extensions.vitals menu-centered true
gsettings set org.gnome.shell.extensions.vitals monitor-cmd 'gnome-system-monitor'
gsettings set org.gnome.shell.extensions.vitals network-speed-format 0
gsettings set org.gnome.shell.extensions.vitals position-in-panel 2
gsettings set org.gnome.shell.extensions.vitals show-battery true
gsettings set org.gnome.shell.extensions.vitals show-fan false
gsettings set org.gnome.shell.extensions.vitals show-gpu false
gsettings set org.gnome.shell.extensions.vitals show-memory true
gsettings set org.gnome.shell.extensions.vitals show-network true
gsettings set org.gnome.shell.extensions.vitals show-processor true
gsettings set org.gnome.shell.extensions.vitals show-storage false
gsettings set org.gnome.shell.extensions.vitals show-system false
gsettings set org.gnome.shell.extensions.vitals show-temperature false
gsettings set org.gnome.shell.extensions.vitals show-voltage false
gsettings set org.gnome.shell.extensions.vitals storage-measurement 1
gsettings set org.gnome.shell.extensions.vitals storage-path '/'
gsettings set org.gnome.shell.extensions.vitals unit 0
gsettings set org.gnome.shell.extensions.vitals update-time 3
gsettings set org.gnome.shell.extensions.vitals use-higher-precision false
