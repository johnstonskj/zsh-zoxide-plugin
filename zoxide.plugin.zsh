# -*- mode: sh; eval: (sh-set-shell "zsh") -*-
#
# @name: zoxide
# @brief: Initialize `zoxide` shell integration.
# @repository: https://github.com/johnstonskj/zsh-zoxide-plugin
# @version: 0.1.1
# @license: MIT AND Apache-2.0
#
# ### Public Variables
#
# * `_ZO_DATA_DIR`; set to `${XDG_DATA_HOME}/zoxide`.
#

zplugins_declare_plugin_dependencies zoxide xdg

typeset -g _ZO_DATA_DIR

zoxide_plugin_init() {
    builtin emulate -L zsh

    zplugins_envvar_save zoxide _ZO_DATA_DIR
    typeset -g _ZO_DATA_DIR="$(xdg_data_for zoxide create)"

    zplugins_define_alias zoxide cd 'z'

    zplugins_register_deferred_eval zoxide '$(zoxide init zsh)'
}

# @internal
zoxide_plugin_unload() {
    builtin emulate -L zsh

    zplugins_envvar_restore zoxide _ZO_DATA_DIR
}
