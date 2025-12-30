%{
  Copyright (c) 2025, 袁子峰 (*#)，助理教授，特聘研究员
    * 北京大学 应用物理技术与研究中心，高能量密度物理教育部重点实验室；
      北京大学 力学与工程科学学院 科学计算与智能工程系；
      北京大学 湍流与复杂系统国家重点实验室；
      北京大学 工业软件研究中心。
    # 北京大学 南昌创新研究院。

  MatLab环境有限元开发工具集（MESFE MatLite）。All rights reserved.
  
  文件名    ：SysSolver.m
  摘要      ：面向有限元问题的稀疏线性方程组求解器。
  
  版本      ：0.0，开发版本
  替换      ：N/A
  日期      ：2025年11月12日
  作者      ：袁子峰
%}

classdef SysSolver < handle & matlab.mixin.Copyable
  % Field Node class

  properties
    Kuu
    Kuc
    Kcu
    Kcc

    fu

    dc
    du

    neqn  (1,1) int32 {mustBeNonnegative} = 0;
    nfix  (1,1) int32 {mustBeNonnegative} = 0;

  end
  
  methods
    function obj = SysSolver()      
      
    end

    obj = initial_Ks(obj);

    obj = fill_estiff(obj, estiff,edof_tag);
    
  end

  

end