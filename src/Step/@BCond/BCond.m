%{
  Copyright (c) 2025, 袁子峰 (*#)，助理教授，特聘研究员
    * 北京大学 应用物理技术与研究中心，高能量密度物理教育部重点实验室；
      北京大学 力学与工程科学学院 科学计算与智能工程系；
      北京大学 湍流与复杂系统国家重点实验室；
      北京大学 工业软件研究中心。
    # 北京大学 南昌创新研究院。

  MatLab环境有限元开发工具集（MESFE MatLite）。All rights reserved.
  
  文件名    ：BCond.m
  摘要      ：边界条件。
  
  版本      ：0.0，开发版本
  替换      ：N/A
  日期      ：2025年11月12日
  作者      ：袁子峰
%}

classdef BCond < handle & matlab.mixin.Copyable
  
  properties
    % 边界条件的名称
    name  (1,1) string = "Undefined Name"

    % 关联的场节点
    fn    (:,1) FNode
    
    % 所有可能的自由度
    dof   (:,1) FDoF

    % amplitude
    % ampl
  end

  properties (Dependent)
    nfn
  end
  
  methods
    function obj = BCond()      
      obj.dof(FDoF.DoF_MAX,1) = FDoF();
      for idof = 1 : FDoF.DoF_MAX
        obj.dof(idof).ftype = idof;
        obj.dof(idof).dtype = FDoF.DoF_Free;
      end
    end
    

  end

  methods
    function nfn = get.nfn(obj)
      nfn = size(obj.fn,1);
    end
  end

end