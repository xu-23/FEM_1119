%{
  Copyright (c) 2025, 袁子峰 (*#)，助理教授，特聘研究员
    * 北京大学 应用物理技术与研究中心，高能量密度物理教育部重点实验室；
      北京大学 力学与工程科学学院 科学计算与智能工程系；
      北京大学 湍流与复杂系统国家重点实验室；
      北京大学 工业软件研究中心。
    # 北京大学 南昌创新研究院。

  MatLab环境有限元开发工具集（MESFE MatLite）。All rights reserved.
  
  文件名    ：@FElemSolid3D/build_as_HEX8_Gauss2x2x2.m
  摘要      ：适用于三维空间应力分析的实体单元。
  
  版本      ：0.0，开发版本
  替换      ：N/A
  日期      ：2025年11月12日
  作者      ：袁子峰
%}


function obj = build_as_HEX8_Gauss2x2x2(obj, ge, gn2fn,fn)

  arguments
    obj       FElemSolid3D
    ge        Elem
    gn2fn     dictionary
    fn        (:,1) FNode
  end
  
  obj.ge = ge;

  obj.efn(ge.nen) = FNode();
  for ien = 1 : ge.nen
    idx = gn2fn(ge.enode(1,ien).tag);
    obj.efn(ien) = fn(idx);
  end
  
  nept = HexGauss2x2x2.nept;
  
  obj.pt(nept) = FQuadSolid3D();
  for ipt = 1 : nept
    obj.pt(ipt).resize_me(FElemSolid3DHex8.nen);
    
    obj.pt(ipt).idx = ipt;
    obj.pt(ipt).ipara = HexGauss2x2x2.ipara(ipt);
    obj.pt(ipt).wt = HexGauss2x2x2.weight(ipt);

    obj.pt(ipt).dNdxi = FElemSolid3DHex8.dNdxi(obj.pt(ipt).ipara);

    obj.pt(ipt).build_me(ge.get_element_node_coordinate_matrix());
  end
    
end
