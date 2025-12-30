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

function obj = import_mesh_by_Gmsh_standard(obj, path)

  arguments
    obj     ProjectMech3D
    path    (1,1) string
  end

  % 读入 Gmsh 数据结构体
  gmsh = [];
  gmsh = Gmsh_Input_msh_v2_2(gmsh, path);

  % 再进行网格的构造
  obj.mesh.build_by_Gmsh_msh_2_2(gmsh);

end

