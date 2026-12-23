help([[
]])

unload("cray-mpich/9.2.0")

local root = "/ncrc/proj/epic/spack-stack/c7/spack-stack-2.1.1/envs/ue-oneapi-2025.3.1/modules"

-- higher priority = searched first; all are ahead of system (unprioritized) paths
prepend_path{"MODULEPATH", "/ncrc/proj/oar-reanalysis/usw/c7/modulefiles", priority=160}
prepend_path{"MODULEPATH", pathJoin(root, "cray-mpich/9.2.0/intel-oneapi-compilers/2025.3.1"), priority=150}
prepend_path{"MODULEPATH", pathJoin(root, "cray-mpich/9.2.0/gcc/16.1.0"), priority=140}
prepend_path{"MODULEPATH", pathJoin(root, "intel-oneapi-compilers/2025.3.1"), priority=130}
prepend_path{"MODULEPATH", pathJoin(root, "gcc/16.1.0"), priority=120}
prepend_path{"MODULEPATH", pathJoin(root, "Core"), priority=110}

local stack_python_ver=os.getenv("stack_python_ver") or "3.11.11"
local stack_oneapi_ver=os.getenv("stack_oneapi_ver") or "2025.3.1"
local stack_cray_mpich_ver=os.getenv("stack_cray_mpich_ver") or "9.2.0"
local cmake_ver=os.getenv("cmake_ver") or "3.31.11"
local crtm_fix_ver=os.getenv("crtm_fix_ver") or "3.1.2.0"

load(pathJoin("stack-intel-oneapi-compilers", stack_oneapi_ver))
load(pathJoin("stack-cray-mpich", stack_cray_mpich_ver))
load(pathJoin("python", stack_python_ver))
load(pathJoin("cmake", cmake_ver))

load("gsi_common")

pushenv("GSI_BINARY_SOURCE_DIR", "/gpfs/f7/oar-reanalysis/world-shared/role.sfs.reanalysis/fix/gsi/20251105")
setenv("CRTM_FIX", pathJoin("/gpfs/f7/oar-reanalysis/world-shared/role.sfs.reanalysis/fix/crtm", "v" .. crtm_fix_ver))

setenv("CC","icx")
setenv("FC","ifx")
setenv("CXX","icpx")
pushenv("CRAYPE_LINK_TYPE","dynamic")

unload("cray-libsci")
whatis("Description: GSI environment on GaeaC7 with Intel Compilers")
