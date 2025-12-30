%{
  Copyright (c) 2025, 袁子峰 (*#)，助理教授，特聘研究员
    * 北京大学 应用物理技术与研究中心，高能量密度物理教育部重点实验室；
      北京大学 力学与工程科学学院 科学计算与智能工程系；
      北京大学 湍流与复杂系统国家重点实验室；
      北京大学 工业软件研究中心。
    # 北京大学 南昌创新研究院。

  MatLab环境有限元开发工具集（MESFE MatLite）。All rights reserved.
  
  文件名    ：@TetHammer1pt/weight.m
  摘要      ：适用于四面体单元的 Hammer 积分格式 - 1个积分点
  
  版本      ：0.0，开发版本
  替换      ：N/A
  日期      ：2025年11月12日
  作者      ：袁子峰
%}


function wt = weight(idx)

  arguments
    idx     int32 {mustBeBetween(idx,1,4)}
  end

  wt = 0.0;

  switch idx
    case 1
      wt = 1.0 / 24.0;
    case 2
      wt = 1.0 / 24.0;
    case 3
      wt = 1.0 / 24.0;
    case 4
      wt = 1.0 / 24.0;
  end

end

