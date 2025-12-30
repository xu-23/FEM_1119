%{
  Copyright (c) 2025, 袁子峰 (*#)，助理教授，特聘研究员
    * 北京大学 应用物理技术与研究中心，高能量密度物理教育部重点实验室；
      北京大学 力学与工程科学学院 科学计算与智能工程系；
      北京大学 湍流与复杂系统国家重点实验室；
      北京大学 工业软件研究中心。
    # 北京大学 南昌创新研究院。

  MatLab环境有限元开发工具集（MESFE MatLite）。All rights reserved.
  
  文件名    ：Material.m
  摘要      ：本构模型类。
  
  版本      ：0.0，开发版本
  替换      ：N/A
  日期      ：2025年11月5日
  作者      ：袁子峰
%}

classdef Material < handle & matlab.mixin.Copyable
  
  properties
    % 材料名称
    name    (1,1) string  = "Undefined Name";

    % 材料类型
    mtype   (1,1) int32

    % 材料参数
    mprops  (1,:) double
    
  end

  properties (Constant)
    ElasIsotr = 1;

  end

  methods
    function obj = Material()
      
    end

    obj = build_as_ElasIsotr(obj);

    modl = ElasIsotr_modl(obj);

  end
end