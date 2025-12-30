%{
  Copyright (c) 2025, 袁子峰 (*#)，助理教授，特聘研究员
    * 北京大学 应用物理技术与研究中心，高能量密度物理教育部重点实验室；
      北京大学 力学与工程科学学院 科学计算与智能工程系；
      北京大学 湍流与复杂系统国家重点实验室；
      北京大学 工业软件研究中心。
    # 北京大学 南昌创新研究院。

  MatLab环境有限元开发工具集（MESFE MatLite）。All rights reserved.
  
  文件名    ：Mesh.m
  摘要      ：几何网格类型的定义文件。
  
  版本      ：0.0，开发版本
  替换      ：N/A
  日期      ：2025年10月28日
  作者      ：袁子峰
%}

classdef Mesh < handle & matlab.mixin.Copyable
  % 几何网格 类

  properties
    % 节点的字典： node tag -> node object
    node  (1,1) dictionary

    % 单元的字典： element tag -> element object
    elem  (1,1) dictionary

    % 集合的字典： set name -> set object
    gset  (1,1) dictionary

  end

  properties (Dependent)
    nnd
    nel
    nset
  end
  
  methods
    function obj = Mesh()
      
    end
    
    % 根据 Gmsh 数据结构体, 构造这个 Mesh object
    obj = build_by_Gmsh_msh_2_2(obj, gmsh);


    %% 关于 node 字典的基本操作
    %   清除 node 字典所有 key-value 对
    function obj = clear_node_dict(obj)
      if obj.nnd == 0
        return
      end
      node_keys = keys(obj.node);
      obj.node = remove(obj.node, node_keys);
    end

    %   向 node 字典添加一个 key-value 对
    function obj = add_node(obj, node_mem)
      obj.node(node_mem.tag) = node_mem;
    end

    %   检查某个 key 是否存在
    function is_exist = is_node_exist(obj, node_tag)
      if obj.nnd == 0
        is_exist = false;
      else
        is_exist = isKey(obj.node, node_tag);
      end
    end

    %   从 node 字典根据 key 获得 value
    function node_val = get_node(obj, node_tag)
      if isKey(obj.node, node_tag)
        node_val = obj.node(node_tag);
      else
        node_val = [];
        warning('指向 node_tag = %d 的 node 不存在', node_tag);
      end
    end

    %   从 node 字典 获得所有 value
    function node_vals = get_all_node(obj)
      node_vals = values(obj.node);
    end
    
    %% 关于 element 字典的基本操作
    %   清除 element 字典所有 key-value 对
    function obj = clear_elem_dict(obj)
      if obj.nel == 0
        return
      end
      elem_keys = keys(obj.elem);
      obj.elem = remove(obj.elem, elem_keys);
    end

    %   向 element 字典添加一个 key-value 对
    function obj = add_elem(obj, elem_mem)
      obj.elem(elem_mem.tag) = elem_mem;
    end

    %   检查某个 key 是否存在
    function is_exist = is_elem_exist(obj, elem_tag)
      if obj.nel == 0
        is_exist = false;
      else
        is_exist = isKey(obj.elem, elem_tag);
      end
    end

    %   从 element 字典根据 key 获得 value
    function elem_obj = get_elem(obj, elem_tag)
      if isKey(obj.elem, elem_tag)
        elem_obj = obj.elem(elem_tag);
      else
        elem_obj = [];
        warning('指向 elem_tag = %d 的 element 不存在', elem_tag);
      end
    end

    %   从 element 字典 获得所有 value
    function elem_vals = get_all_elem(obj)
      elem_vals = values(obj.elem);
    end
    
    %% 关于 set 字典的基本操作
    %   清除 set 字典所有 key-value 对
    function obj = clear_gset_dict(obj)
      if obj.nset == 0
        return
      end
      gset_keys = keys(obj.gset);
      obj.gset = remove(obj.gset, gset_keys);
    end
    
    %   向 gset 字典添加一个 key-value 对
    function obj = add_gset(obj, gset_mem)
      obj.gset(gset_mem.name) = gset_mem;
    end
    
    %   检查某个 key 是否存在
    function is_exist = is_gset_exist(obj, gset_name)
      if obj.nset == 0
        is_exist = false;
      else
        is_exist = isKey(obj.gset, gset_name);
      end 
    end

    %   从 gset 字典根据 key 获得 value
    function gset_val = get_gset(obj, gset_name)
      if isKey(obj.gset, gset_name)
        gset_val = obj.gset(gset_name);
      else
        gset_val = [];
        warning('指向 gset_name = %s 的 gset 不存在', gset_name);
      end
    end

    %   从 gset 字典 获得所有 value
    function gset_vals = get_all_gset(obj)
      gset_vals = values(obj.gset);
    end
  
  end

  methods
    function nnd = get.nnd(obj)
      nnd = numEntries(obj.node);
    end
    function nel = get.nel(obj)
      nel = numEntries(obj.elem);
    end
    function nset = get.nset(obj)
      nset = numEntries(obj.gset);
    end
  end

end