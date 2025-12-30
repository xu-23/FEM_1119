%{
  Copyright (c) 2025, 袁子峰 (*#)，助理教授，特聘研究员
    * 北京大学 应用物理技术与研究中心，高能量密度物理教育部重点实验室；
      北京大学 力学与工程科学学院 科学计算与智能工程系；
      北京大学 湍流与复杂系统国家重点实验室；
      北京大学 工业软件研究中心。
    # 北京大学 南昌创新研究院。

  MatLab环境有限元开发工具集（MESFE MatLite）。All rights reserved.
  
  文件名    ：build_by_Gmsh_msh_2_2.m
  摘要      ：几何网格类型的定义文件。
  
  版本      ：0.0，开发版本
  替换      ：N/A
  日期      ：2025年10月28日
  作者      ：袁子峰
%}

function obj = build_by_Gmsh_msh_2_2(obj, gmsh)

  arguments
    obj   Mesh
    gmsh  struct
  end
  
  %% 构造节点字典
  tic
  obj.clear_node_dict();
  for ind = 1 : size(gmsh.ndata,1)
    % 根据 Gmsh node data 的 节点标签-节点坐标 构造一个新的 Node class object
    n = Node();
    n.tag = gmsh.ndata(ind,1);
    n.ncrd(:,1) = gmsh.ndata(ind,2:4);
    
    % 随后添加到 node 字典中
    obj.add_node(n);
  end

  fprintf("[Mesh] 节点字典构造完毕, 共用时 %f 秒. \n",toc);
  

  %% 构造单元字典, 注意这里需要构造好的节点字典
  tic
  obj.clear_elem_dict();
  for iel = 1 : size(gmsh.edata,1)
    % 根据 Gmsh element data 构造一个新的 Elem class object, 这里需要构造好的节点字典
    e = Elem();
    e.build_by_Gmsh_element(gmsh.edata(iel,:), obj.node);
    
    % 随后添加到 elem 字典中
    obj.add_elem(e);
  end
  
  fprintf("[Mesh] 单元字典构造完毕, 共用时 %f 秒. \n",toc);
  

  %% 构造集合字典  
  tic
  obj.clear_gset_dict();

  % 临时获取当前所有的单元
  elem_db = obj.get_all_elem();

  for iel = 1 : size(elem_db, 1)
    % 获取当前单元 entity 对应的 集合名称
    set_name = elem_db(iel,1).get_default_Gmsh_standard_entity_name();
    
    % 检查这个 集合名称 是否在 gset dictionary 中存在
    if obj.is_gset_exist(set_name) 
      % 存在, 直接添加这个单元
      set = obj.get_gset(set_name);
      set.selem = [set.selem, elem_db(iel,1)];

    else
      % 不存在
      set = GSet();
      
      % 初始化这个 set
      set.dim   = elem_db(iel,1).nedim;
      set.tag   = elem_db(iel,1).get_Gmsh_entity_ID();
      set.name  = set_name;
      set.selem = elem_db(iel,1);
      
      obj.add_gset(set);
    end
  end
  
  clear elem_db
  
  % 临时获取当前所有的集合
  set_db = obj.get_all_gset();
  for iset = 1 : size(set_db,1)
    set_node = dictionary;
    for isel = 1 : set_db(iset).nsel
    for iseen = 1 : set_db(iset).selem(1,isel).nen
      sen_tag = set_db(iset).selem(1,isel).enode(1,iseen).tag;
      set_node(sen_tag) = set_db(iset).selem(1,isel).enode(1,iseen);
    end
    end

    node_keys = keys(set_node);
    node_keys = sort(node_keys,1);


    set_db(iset).snode = set_node(node_keys);
  end
  
  clear set_db
  
  fprintf("[Mesh] 集合字典构造完毕, 共用时 %f 秒. \n",toc);
    
end

