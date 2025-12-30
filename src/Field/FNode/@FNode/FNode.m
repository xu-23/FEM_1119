%{
  Copyright (c) 2025, 袁子峰 (*#)，助理教授，特聘研究员
    * 北京大学 应用物理技术与研究中心，高能量密度物理教育部重点实验室；
      北京大学 力学与工程科学学院 科学计算与智能工程系；
      北京大学 湍流与复杂系统国家重点实验室；
      北京大学 工业软件研究中心。
    # 北京大学 南昌创新研究院。

  MatLab环境有限元开发工具集（MESFE MatLite）。All rights reserved.
  
  文件名    ：FNode.m
  摘要      ：场节点。
  
  版本      ：0.0，开发版本
  替换      ：N/A
  日期      ：2025年11月5日
  作者      ：袁子峰
%}

classdef FNode < handle & matlab.mixin.Copyable
  % Field Node class

  properties
    % associated geometric node
    gn    (1,1) Node
    
    % all possible nodal degrees-of-freedom
    dof   (:,1) FDoF
  end
  
  methods
    function obj = FNode()      
      obj.dof(FDoF.DoF_MAX,1) = FDoF();
    end
    
    % 针对 空间应力分析问题
    obj = set_as_Mech3D(obj);
    disp3 = disp3(obj);
    eqn_tag = eqn_tag_as_Mech3D(obj);
    
    % 获取关联 几何节点 的坐标
    function ncrd = get_nodal_coords(obj) 
      ncrd = obj.gn.ncrd;
    end
    
  end

end