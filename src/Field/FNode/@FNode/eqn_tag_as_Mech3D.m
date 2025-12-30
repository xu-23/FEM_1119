%{
  Copyright (c) 2025, 袁子峰 (*#)，助理教授，特聘研究员
    * 北京大学 应用物理技术与研究中心，高能量密度物理教育部重点实验室；
      北京大学 力学与工程科学学院 科学计算与智能工程系；
      北京大学 湍流与复杂系统国家重点实验室；
      北京大学 工业软件研究中心。
    # 北京大学 南昌创新研究院。

  MatLab环境有限元开发工具集（MESFE MatLite）。All rights reserved.
  
  文件名    ：FNode/set_as_Mech3D.m
  摘要      ：场节点。
  
  版本      ：0.0，开发版本
  替换      ：N/A
  日期      ：2025年11月12日
  作者      ：袁子峰
%}


function eqn_tag = eqn_tag_as_Mech3D(obj) 

  arguments
    obj   (1,1) FNode
  end

  eqn_tag = zeros(3,2);

  eqn_tag(1,1:2) = obj.dof(FDoF.DoF_ux, 1).eqn_tag();
  eqn_tag(2,1:2) = obj.dof(FDoF.DoF_uy, 1).eqn_tag();
  eqn_tag(3,1:2) = obj.dof(FDoF.DoF_uz, 1).eqn_tag();
  
end
