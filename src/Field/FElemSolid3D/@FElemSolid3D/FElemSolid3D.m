%{
  Copyright (c) 2025, 袁子峰 (*#)，助理教授，特聘研究员
    * 北京大学 应用物理技术与研究中心，高能量密度物理教育部重点实验室；
      北京大学 力学与工程科学学院 科学计算与智能工程系；
      北京大学 湍流与复杂系统国家重点实验室；
      北京大学 工业软件研究中心。
    # 北京大学 南昌创新研究院。

  MatLab环境有限元开发工具集（MESFE MatLite）。All rights reserved.
  
  文件名    ：FElemSolid3D.m
  摘要      ：适用于三维空间应力分析的实体单元。
  
  版本      ：0.0，开发版本
  替换      ：N/A
  日期      ：2025年11月5日
  作者      ：袁子峰
%}

classdef FElemSolid3D < handle & matlab.mixin.Copyable
  % Solid 3D base class

  properties
    % 关联的几何单元, 单元维度必须为 3
    ge      (1,1) Elem
    
    % 场节点
    efn     (1,:) FNode
    
    % 关联的材料模型
    matl    (1,1) Material
    
    % 积分点
    pt      (1,:) FQuadSolid3D

    % 单元平均的应力和应变
    strain  (6,1) double
    stress  (6,1) double
  end
  
  properties (Dependent)
    % number of element nodes
    nen

    % number of element degrees-of-freedom
    nedof

    % number of element quadrature points
    nept
  end
  
  methods
    function obj = FElemSolid3D()
      
    end

    obj = build_as_TET4_Hammer1pt(obj, ge, gn2fn,fn);
    obj = build_as_HEX8_Gauss2x2x2(obj, ge, gn2fn,fn);

    Ke = estiff(obj);
    etags = edof_tags(obj);
    efv = elem_field_variable(obj);
    
  end
  
  methods
    function nen = get.nen(obj)
      nen = size(obj.efn,2);
    end
    
    function nedof = get.nedof(obj)
      nedof = obj.nen * 3;
    end

    function nept = get.nept(obj)
      nept = size(obj.pt,2);
    end
    
  end

end