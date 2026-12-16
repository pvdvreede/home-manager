{...}: {
  flake.homeModules.ghostty = {...}: {
    programs.ghostty = {
      enable = true;
      package = null;
      settings = {
        auto-update = "off";
        scrollbar = "never";
        macos-titlebar-style = "tabs";
        font-size = 16;
        window-padding-x = 5;
        window-padding-y = 5;
        keybind = [
          "ctrl+space>c=new_tab"
          "ctrl+space>n=next_tab"
          "ctrl+space>p=previous_tab"
          "ctrl+space>digit_1=goto_tab:1"
          "ctrl+space>digit_2=goto_tab:2"
          "ctrl+space>digit_3=goto_tab:3"
          "ctrl+space>digit_4=goto_tab:4"
          "ctrl+space>digit_5=goto_tab:5"
          "ctrl+space>digit_6=goto_tab:6"
          "ctrl+space>digit_7=goto_tab:7"
          "ctrl+space>digit_8=goto_tab:8"
          "ctrl+space>digit_9=goto_tab:9"
          "ctrl+space>shift+digit_7=close_tab"
          "ctrl+space>v=new_split:right"
          "ctrl+space>s=new_split:down"
          "ctrl+space>h=goto_split:left"
          "ctrl+space>j=goto_split:down"
          "ctrl+space>k=goto_split:up"
          "ctrl+space>l=goto_split:right"
          "ctrl+space>o=goto_split:next"
          "ctrl+space>z=toggle_split_zoom"
          "ctrl+space>x=close_surface"
          "ctrl+space>t=activate_key_table:scroll"
          "scroll/"
          "scroll/j=scroll_page_lines:1"
          "scroll/k=scroll_page_lines:-1"
          "scroll/d=scroll_page_fractional:0.5"
          "scroll/u=scroll_page_fractional:-0.5"
          "scroll/f=scroll_page_down"
          "scroll/b=scroll_page_up"
          "scroll/g=scroll_to_top"
          "scroll/shift+g=scroll_to_bottom"
          "scroll/n=jump_to_prompt:1"
          "scroll/p=jump_to_prompt:-1"
          "scroll/slash=start_search"
          "scroll/escape=deactivate_key_table"
          "scroll/q=deactivate_key_table"
          "scroll/i=deactivate_key_table"
          "scroll/catch_all=ignore"
        ];
      };
    };
  };
}
