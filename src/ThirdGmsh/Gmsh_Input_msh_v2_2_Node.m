%{
  Copyright (c) 2022, 袁子峰 (*#)，助理教授，特聘研究员
    * 北京大学 应用物理技术与研究中心；
      北京大学 工学院力学与工程科学系；
      北京大学 湍流与复杂系统国家重点实验室；
      北京大学 工业软件研究中心。
    # 北京大学 南昌创新研究院。

  MatLab环境有限元开发工具集（MES.FE MatLite）。All rights reserved.
  
  文件名    ：Gmsh_Input_msh_v2_2_Node.m
  摘要      ：Gmsh 输入网格的主程序 (2.2 版本)。
  
  版本      ：0.0，开发版本
  替换      ：N/A
  日期      ：2022年12月31日
  作者      ：袁子峰
%}

%==========================================================================
function gmsh = Gmsh_Input_msh_v2_2_Node(gmsh, fID)
%==========================================================================

  % 跳过第一行
  fgetl(fID);     % $Nodes

  % 读入节点数量
  nnd = fscanf(fID,'%d\n',[1,1]);
  
  % 逐行读入节点标签和空间坐标
  gmsh.ndata = zeros(nnd, 4);
  for i = 1 : nnd
    gmsh.ndata(i,:) = fscanf(fID,'%d %f %f %f \n',[1,4]);
  end
  
  % 跳过最后一行
  fgetl(fID);     % $EndNodes
  
end
