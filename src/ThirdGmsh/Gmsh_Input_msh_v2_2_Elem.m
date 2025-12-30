%{
  Copyright (c) 2022, 袁子峰 (*#)，助理教授，特聘研究员
    * 北京大学 应用物理技术与研究中心；
      北京大学 工学院力学与工程科学系；
      北京大学 湍流与复杂系统国家重点实验室；
      北京大学 工业软件研究中心。
    # 北京大学 南昌创新研究院。

  MatLab环境有限元开发工具集（MES.FE MatLite）。All rights reserved.
  
  文件名    ：Gmsh_Input_msh_v2_2_Elem.m
  摘要      ：Gmsh 输入网格的主程序 (2.2 版本)。
  
  版本      ：0.0，开发版本
  替换      ：N/A
  日期      ：2022年12月31日
  作者      ：袁子峰
%}

%==========================================================================
function gmsh = Gmsh_Input_msh_v2_2_Elem(gmsh, fID)
%==========================================================================

  % 跳过第一行
  fgetl(fID);     % $Elements
  
  % 读入单元数量
  nel = fscanf(fID,'%d\n',[1,1]);
  
  % 逐行读入单元信息
  gmsh.edata = zeros(nel,35);

  for i = 1 : nel
    tmp = sscanf(fgetl(fID),'%d');
    sz  = size(tmp,1);
    gmsh.edata(i,1:sz) = tmp(:,1);
    
    % 要求平面单元的面积为正
    % if gmsh.Gmsh_Get_edim(i) == 2
    %   if gmsh.Gmsh_Compute_elem_area_sign(i) < 0 
    %     gmsh = gmsh.Gmsh_Reverse_edim2_enode(i);
    %   end
    % end
    
  end
    
  % 跳过最后一行
  fgetl(fID);     % $EndElements

end



















