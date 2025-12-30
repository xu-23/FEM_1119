%{
  Copyright (c) 2025, 袁子峰 (*#)，助理教授，特聘研究员
    * 北京大学 应用物理技术与研究中心，高能量密度物理教育部重点实验室；
      北京大学 力学与工程科学学院 科学计算与智能工程系；
      北京大学 湍流与复杂系统国家重点实验室；
      北京大学 工业软件研究中心。
    # 北京大学 南昌创新研究院。

  MatLab环境有限元开发工具集（MESFE MatLite）。All rights reserved.
  
  文件名    ：ProjectMech3D.m
  摘要      ：
  
  版本      ：0.0，开发版本
  替换      ：N/A
  日期      ：2025年11月5日
  作者      ：袁子峰
%}


classdef ProjectMech3D < handle
  % 

  properties
    parser  (1,1) FParser

    mesh    (1,1) Mesh
    
    gn2fn   dictionary
    fn      (:,1) FNode

    ge2fe   dictionary
    fe      (:,1) FElemSolid3D
    
    matl    (:,1) Material

    bcond   (:,1) BCond

    lsolver (1,1) SysSolver
    
  end
  
  properties (Constant)
    SDIM = 3;
  end

  properties (Dependent)
    nfn
    nfe
    nbc
  end

  methods
    function obj = ProjectMech3D()


    end

    % 读入和构建 类成员 的主程序
    obj = input_main(obj, path);
    
    %obj = input_mesh(obj);

    % 读入 Gmsh 标准的网格
    obj = import_mesh_by_Gmsh_standard(obj, path);

    % 根据 Gmsh 标准网格中的三维单元, 构造 场单元 和 场节点
    obj = build_field_by_mesh(obj);

    obj = post_main(obj, fpath);
    
    %obj = input_material(obj);

    %obj = input_bcond(obj);
    
  end

  methods
    function nfn = get.nfn(obj)
      nfn = size(obj.fn,1);
    end

    function nfe = get.nfe(obj)
      nfe = size(obj.fe,1);
    end

    function nbc = get.nbc(obj)
      nbc = size(obj.bcond,1);
    end
  end


end