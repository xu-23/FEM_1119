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

function obj = work_main(obj)

  arguments
    obj     ProjectMech3D
  end

  % 初始化自由度信息
  for ind = 1 : obj.nfn
  for idof = 1 : 3
    obj.fn(ind).dof(idof).fv = 0.0;
    obj.fn(ind).dof(idof).gf = 0.0;
    obj.fn(ind).dof(idof).dtype = FDoF.DoF_Free;
    obj.fn(ind).dof(idof).eqn_idx = 0;
  end 
  end

  % 对所有边界条件进行循环
  for ibc = 1 : obj.nbc
  for idof = 1 : 3
    if obj.bcond(ibc).dof(idof).dtype ~= FDoF.DoF_Fixed
      continue
    end
    
    for ind = 1 : obj.bcond(ibc).nfn
      obj.bcond(ibc).fn(ind).dof(idof).fv = obj.bcond(ibc).dof(idof).fv;
      obj.bcond(ibc).fn(ind).dof(idof).dtype = FDoF.DoF_Fixed;
    end

  end
  end

  % 
  obj.lsolver.neqn = 0;
  obj.lsolver.nfix = 0;
  for ind = 1 : obj.nfn
  for idof = 1 : 3
    if obj.fn(ind).dof(idof).dtype == FDoF.DoF_Free 
      obj.lsolver.neqn = obj.lsolver.neqn + 1;
      obj.fn(ind).dof(idof).eqn_idx = obj.lsolver.neqn;
    elseif obj.fn(ind).dof(idof).dtype == FDoF.DoF_Fixed
      obj.lsolver.nfix = obj.lsolver.nfix + 1;
      obj.fn(ind).dof(idof).eqn_idx = obj.lsolver.nfix;
    end
  end
  end

  obj.lsolver.initial_Ks();

  Kuu_idx = [];
  Kuu_jdx = [];
  Kuu_val = [];

  Kuc_idx = [];
  Kuc_jdx = [];
  Kuc_val = [];

  Kcu_idx = [];
  Kcu_jdx = [];
  Kcu_val = [];

  Kcc_idx = [];
  Kcc_jdx = [];
  Kcc_val = [];
  
  for iel = 1 : obj.nfe
    Ke = obj.fe(iel).estiff();

    etags = obj.fe(iel).edof_tags();
    for idof = 1 : obj.fe(iel).nedof
    for jdof = 1 : obj.fe(iel).nedof
      if etags(idof,1) == FDoF.DoF_Free &&etags(jdof,1) == FDoF.DoF_Free
        Kuu_idx = [Kuu_idx, etags(idof,2)];
        Kuu_jdx = [Kuu_jdx, etags(jdof,2)];
        Kuu_val = [Kuu_val, Ke(idof,jdof)];
      elseif etags(idof,1) == FDoF.DoF_Free &&etags(jdof,1) == FDoF.DoF_Fixed
        Kuc_idx = [Kuc_idx, etags(idof,2)];
        Kuc_jdx = [Kuc_jdx, etags(jdof,2)];
        Kuc_val = [Kuc_val, Ke(idof,jdof)];
      elseif etags(idof,1) == FDoF.DoF_Fixed &&etags(jdof,1) == FDoF.DoF_Free
        Kcu_idx = [Kcu_idx, etags(idof,2)];
        Kcu_jdx = [Kcu_jdx, etags(jdof,2)];
        Kcu_val = [Kcu_val, Ke(idof,jdof)];
      elseif etags(idof,1) == FDoF.DoF_Fixed &&etags(jdof,1) == FDoF.DoF_Fixed
        Kcc_idx = [Kcc_idx, etags(idof,2)];
        Kcc_jdx = [Kcc_jdx, etags(jdof,2)];
        Kcc_val = [Kcc_val, Ke(idof,jdof)];
      end
    end
    end
  end

  Kuc_idx = [Kuc_idx, obj.lsolver.neqn];
  Kuc_jdx = [Kuc_jdx, obj.lsolver.nfix];
  Kuc_val = [Kuc_val, 0];

  obj.lsolver.Kuu = sparse(Kuu_idx,Kuu_jdx,Kuu_val);
  obj.lsolver.Kuc = sparse(Kuc_idx,Kuc_jdx,Kuc_val);
  obj.lsolver.Kcu = sparse(Kcu_idx,Kcu_jdx,Kcu_val);
  obj.lsolver.Kcc = sparse(Kcc_idx,Kcc_jdx,Kcc_val);
  
  ifix = 0;
  for ind = 1 : obj.nfn
  for idof = 1 : 3
    if obj.fn(ind).dof(idof).dtype == FDoF.DoF_Free 
      
    elseif obj.fn(ind).dof(idof).dtype == FDoF.DoF_Fixed
      ifix = ifix + 1;
      obj.lsolver.dc(ifix) = obj.fn(ind).dof(idof).fv;
    end
  end
  end

  %% 计算待解位移场
  obj.lsolver.du = obj.lsolver.Kuu \ (- obj.lsolver.Kuc * obj.lsolver.dc);

  ieqn = 0;
  for ind = 1 : obj.nfn
  for idof = 1 : 3
    if obj.fn(ind).dof(idof).dtype == FDoF.DoF_Free 
      ieqn = ieqn + 1;
      obj.fn(ind).dof(idof).fv = obj.lsolver.du(ieqn);
    elseif obj.fn(ind).dof(idof).dtype == FDoF.DoF_Fixed
      
    end
  end
  end

  %% 更新应变
  for iel = 1 : obj.nfe
    edisp = obj.fe(iel).elem_field_variable();

    vol = 0.0;
    obj.fe(iel).strain = zeros(6,1);
    obj.fe(iel).stress = zeros(6,1);
    for ipt = 1 : obj.fe(iel).nept
      obj.fe(iel).pt(ipt).strain = obj.fe(iel).pt(ipt).B * edisp;
      obj.fe(iel).pt(ipt).stress = obj.fe(iel).matl.ElasIsotr_modl() * obj.fe(iel).pt(ipt).strain;

      obj.fe(iel).strain = obj.fe(iel).strain + obj.fe(iel).pt(ipt).strain * obj.fe(iel).pt(ipt).jw;
      obj.fe(iel).stress = obj.fe(iel).stress + obj.fe(iel).pt(ipt).stress * obj.fe(iel).pt(ipt).jw;
      vol = vol + obj.fe(iel).pt(ipt).jw;
    end

    obj.fe(iel).strain = obj.fe(iel).strain / vol;
    obj.fe(iel).stress = obj.fe(iel).stress / vol;

  end


end

