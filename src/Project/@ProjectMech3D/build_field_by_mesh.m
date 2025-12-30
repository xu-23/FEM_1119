%{
  Copyright (c) 2025, 袁子峰 (*#)，助理教授，特聘研究员
    * 北京大学 应用物理技术与研究中心，高能量密度物理教育部重点实验室；
      北京大学 力学与工程科学学院 科学计算与智能工程系；
      北京大学 湍流与复杂系统国家重点实验室；
      北京大学 工业软件研究中心。
    # 北京大学 南昌创新研究院。

  MatLab环境有限元开发工具集（MESFE MatLite）。All rights reserved.
  
  文件名    ：import_mesh_by_Gmsh_standard.m
  摘要      ：
  
  版本      ：0.0，开发版本
  替换      ：N/A
  日期      ：2025年11月5日
  作者      ：袁子峰
%}

function obj = build_field_by_mesh(obj)

  arguments
    obj     ProjectMech3D
  end

  % 临时构造一个 集合 数组
  s = obj.mesh.get_all_gset();

  % 寻找所有三维单元 及其 涵盖的节点
  dic_n = dictionary;
  dic_e = dictionary;

  for iset = 1 : size(s,1)
    if s(iset,1).dim ~= 3 
      continue
    end

    for isn = 1 : s(iset,1).nsnd
      dic_n(s(iset,1).snode(1,isn).tag) = s(iset,1).snode(1,isn);
    end
    for ise = 1 : s(iset,1).nsel
      dic_e(s(iset,1).selem(1,ise).tag) = s(iset,1).selem(1,ise);
    end
  end

  % 根据搜索得到的 三维单元 及其 节点, 构造场节点 和 场单元
  gn_3d = values(dic_n);
  ge_3d = values(dic_e);
  clear s;
  
  obj.gn2fn = dictionary;
  obj.ge2fe = dictionary;

  % 开始构造 场节点，注意需要激活3个位移自由度
  obj.fn(size(gn_3d,1),1) = FNode();
  for ind = 1 : size(gn_3d,1)
    gn = gn_3d(ind,1);
    obj.gn2fn(gn.tag) = ind;

    obj.fn(ind).gn = gn;
    obj.fn(ind).set_as_Mech3D();

  end

  % 开始构造 场单元
  nel = size(ge_3d,1);
  obj.fe(nel,1) = FElemSolid3D();

  for iel = 1 : nel
    ge = ge_3d(iel,1);
    obj.ge2fe(ge.tag) = iel;
    
    fe = FElemSolid3D();
    if ge_3d(iel).etype == ElemType.TET4
      % 4节点四面体单元，默认采用 1个 Hammer 积分
      fe.build_as_TET4_Hammer1pt(ge, obj.gn2fn,obj.fn);

    elseif ge_3d(iel).etype == ElemType.HEX8
      % 8节点六面体单元，默认采用 2x2x2个 Gauss 积分
      fe.build_as_HEX8_Gauss2x2x2(ge, obj.gn2fn,obj.fn);
      
    end

    obj.fe(iel,1) = fe;
  end
  
end

