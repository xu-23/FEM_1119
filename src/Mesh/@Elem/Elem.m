%{
  Copyright (c) 2025, 袁子峰 (*#)，助理教授，特聘研究员
    * 北京大学 应用物理技术与研究中心，高能量密度物理教育部重点实验室；
      北京大学 力学与工程科学学院 科学计算与智能工程系；
      北京大学 湍流与复杂系统国家重点实验室；
      北京大学 工业软件研究中心。
    # 北京大学 南昌创新研究院。

  MatLab环境有限元开发工具集（MESFE MatLite）。All rights reserved.
  
  文件名    ：Elem.m
  摘要      ：Element 类的定义文件。
  
  版本      ：0.0，开发版本
  替换      ：N/A
  日期      ：2025年10月28日
  作者      ：袁子峰
%}

%% 定义一个几何单元

classdef Elem < handle & matlab.mixin.Copyable
  
  properties
    % 几何单元标签， = 0 为初始值，一般要求为正整数
    tag (1,1) int32 = 0

    % 几何单元类型
    etype (1,1) ElemType = ElemType.UNDEF
    
    % 几何单元所属的几何节点对象
    enode (1,:) Node
    
    % 额外的 Gmsh 赋予的属性: 
    %   gmsh_props(1,1) 是 physical group ID
    %   gmsh_props(1,2) 是 entity ID
    gmsh_props (1,2) int32 = [0, 0]
  end
  
  properties (Dependent)
    nedim
    nen
    e_name
  end

  methods
    % constructor
    function obj = Elem()
      
    end
    
    % 根据 Gmsh 的一条单元信息 (1维整数数组) 和 已经建立好的 Node 字典, 建立当前单元
    obj = build_by_Gmsh_element(obj, edata1, node_dic);

    % 根据单元类型, 设置 node 元胞数组
    obj = reset_node_cell(obj);
    
    % 设置/读取 Gmsh 的额外属性
    obj = set_Gmsh_entity_ID(obj, entity_ID);
    entity_ID = get_Gmsh_entity_ID(obj);

    obj = set_Gmsh_physical_group_ID(obj, phygp_ID);
    phygp_ID = get_Gmsh_physical_group_ID(obj);
    
    % 返回单元节点坐标矩阵, 维度是 [3 x nen]
    encrd = get_element_node_coordinate_matrix(obj);

    % 返回默认的集合名称
    set_name = get_default_Gmsh_standard_entity_name(obj);
    
  end
  
  methods (Static)
    % 用于计算两个 node 之间的欧氏距离。
    % dist = distance_of_two_nodes(obj1, obj2);

  end
  
  methods
    % 获得单元维度
    function nedim = get.nedim(obj)
      nedim = obj.etype.get_elem_dimension();
    end
    
    % 获得单元节点数
    function nen = get.nen(obj)
      nen = obj.etype.get_number_of_element_nodes();
    end

    % 获得单元维度
    function e_name = get.e_name(obj)
      e_name = obj.etype.get_element_type_name();
    end
    
  end

end