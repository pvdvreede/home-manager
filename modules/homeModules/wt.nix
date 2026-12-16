{...}: {
  flake.homeModules.wt = {pkgs, ...}: {
    programs.worktrunk = {
      enable = true;
      settings = {
        skip-shell-integration-prompt = true;
        worktree-path = "~/worktrees/{{ repo }}/{{ branch | sanitize }}";
      };
    };

    programs.fish.functions.wa = {
      description = "Create a worktree with a random name and start an AI agent in it";
      body = ''
        if not git rev-parse --is-inside-work-tree >/dev/null 2>&1
          echo "wa: not in a git repo" >&2
          return 1
        end
        set -l adj swift quiet brave calm bold lucky misty sunny witty eager
        set -l noun otter falcon maple comet river cedar lynx ember pebble heron
        set -l name (random choice $adj)-(random choice $noun)-(random 100 999)
        set -l agent (set -q WA_AGENT; and echo $WA_AGENT; or echo pi)
        set -l base (git symbolic-ref --quiet --short refs/remotes/origin/HEAD 2>/dev/null; or echo origin/main)
        set -l branch (string replace -r '^origin/' "" $base)
        git fetch --quiet origin $branch; or begin
          echo "wa: git fetch origin $branch failed" >&2
          return 1
        end
        if test (count $argv) -gt 0
          wt switch --create $name --base origin/$branch -x $agent -- $argv
        else
          wt switch --create $name --base origin/$branch -x $agent
        end
      '';
    };

    programs.fish.functions.wclean = {
      description = "Remove all worktrees of the current repo that have no pending changes";
      body = ''
        if not git rev-parse --is-inside-work-tree >/dev/null 2>&1
          echo "wclean: not in a git repo" >&2
          return 1
        end
        set -l main (git worktree list --porcelain | string replace -rf '^worktree ' "" | head -n 1)
        set -l current (git rev-parse --show-toplevel)
        set -l removed 0
        for wt_path in (git worktree list --porcelain | string replace -rf '^worktree ' "")
          if test "$wt_path" = "$main"; or test "$wt_path" = "$current"
            continue
          end
          if not test -d "$wt_path"
            continue
          end
          if test -n "$(git -C $wt_path status --porcelain 2>/dev/null)"
            echo "keep:   $wt_path (pending changes)"
            continue
          end
          if git worktree remove "$wt_path"
            echo "remove: $wt_path"
            set removed (math $removed + 1)
          end
        end
        git worktree prune
        echo "wclean: removed $removed worktree(s)"
      '';
    };
  };
}
