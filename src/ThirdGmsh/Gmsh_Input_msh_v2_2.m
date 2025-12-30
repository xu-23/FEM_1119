%{
  Copyright (c) 2022, 袁子峰 (*#)，助理教授，特聘研究员
    * 北京大学 应用物理技术与研究中心；
      北京大学 工学院力学与工程科学系；
      北京大学 湍流与复杂系统国家重点实验室；
      北京大学 工业软件研究中心。
    # 北京大学 南昌创新研究院。

  MatLab环境有限元开发工具集（MES.FE MatLite）。All rights reserved.
  
  文件名    ：Gmsh_Input_msh_v2_2.m
  摘要      ：Gmsh 输入网格的主程序 (2.2 版本)。
  
  版本      ：0.0，开发版本
  替换      ：N/A
  日期      ：2022年12月31日
  作者      ：袁子峰
%}

%==========================================================================
function gmsh = Gmsh_Input_msh_v2_2(gmsh, path)
%==========================================================================
  
  % 定义路径, 并打开文件
  gmsh.fmsh.path = path;
  gmsh.fmsh.unit = fopen(path,"r");
  
  % input process for mesh standard
  gmsh = Gmsh_Input_msh_v2_2_Head(gmsh, gmsh.fmsh.unit);
  
  % input process for nodes
  gmsh = Gmsh_Input_msh_v2_2_Node(gmsh, gmsh.fmsh.unit);
  
  % input process for elements
  gmsh = Gmsh_Input_msh_v2_2_Elem(gmsh, gmsh.fmsh.unit);

  gmsh = Gmsh_remove_hanging_nodes(gmsh);
  
  % 关闭文件
  fclose(gmsh.fmsh.unit);
  
end