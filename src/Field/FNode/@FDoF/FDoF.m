%{
  Copyright (c) 2025, 袁子峰 (*#)，助理教授，特聘研究员
    * 北京大学 应用物理技术与研究中心，高能量密度物理教育部重点实验室；
      北京大学 力学与工程科学学院 科学计算与智能工程系；
      北京大学 湍流与复杂系统国家重点实验室；
      北京大学 工业软件研究中心。
    # 北京大学 南昌创新研究院。

  MatLab环境有限元开发工具集（MESFE MatLite）。All rights reserved.
  
  文件名    ：FDoF.m
  摘要      ：自由度。
  
  版本      ：0.0，开发版本
  替换      ：N/A
  日期      ：2025年11月5日
  作者      ：袁子峰
%}

classdef FDoF %< handle & matlab.mixin.Copyable
  
  properties
    % DoF_ux, DoF_uy, ..., DoF_T, 初始定义为 DoF_UnDef
    ftype   (1,1)   int32 {mustBeNonnegative} = FDoF.DoF_UnDef;
    
    % fv stands for field variable
    fv      (1,1)   double  = 0.0;

    % generalized force
    gf      (1,1)   double  = 0.0;

    % DoF_Fixed, DoF_Free, 初始定义为 DoF_UnDef
    dtype   (1,1)   int32   = FDoF.DoF_UnDef;

    % 1-index based equation index
    eqn_idx (1,1)   int32 {mustBeNonnegative} = 0;
  end
  
  properties (Constant)
    DoF_UnDef = 0;

    DoF_MAX   = 7;
    DoF_ux    = 1;
    DoF_uy    = 2;
    DoF_uz    = 3;
    DoF_rx    = 4;
    DoF_ry    = 5;
    DoF_rz    = 6;
    DoF_T     = 7;
    
    DoF_Fixed = -1;
    DoF_Free  =  1;
  end
  
  methods
    function obj = FDoF()
            
    end

    function is_act = is_active(obj)
      if obj.ftype == FDoF.DoF_UnDef
        is_act = false;
      else
        is_act = true;
      end
    end

    function eqn_tag = eqn_tag(obj)
      eqn_tag = zeros(1,2);

      eqn_tag(1,1) = obj.dtype;
      eqn_tag(1,2) = obj.eqn_idx;
      
    end
    

  end

end