%{
  Copyright (c) 2025, 袁子峰 (*#)，助理教授，特聘研究员
    * 北京大学 应用物理技术与研究中心，高能量密度物理教育部重点实验室；
      北京大学 力学与工程科学学院 科学计算与智能工程系；
      北京大学 湍流与复杂系统国家重点实验室；
      北京大学 工业软件研究中心。
    # 北京大学 南昌创新研究院。

  MatLab环境有限元开发工具集（MESFE MatLite）。All rights reserved.
  
  文件名    ：FElemSolid3DHex8.m
  摘要      ：适用于三维空间应力分析的 8节点六面体 实体单元。
  
  版本      ：0.0，开发版本
  替换      ：N/A
  日期      ：2025年11月12日
  作者      ：袁子峰
%}

classdef FElemSolid3DHex8 < handle
  % 8-node hexahedron element for 3D mechanical problem

  properties
    
  end

  properties (Constant)
    nen = 8;
  end

  methods
    function obj = FElemSolid3DHex8()
      
    end
    
  end

  methods (Static)
    N = N(ipara);

    dNdxi = dNdxi(ipara);    
    
  end
  
end