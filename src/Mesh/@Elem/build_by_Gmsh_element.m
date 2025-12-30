%{
  Copyright (c) 2025, 袁子峰 (*#)，助理教授，特聘研究员
    * 北京大学 应用物理技术与研究中心，高能量密度物理教育部重点实验室；
      北京大学 力学与工程科学学院 科学计算与智能工程系；
      北京大学 湍流与复杂系统国家重点实验室；
      北京大学 工业软件研究中心。
    # 北京大学 南昌创新研究院。

  MatLab环境有限元开发工具集（MESFE MatLite）。All rights reserved.
  
  文件名    ：build_by_Gmsh_element.m
  摘要      ：Elem 类的函数，用于根据 Gmsh 的一条 element 数据 和 预先
  
  版本      ：0.0，开发版本
  替换      ：N/A
  日期      ：2025年10月28日
  作者      ：袁子峰
%}


function obj = build_by_Gmsh_element(obj, edata1, node_dic)

  arguments
    obj       Elem
    edata1    (1,:) double
    node_dic  dictionary
  end

  % 第1列: 单元标签
  obj.tag = edata1(1,1);
  
  % 第2列: Gmsh 标准下的单元类型
  obj.etype = ElemType.get_etype_by_Gmsh_etype(edata1(1,2));
  if (obj.etype == ElemType.UNDEF) 
    error("Unsupported Gmsh element type %d @ element-%d\n", edata1(1,2),edata1(1,1));  
  end
  
  % 第4列: physical group ID
  if edata1(1,4) > 0
    obj.set_Gmsh_physical_group_ID(edata1(1,4));
  end

  % 第5列: entity ID
  if edata1(1,5) > 0
    obj.set_Gmsh_entity_ID(edata1(1,5));
  end

  % 根据 node dictionary, 构造单元节点
  %obj = reset_node_cell(obj);  
  cen = cell(1,obj.nen);
  for ien = 1 : obj.nen
    % 第 5+k 列: 第 k 个单元节点
    ntag = edata1(1,5+ien);
    
    % 检查这个节点是否存在
    if ~isKey(node_dic, ntag)
      error("Mising node-%d in element-%d", ntag,obj.tag);
    end

    % 单元节点是一个元胞数组
    cen{1,ien} = node_dic(ntag);

  end

  % 将元胞数组转为普通的 class 数组
  obj.enode = [cen{:}];
  
end