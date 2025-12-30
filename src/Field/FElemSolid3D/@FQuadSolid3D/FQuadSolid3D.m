%{
  Copyright (c) 2025, 袁子峰 (*#)，助理教授，特聘研究员
    * 北京大学 应用物理技术与研究中心，高能量密度物理教育部重点实验室；
      北京大学 力学与工程科学学院 科学计算与智能工程系；
      北京大学 湍流与复杂系统国家重点实验室；
      北京大学 工业软件研究中心。
    # 北京大学 南昌创新研究院。

  MatLab环境有限元开发工具集（MESFE MatLite）。All rights reserved.
  
  文件名    ：FQuadSolid3D.m
  摘要      ：适用于 三维应力分析实体单元的 积分点。
  
  版本      ：0.0，开发版本
  替换      ：N/A
  日期      ：2025年11月5日
  作者      ：袁子峰
%}

classdef FQuadSolid3D < handle & matlab.mixin.Copyable
  % 适用于 三维应力分析实体单元的 积分点
  
  properties
    % 积分点编号
    idx     (1,1) int32

    % 等参坐标
    ipara   (3,1) double

    % 积分点权重
    wt      (1,1) double
    
    % d(N)/d(xi,eta,zeta)
    dNdxi   (:,3) double

    % Jacobian
    jac     (3,3) double

    % inverse of Jacobian
    ijac    (3,3) double

    % Jacobian 行列式
    djac    (1,1) double
    
    % d(N)/d(x,y,z)
    dNdx    (:,3) double

    % B 矩阵
    B       (6,:) double
    
    % 应变 与 应力
    strain  (6,1) double
    stress  (6,1) double
  end
  
  properties (Dependent)
    % number of element nodes
    nen     (1,1) double
    
    % number of element degrees-of-freedom
    nedof   (1,1) double

    % Jacobian 矩阵的行列式 * 积分点权重
    jw      (1,1) double
  end
  
  methods
    function obj = FQuadSolid3D()
      
    end
    
    obj = resize_me(obj, nen);
    obj = build_me(obj);
    
    K = estiff(obj, modl);
    
  end

  methods
    function nen = get.nen(obj)
      nen = size(obj.dNdxi,1);
    end
    function nedof = get.nedof(obj)
      nedof = obj.nen * 3;
    end
    function jw = get.jw(obj)
      jw = obj.wt * obj.djac;
    end

  end

end
