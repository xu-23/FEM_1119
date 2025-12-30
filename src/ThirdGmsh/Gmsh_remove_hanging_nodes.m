function gmsh = Gmsh_remove_hanging_nodes(gmsh)
  
  nnd = size(gmsh.ndata,1);
  nhash = zeros(nnd,1);

  for iel = 1 : size(gmsh.edata,1)
  for ien = 6 : size(gmsh.edata,2)
    if (gmsh.edata(iel,ien) == 0) 
      break
    end

    en = gmsh.edata(iel,ien);
    nhash(en) = 1;
  end
  end
  
  k = 0;
  for ind = 1 : nnd
    if (nhash(ind) == 0) 
      continue
    end

    k = k + 1;
    nhash(ind) = k;
  end

  for ind = 1 : nnd
    gmsh.ndata(ind,1) = nhash(ind);
  end
  
  for iel = 1 : size(gmsh.edata,1)
  for ien = 6 : size(gmsh.edata,2)
    if (gmsh.edata(iel,ien) == 0) 
      break
    end

    en = gmsh.edata(iel,ien);
    gmsh.edata(iel,ien) = nhash(en);
  end
  end

end