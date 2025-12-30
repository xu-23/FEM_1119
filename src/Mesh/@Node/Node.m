%{
  Copyright (c) 2025, 袁子峰 (*#)，助理教授，特聘研究员
    * 北京大学 应用物理技术与研究中心，高能量密度物理教育部重点实验室；
      北京大学 力学与工程科学学院 科学计算与智能工程系；
      北京大学 湍流与复杂系统国家重点实验室；
      北京大学 工业软件研究中心。
    # 北京大学 南昌创新研究院。

  MatLab环境有限元开发工具集（MESFE MatLite）。All rights reserved.
  
  文件名    ：Node.m
  摘要      ：Node 类的定义文件。
  
  版本      ：0.0，开发版本
  替换      ：N/A
  日期      ：2025年10月25日
  作者      ：袁子峰
%}

%% 定义一个几何节点

classdef Node < handle & matlab.mixin.Copyable
  
  properties
    % 几何节点标签， = 0 为初始值，一般要求为正整数
    tag (1,1) int32 = 0
    
    % 几何节点的（初始）坐标，按照列向量存储
    ncrd (3,1) double = [0.0; 0.0; 0.0]
    
  end

  properties (Dependent)
    x
    y
    z
  end
  
  methods
    % constructor
    function obj = Node()
      
    end

    % 用于计算两个 node 之间的欧氏距离。
    dist = distance_to_another_node(obj, other);
    
  end

  methods (Static)
    % 用于计算两个 node 之间的欧氏距离。
    dist = distance_of_two_nodes(obj1, obj2);

  end
  
  methods
    % 获得 x、y、z 坐标的 get 函数
    function x = get.x(obj)
      x = obj.ncrd(1,1);
    end
    function y = get.y(obj)
      y = obj.ncrd(2,1);
    end
    function z = get.z(obj)
      z = obj.ncrd(3,1);
    end
    
  end

end