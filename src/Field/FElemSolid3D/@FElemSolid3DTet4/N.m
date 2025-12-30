%{
  Copyright (c) 2025, 袁子峰 (*#)，助理教授，特聘研究员
    * 北京大学 应用物理技术与研究中心，高能量密度物理教育部重点实验室；
      北京大学 力学与工程科学学院 科学计算与智能工程系；
      北京大学 湍流与复杂系统国家重点实验室；
      北京大学 工业软件研究中心。
    # 北京大学 南昌创新研究院。

  MatLab环境有限元开发工具集（MESFE MatLite）。All rights reserved.
  
  文件名    ：@FElemSolid3DTet4/N.m
  摘要      ：FElemSolid3DTet4 -> N 静态函数
  
  版本      ：0.0，开发版本
  替换      ：N/A
  日期      ：2025年11月12日
  作者      ：袁子峰
%}


function N = N(ipara)
  % 基于体积坐标，获取 4节点四面体单元 的形函数值。

  arguments
    ipara   (3,1) double
  end
  
  N = zeros(1,4);

  xi    = ipara(1);
  eta   = ipara(2);
  zeta  = ipara(3);
  omega = 1.0 - xi - eta - zeta;
  
  N(1) = omega;
  N(2) = xi;
  N(3) = eta;
  N(4) = zeta;

end

