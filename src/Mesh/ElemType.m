%{
  Copyright (c) 2025, 袁子峰 (*#)，助理教授，特聘研究员
    * 北京大学 应用物理技术与研究中心，高能量密度物理教育部重点实验室；
      北京大学 力学与工程科学学院 科学计算与智能工程系；
      北京大学 湍流与复杂系统国家重点实验室；
      北京大学 工业软件研究中心。
    # 北京大学 南昌创新研究院。

  MatLab环境有限元开发工具集（MESFE MatLite）。All rights reserved.
  
  文件名    ：ElemType.m
  摘要      ：Element 几何单元类型的定义文件。
  
  版本      ：0.0，开发版本
  替换      ：N/A
  日期      ：2025年10月28日
  作者      ：袁子峰
%}

%% 定义 几何单元的 类型枚举类

classdef ElemType < int32
  
  enumeration
    UNDEF     (0)
    POINT     (1)
    LINE2     (102)
    LINE3     (103)
    TRI3      (203)
    QUAD4     (204)
    TRI6      (206)
    QUAD8     (208)
    TET4      (304)
    HEX8      (308)
    WEDGE6    (306)
    TET10     (310)
    HEX20     (320)
  end

  methods

    function dim = get_elem_dimension(obj)
      % 获取单元的维度
      switch obj
        case {ElemType.UNDEF}
          dim = -1;
        case {ElemType.POINT}
          dim = 0;
        case {ElemType.LINE2, ElemType.LINE3}
          dim = 1;
        case {ElemType.TRI3, ElemType.TRI6, ElemType.QUAD4, ElemType.QUAD8}
          dim = 2;
        case {ElemType.TET4, ElemType.TET10, ElemType.HEX8, ElemType.HEX20, ElemType.WEDGE6}
          dim = 3;
      end
    end
    
    function nnodes = get_number_of_element_nodes(obj)
      % 获取单元的节点数
      switch obj
        case ElemType.UNDEF
          nnodes = 0;
        case ElemType.POINT
          nnodes = 1;
        case ElemType.LINE2
          nnodes = 2;
        case {ElemType.LINE3, ElemType.TRI3}
          nnodes = 3;
        case {ElemType.QUAD4, ElemType.TET4}
          nnodes = 4;
        case {ElemType.TRI6, ElemType.WEDGE6}
          nnodes = 6;
        case {ElemType.QUAD8, ElemType.HEX8}
          nnodes = 8;
        case ElemType.TET10
          nnodes = 10;
        case ElemType.HEX20
          nnodes = 20;
      end
    end
    
    function name = get_element_type_name(obj)
      % 获取单元类型的名称
      switch obj
        case ElemType.UNDEF
          name = 'Undefined Element';
        case ElemType.POINT
          name = 'Point Element';
        case ElemType.LINE2
          name = '2-Node Line Element';
        case ElemType.LINE3
          name = '3-Node Line Element';
        case ElemType.TRI3
          name = '3-Node Triangle Element';
        case ElemType.TRI6
          name = '6-Node Triangle Element';
        case ElemType.QUAD4
          name = '4-Node Quadrilateral Element';
        case ElemType.QUAD8
          name = '8-Node Quadrilateral Element';
        case ElemType.TET4
          name = '4-Node Tetrahedral Element';
        case ElemType.TET10
          name = '10-Node Tetrahedral Element';
        case ElemType.HEX8
          name = '8-Node Hexahedral Element';
        case ElemType.HEX20
          name = '20-Node Hexahedral Element';
        case ElemType.WEDGE6
          name = '6-Node Wedge Element';
      end
    end
    
  end

  methods (Static)

    function etype = get_etype_by_Gmsh_etype(Gmsh_etype)
      % 静态函数, 根据 Gmsh 单元类型 (整型), 返回本程序的单元类型枚举常量
      switch Gmsh_etype
        case 1      % 2-node line
          etype = ElemType.LINE2;
        case 2      % 3-node triangle
          etype = ElemType.TRI3;
        case 3      % 4-node quadrangle
          etype = ElemType.QUAD4;
        case 4      % 4-node tetrahedron
          etype = ElemType.TET4;
        case 5      % 8-node hexahedron
          etype = ElemType.HEX8;
        case 6      % 6-node prism
          etype = ElemType.WEDGE6;
        case 7      % 5-node pyramid [not used]
          etype = ElemType.UNDEF;
        case 8      % 3-node second order line
          etype = ElemType.LINE3;
        case 9      % 6-node second order triangle
          etype = ElemType.TRI6;
        case 10     % 9-node second order quadrangle [not used]
          etype = ElemType.UNDEF;
        case 11     % 10-node second order tetrahedron
          etype = ElemType.TET10;
        case 12     % 27-node second order hexahedron [not used]
          etype = ElemType.UNDEF;
        case 13     % 18-node second order prism [not used]
          etype = ElemType.UNDEF;
        case 14     % 14-node second order pyramid 
          etype = ElemType.UNDEF;
        case 15     % 1-node point
          etype = ElemType.POINT;
        case 16     % 8-node second order quadrangle
          etype = ElemType.QUAD8;
        case 17     % 20-node second order hexahedron
          etype = ElemType.HEX20;
        otherwise
          etype = ElemType.UNDEF;
      end
    end
    
  end
  
end