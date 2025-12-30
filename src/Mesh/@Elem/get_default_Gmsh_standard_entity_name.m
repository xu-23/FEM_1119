%{
  Copyright (c) 2025, 袁子峰 (*#)，助理教授，特聘研究员
    * 北京大学 应用物理技术与研究中心，高能量密度物理教育部重点实验室；
      北京大学 力学与工程科学学院 科学计算与智能工程系；
      北京大学 湍流与复杂系统国家重点实验室；
      北京大学 工业软件研究中心。
    # 北京大学 南昌创新研究院。

  MatLab环境有限元开发工具集（MESFE MatLite）。All rights reserved.
  
  文件名    ：set_Gmsh_physical_group_ID.m
  摘要      ：设置 Gmsh 的 physical group ID
  
  版本      ：0.0，开发版本
  替换      ：N/A
  日期      ：2025年10月28日
  作者      ：袁子峰
%}


function set_name = get_default_Gmsh_standard_entity_name(obj)

  arguments
    obj         Elem
  end
  
  set_name = "";
  switch obj.nedim
    case 0
      set_name = "Point-" + num2str(obj.get_Gmsh_entity_ID());
    case 1
      set_name = "Line-" + num2str(obj.get_Gmsh_entity_ID());
    case 2
      set_name = "Surface-" + num2str(obj.get_Gmsh_entity_ID());
    case 3
      set_name = "Volume-" + num2str(obj.get_Gmsh_entity_ID());
  end
  
end