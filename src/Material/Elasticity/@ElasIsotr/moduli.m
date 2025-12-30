%{
  Copyright (c) 2025, 袁子峰 (*#)，助理教授，特聘研究员
    * 北京大学 应用物理技术与研究中心，高能量密度物理教育部重点实验室；
      北京大学 力学与工程科学学院 科学计算与智能工程系；
      北京大学 湍流与复杂系统国家重点实验室；
      北京大学 工业软件研究中心。
    # 北京大学 南昌创新研究院。

  MatLab环境有限元开发工具集（MESFE MatLite）。All rights reserved.
  
  文件名    ：ElasIsotr.m
  摘要      ：线弹性、各向同性。
  
  版本      ：0.0，开发版本
  替换      ：N/A
  日期      ：2025年11月12日
  作者      ：袁子峰
%}

function modl = moduli(E, nu)

  arguments
    E     (1,1) double
    nu    (1,1) double
  end

  lambda = E * nu / (1 - 2 * nu) / (1 + nu);
  mu = E / 2 / (1 + nu);
  
  modl = zeros(6,6);

  modl(1:3,1:3) = lambda * ones(3,3) + 2 * mu * diag(ones(1,3));
  modl(4:6,4:6) = mu * diag(ones(1,3));

end

