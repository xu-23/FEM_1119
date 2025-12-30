%{
  Copyright (c) 2025, 袁子峰 (*#)，助理教授，特聘研究员
    * 北京大学 应用物理技术与研究中心，高能量密度物理教育部重点实验室；
      北京大学 力学与工程科学学院 科学计算与智能工程系；
      北京大学 湍流与复杂系统国家重点实验室；
      北京大学 工业软件研究中心。
    # 北京大学 南昌创新研究院。

  MatLab环境有限元开发工具集（MESFE MatLite）。All rights reserved.
  
  文件名    ：FParser.m
  摘要      ：一个轻量化的文本解析类。
  
  版本      ：0.0，开发版本
  替换      ：N/A
  日期      ：2025年10月29日
  作者      ：袁子峰
%}

%% 定义一个几何节点

classdef FParser < handle & matlab.mixin.Copyable
  
  properties
    % 文件路径
    fpath (1,1) string = "Undefined Path"

    % 分隔得到的字符串数组
    arg (:,1) string = []
    
    % 当前指针
    ptr (1,1) int32 = 0;
  end
  
  properties (Dependent)
    narg            % 字符串数组大小
  end
  
  methods
    % constructor
    function obj = FParser()
      
    end

    % 解析纯文本文件，并存储文件内容
    obj = parse_txt_file(obj, fpath);

    function obj = reset_pointer(obj)
      obj.ptr = 1;
    end

    function obj = addup_pointer(obj)
      obj.ptr = obj.ptr + 1;
    end

    function arg = load_current_arg(obj)
      if obj.ptr <= 0 || obj.ptr > obj.narg
        arg = "";
      else
        arg = obj.arg(obj.ptr,1);
      end
    end
    
    function flg = is_match_keyword(obj, kword)
      if obj.load_current_arg() == kword 
        obj.addup_pointer();
        flg = 1;
      else
        flg = 0;
      end
    end
    
    function arg = get_real(obj)
      arg = str2double(obj.load_current_arg());

      if ~isnan(arg) 
        obj.addup_pointer();
      end
    end

    function arg = get_int(obj)
      arg = str2double(obj.load_current_arg());

      if ~isnan(arg) 
        arg = int32(arg);
        obj.addup_pointer();
      end
    end
    
    function arg = get_string(obj)
      if obj.ptr <= 0 || obj.ptr > obj.narg
        arg = "";
      else
        arg = obj.arg(obj.ptr,1);
        obj.addup_pointer();
      end
    end
    
    function flg = is_number(obj)
      flg = isnan(str2double(obj.load_current_arg()));
    end
    
  end
  
  methods
    
    function narg = get.narg(obj)
      narg = size(obj.arg,1);
    end
    
  end

end