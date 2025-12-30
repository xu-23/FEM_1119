%{
  Copyright (c) 2025, 袁子峰 (*#)，助理教授，特聘研究员
    * 北京大学 应用物理技术与研究中心，高能量密度物理教育部重点实验室；
      北京大学 力学与工程科学学院 科学计算与智能工程系；
      北京大学 湍流与复杂系统国家重点实验室；
      北京大学 工业软件研究中心。
    # 北京大学 南昌创新研究院。

  MatLab环境有限元开发工具集（MESFE MatLite）。All rights reserved.
  
  文件名    ：work_main.m
  摘要      ：
  
  版本      ：0.0，开发版本
  替换      ：N/A
  日期      ：2025年11月12日
  作者      ：袁子峰
%}

function obj = post_main(obj, fpath)

  arguments
    obj     ProjectMech3D
    fpath   (1,1) string
  end

  fID = fopen(fpath, "w");

  fprintf(fID, "$MeshFormat\n");
  fprintf(fID, "2.2 0 8\n");
  fprintf(fID, "$EndMeshFormat\n");

  fprintf(fID, "$NodeData\n");

  fprintf(fID, "1\n");
  fprintf(fID, '"Displacement"\n');

  fprintf(fID, "1\n");
  fprintf(fID, "1\n");

  fprintf(fID, "3\n");
  fprintf(fID, "1\n");
  fprintf(fID, "3\n");
  fprintf(fID, "%d\n",obj.mesh.nnd);

  for ind = 1 : obj.mesh.nnd
    gn_tag = obj.mesh.node(ind).tag;

    if isKey(obj.gn2fn, gn_tag)
      idx = obj.gn2fn(gn_tag);
      ux = obj.fn(idx).dof(FDoF.DoF_ux).fv;
      uy = obj.fn(idx).dof(FDoF.DoF_uy).fv;
      uz = obj.fn(idx).dof(FDoF.DoF_uz).fv;
      fprintf(fID, "%d %f %f %f \n", gn_tag, ux, uy, uz);
    else
      fprintf(fID, "%d %f %f %f \n", gn_tag, 0, 0, 0);
    end

  end

  fprintf(fID, "$EndNodeData\n");


  fprintf(fID, "$ElementData\n");

  fprintf(fID, "1\n");
  fprintf(fID, '"Strain"\n');

  fprintf(fID, "1\n");
  fprintf(fID, "1\n");

  fprintf(fID, "3\n");
  fprintf(fID, "1\n");
  fprintf(fID, "9\n");
  fprintf(fID, "%d\n",obj.nfe);

  for ife = 1 : obj.nfe
    fprintf(fID, "%d ", obj.fe(ife).ge.tag);
    fprintf(fID, "%f %f %f ", obj.fe(ife).strain(1), obj.fe(ife).strain(6), obj.fe(ife).strain(5));
    fprintf(fID, "%f %f %f ", obj.fe(ife).strain(6), obj.fe(ife).strain(2), obj.fe(ife).strain(4));
    fprintf(fID, "%f %f %f \n", obj.fe(ife).strain(5), obj.fe(ife).strain(4), obj.fe(ife).strain(3));
  end

  fprintf(fID, "$EndElementData\n");


  fprintf(fID, "$ElementData\n");

  fprintf(fID, "1\n");
  fprintf(fID, '"Stress"\n');

  fprintf(fID, "1\n");
  fprintf(fID, "1\n");

  fprintf(fID, "3\n");
  fprintf(fID, "1\n");
  fprintf(fID, "9\n");
  fprintf(fID, "%d\n",obj.nfe);

  for ife = 1 : obj.nfe
    fprintf(fID, "%d ", obj.fe(ife).ge.tag);
    fprintf(fID, "%f %f %f ", obj.fe(ife).stress(1), obj.fe(ife).stress(6), obj.fe(ife).stress(5));
    fprintf(fID, "%f %f %f ", obj.fe(ife).stress(6), obj.fe(ife).stress(2), obj.fe(ife).stress(4));
    fprintf(fID, "%f %f %f \n", obj.fe(ife).stress(5), obj.fe(ife).stress(4), obj.fe(ife).stress(3));
  end

  fprintf(fID, "$EndElementData\n");

  

  fclose(fID);

end

