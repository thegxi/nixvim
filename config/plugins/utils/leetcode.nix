{
  lib,
  ...
}: {
  plugins.leetcode = {
    enable = true;
    # 通过 :Leet 命令懒加载，不用时不占用启动时间
    lazyLoad = {
      enable = true;
      settings = {
        cmd = ["Leet"];
      };
    };

    settings = {
      arg = "leetcode.nvim";
      # 刷题语言，可选: python / cpp / java / rust / kotlin / typescript ...
      # 注意: cpp 需要 clang/cmake, java 需要 maven, rust 需要 cargo 等工具链
      lang = "python";

      # 力扣中国区 (leetcode.cn)，带题目翻译
      # 如果使用国际版 leetcode.com (GitHub 登录)，请改为 enabled = false
      cn = {
        enabled = true;
        translator = true;
        translate_problems = true;
      };

      # 题目与提交缓存存储位置 (登录信息也保存在 cache 中)
      storage = {
        home = lib.nixvim.mkRaw "vim.fn.stdpath('data') .. '/leetcode'";
        cache = lib.nixvim.mkRaw "vim.fn.stdpath('cache') .. '/leetcode'";
      };

      # 题目列表缓存 7 天
      cache = {
        update_interval = 60 * 60 * 24 * 7;
      };

      # 题目描述窗口
      description = {
        position = "left";
        width = "40%";
        show_stats = true;
      };

      # 运行代码时自动打开控制台
      console = {
        open_on_runcode = true;
      };

      # 题目图片需要 image.nvim 支持，这里保持关闭
      image_support = false;

      logging = true;
    };
  };

  keymaps = [
    {
      key = "<leader>l";
      action = "<cmd>Leet<cr>";
      options = {
        desc = "打开 LeetCode 面板";
      };
    }
  ];
}
