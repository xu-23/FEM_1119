%{
  Copyright (c) 2025, 袁子峰 (*#)，助理教授，特聘研究员
    * 北京大学 应用物理技术与研究中心，高能量密度物理教育部重点实验室；
      北京大学 力学与工程科学学院 科学计算与智能工程系；
      北京大学 湍流与复杂系统国家重点实验室；
      北京大学 工业软件研究中心。
    # 北京大学 南昌创新研究院。

  MatLab环境有限元开发工具集（MESFE MatLite）。All rights reserved.
  
  文件名    ：GSet.m
  摘要      ：集合类的定义文件。
  
  版本      ：0.0，开发版本
  替换      ：N/A
  日期      ：2025年10月28日
  作者      ：袁子峰
%}

%% 定义一个几何单元

classdef GSet < handle & matlab.mixin.Copyable
  
  properties
    % 集合的标签， = 0 为初始值，一般要求为正整数
    tag (1,1) int32 = 0

    % 集合的几何维度，可以是 0 1 2 3
    dim (1,1) int32 = -1

    % 集合的名称： Point-x, Line-x, Surface-x, Volume-x
    name (1,1) string = "Undefined set name"
    
    % 集合所属的几何节点
    snode (1,:) Node
    
    % 集合所属的几何单元
    selem (1,:) Elem    
  end
  
  properties (Dependent)
    % number of nodes of this set
    nsnd
    % number of elements of this set
    nsel
  end

  methods
    % constructor
    function obj = GSet()
      
    end
    
  end
  
  methods (Static)

  end
  
  methods
    % 获得集合中节点的数量
    function nsnd = get.nsnd(obj)
      nsnd = size(obj.snode,2);
    end
    
    % 获得集合中单元的数量
    function nsel = get.nsel(obj)
      nsel = size(obj.selem,2);
    end
    
  end

end