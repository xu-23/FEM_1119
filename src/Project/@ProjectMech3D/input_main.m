%{
  Copyright (c) 2025, 袁子峰 (*#)，助理教授，特聘研究员
    * 北京大学 应用物理技术与研究中心，高能量密度物理教育部重点实验室；
      北京大学 力学与工程科学学院 科学计算与智能工程系；
      北京大学 湍流与复杂系统国家重点实验室；
      北京大学 工业软件研究中心。
    # 北京大学 南昌创新研究院。

  MatLab环境有限元开发工具集（MESFE MatLite）。All rights reserved.
  
  文件名    ：import_mesh_by_Gmsh_standard.m
  摘要      ：
  
  版本      ：0.0，开发版本
  替换      ：N/A
  日期      ：2025年11月5日
  作者      ：袁子峰
%}

function obj = input_main(obj, path)

  arguments
    obj     ProjectMech3D
    path    (1,1) string
  end

  obj.parser.parse_txt_file(path);
  obj.parser.reset_pointer();

  %% 读取网格
  if obj.parser.is_match_keyword("Mesh")
    if obj.parser.load_current_arg() == "Gmsh"
      obj.parser.addup_pointer();

      fgmsh = obj.parser.get_string();
      obj.import_mesh_by_Gmsh_standard(fgmsh);
    else
      % Abaqus, ...
    end
    
    obj.build_field_by_mesh();

  else
    error("Cannot locate keyword: [Mesh], current string is [%s]\n", obj.parser.load_current_arg());
  end

  %% 读取材料
  if obj.parser.is_match_keyword("Material_Number")
    matl_num = obj.parser.get_int();

    obj.matl(matl_num,1) = Material();
    for imatl = 1 : matl_num
      if ~obj.parser.is_match_keyword("Material")
        error("Cannot locate keyword: [Material], current string is [%s]\n", obj.parser.load_current_arg());
      end

      obj.matl(imatl).name = obj.parser.get_string();
      
      if obj.parser.load_current_arg() == "Elas.Isotr"
        obj.parser.addup_pointer();

        obj.matl(imatl).build_as_ElasIsotr();

        if ~obj.parser.is_match_keyword("E")
          error("Cannot locate keyword: [E], current string is [%s]\n", obj.parser.load_current_arg());
        end
        obj.matl(imatl).mprops(1) = obj.parser.get_real();
  
        if ~obj.parser.is_match_keyword("nu")
          error("Cannot locate keyword: [nu], current string is [%s]\n", obj.parser.load_current_arg());
        end
        obj.matl(imatl).mprops(2) = obj.parser.get_real();
      end

      while obj.parser.load_current_arg() == "link2elem"
        obj.parser.addup_pointer();
  
        set_name = obj.parser.get_string();
        
        if ~obj.mesh.is_gset_exist(set_name)
          error("Cannot find element set with name: [%s]\n", set_name);
        end
  
        s = obj.mesh.get_gset(set_name);
  
        fprintf("Find element set with number of elements = %d \n", s.nsel);
  
        for isel = 1 : s.nsel
          idx = obj.ge2fe(s.selem(1,isel).tag);
          obj.fe(idx,1).matl = obj.matl(imatl);
        end

      end

    end

  else
    error("Cannot locate keyword: [Material_Number], current string is [%s]\n", obj.parser.load_current_arg());

  end


  %% 读取材料
  if obj.parser.is_match_keyword("BCond_Number")
    bcond_num = obj.parser.get_int();

    obj.bcond(bcond_num,1) = BCond();
    for ibc = 1 : bcond_num
      if ~obj.parser.is_match_keyword("BCond")
        error("Cannot locate keyword: [BCond], current string is [%s]\n", obj.parser.load_current_arg());
      end

      obj.bcond(ibc).name = obj.parser.get_string();

      is_found = true;
      while is_found
        is_found = false;
        if obj.parser.load_current_arg() == "ux" 
          is_found = true;
          obj.parser.addup_pointer();

          obj.bcond(ibc).dof(FDoF.DoF_ux).dtype = FDoF.DoF_Fixed; 
          obj.bcond(ibc).dof(FDoF.DoF_ux).fv = obj.parser.get_real();

        elseif obj.parser.load_current_arg() == "uy" 
          is_found = true;
          obj.parser.addup_pointer();

          obj.bcond(ibc).dof(FDoF.DoF_uy).dtype = FDoF.DoF_Fixed;
          obj.bcond(ibc).dof(FDoF.DoF_uy).fv = obj.parser.get_real();

        elseif obj.parser.load_current_arg() == "uz" 
          is_found = true;
          obj.parser.addup_pointer();

          obj.bcond(ibc).dof(FDoF.DoF_uz).dtype = FDoF.DoF_Fixed;
          obj.bcond(ibc).dof(FDoF.DoF_uz).fv = obj.parser.get_real();

        end
      end

      sn = dictionary;
      while obj.parser.load_current_arg() == "link2node"
        obj.parser.addup_pointer();
  
        set_name = obj.parser.get_string();
        
        if ~obj.mesh.is_gset_exist(set_name)
          error("Cannot find node set with name: [%s]\n", set_name);
        end
  
        s = obj.mesh.get_gset(set_name);
  
        fprintf("Find element set with number of nodes = %d \n", s.nsnd);
  
        for isnd = 1 : s.nsnd
          idx = obj.gn2fn(s.snode(1,isnd).tag);
          sn(idx) = obj.fn(idx);
        end

      end

      obj.bcond(ibc).fn = values(sn);
      clear sn;

    end

  end

end

