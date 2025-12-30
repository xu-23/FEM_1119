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

function obj = parse_txt_file(obj, fpath)

  arguments
    obj     FParser
    fpath   string
  end

  % 入口检查: 确认文件是否存在
  if ~exist(fpath,"file") 
    error("Cannot open file @ %s", fpath);
  end 

  obj.fpath = fpath;

  % 清空当前的字符串数组
  obj.arg = [];

  % 采用 MATLAB 内置的 readlines 函数，将纯文本文件读入到字符串数组
  fuls = readlines(fpath);

  % 按行处理
  for i = 1 : size(fuls,1)
    % 将 % 当成注释符号, 不用处理 % 后的信息
    parts = split(fuls(i,1), '%');
    fuls(i,1) = strtrim(parts(1));

    % 跳过空行
    if strlength(fuls(i,1)) == 0 
      continue
    end

    % 按照分隔符 , 进行分隔，并去除多余的空格
    parts = split(fuls(i,1), ',');
    for j = 1 : size(parts,1)
      parts(j,1) = strtrim(parts(j,1));

      if startsWith(parts(j,1), '"') && endsWith(parts(j,1), '"')
        parts(j,1) = extractBetween(parts(j,1), 2, strlength(parts(j,1)) - 1);
      end
    end
    
    % 采用字符串数组合并的方式存储关键词字符串数组
    obj.arg = [obj.arg; parts];
    
  end

end
