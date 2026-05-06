/*===-- llvm-c/TargetMachine.h - Target Machine Library C Interface - C++ -*-=*\
|*                                                                            *|
|* Part of the LLVM Project, under the Apache License v2.0 with LLVM          *|
|* Exceptions.                                                                *|
|* See https://llvm.org/LICENSE.txt for license information.                  *|
|* SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception                    *|
|*                                                                            *|
|*===----------------------------------------------------------------------===*|
|*                                                                            *|
|* This header declares the C interface to the Target and TargetMachine       *|
|* classes, which can be used to generate assembly or object files.           *|
|*                                                                            *|
|* Many exotic languages can interoperate with C code but have a harder time  *|
|* with C++ due to name mangling. So in addition to C, this interface enables *|
|* tools written in such languages.                                           *|
|*                                                                            *|
\*===----------------------------------------------------------------------===*/
package llvm


when ODIN_OS == .Windows {
    foreign import lib {"system:LLVM.lib", "system:LTO.lib"}
} else {
    foreign import lib {"system:LLVM", "system:LTO"}
}


OpaqueTargetMachineOptions :: struct {}

/**
* @addtogroup LLVMCTarget
*
* @{
*/
TargetMachineOptionsRef :: ^OpaqueTargetMachineOptions
OpaqueTargetMachine :: struct {}
TargetMachineRef :: ^OpaqueTargetMachine
Target :: struct {}
TargetRef :: ^Target

CodeGenOptLevel :: enum u32 {
    None       = 0,
    Less       = 1,
    Default    = 2,
    Aggressive = 3,
}

RelocMode :: enum u32 {
    Default      = 0,
    Static       = 1,
    PIC          = 2,
    DynamicNoPic = 3,
    ROPI         = 4,
    RWPI         = 5,
    ROPI_RWPI    = 6,
}

CodeModel :: enum u32 {
    Default    = 0,
    JITDefault = 1,
    Tiny       = 2,
    Small      = 3,
    Kernel     = 4,
    Medium     = 5,
    Large      = 6,
}

CodeGenFileType :: enum u32 {
    AssemblyFile = 0,
    ObjectFile   = 1,
}

GlobalISelAbortMode :: enum u32 {
    Enable          = 0,
    Disable         = 1,
    DisableWithDiag = 2,
}

@(default_calling_convention = "c")
foreign lib {
    /** Returns the first llvm::Target in the registered targets list. */
    @(link_name = "LLVMGetFirstTarget")
    GetFirstTarget :: proc() -> TargetRef ---

    /** Returns the next llvm::Target given a previous one (or null if there's none) */
    @(link_name = "LLVMGetNextTarget")
    GetNextTarget :: proc(T: TargetRef) -> TargetRef ---

    /*===-- Target ------------------------------------------------------------===*/
    /** Finds the target corresponding to the given name and stores it in \p T.
	Returns 0 on success. */
    @(link_name = "LLVMGetTargetFromName")
    GetTargetFromName :: proc(Name: cstring) -> TargetRef ---

    /** Finds the target corresponding to the given triple and stores it in \p T.
	Returns 0 on success. Optionally returns any error in ErrorMessage.
	Use DisposeMessage to dispose the message. */
    @(link_name = "LLVMGetTargetFromTriple")
    GetTargetFromTriple :: proc(Triple: cstring, T: ^TargetRef, ErrorMessage: ^cstring) -> Bool ---

    /** Returns the name of a target. See llvm::Target::getName */
    @(link_name = "LLVMGetTargetName")
    GetTargetName :: proc(T: TargetRef) -> cstring ---

    /** Returns the description  of a target. See llvm::Target::getDescription */
    @(link_name = "LLVMGetTargetDescription")
    GetTargetDescription :: proc(T: TargetRef) -> cstring ---

    /** Returns if the target has a JIT */
    @(link_name = "LLVMTargetHasJIT")
    TargetHasJIT :: proc(T: TargetRef) -> Bool ---

    /** Returns if the target has a TargetMachine associated */
    @(link_name = "LLVMTargetHasTargetMachine")
    TargetHasTargetMachine :: proc(T: TargetRef) -> Bool ---

    /** Returns if the target as an ASM backend (required for emitting output) */
    @(link_name = "LLVMTargetHasAsmBackend")
    TargetHasAsmBackend :: proc(T: TargetRef) -> Bool ---

    /*===-- Target Machine ----------------------------------------------------===*/
    /**
	* Create a new set of options for an llvm::TargetMachine.
	*
	* The returned option structure must be released with
	* DisposeTargetMachineOptions() after the call to
	* CreateTargetMachineWithOptions().
	*/
    @(link_name = "LLVMCreateTargetMachineOptions")
    CreateTargetMachineOptions :: proc() -> TargetMachineOptionsRef ---

    /**
	* Dispose of an TargetMachineOptionsRef instance.
	*/
    @(link_name = "LLVMDisposeTargetMachineOptions")
    DisposeTargetMachineOptions :: proc(Options: TargetMachineOptionsRef) ---
    @(link_name = "LLVMTargetMachineOptionsSetCPU")
    TargetMachineOptionsSetCPU :: proc(Options: TargetMachineOptionsRef, CPU: cstring) ---

    /**
	* Set the list of features for the target machine.
	*
	* \param Features a comma-separated list of features.
	*/
    @(link_name = "LLVMTargetMachineOptionsSetFeatures")
    TargetMachineOptionsSetFeatures :: proc(Options: TargetMachineOptionsRef, Features: cstring) ---
    @(link_name = "LLVMTargetMachineOptionsSetABI")
    TargetMachineOptionsSetABI :: proc(Options: TargetMachineOptionsRef, ABI: cstring) ---
    @(link_name = "LLVMTargetMachineOptionsSetCodeGenOptLevel")
    TargetMachineOptionsSetCodeGenOptLevel :: proc(Options: TargetMachineOptionsRef, Level: CodeGenOptLevel) ---
    @(link_name = "LLVMTargetMachineOptionsSetRelocMode")
    TargetMachineOptionsSetRelocMode :: proc(Options: TargetMachineOptionsRef, Reloc: RelocMode) ---
    @(link_name = "LLVMTargetMachineOptionsSetCodeModel")
    TargetMachineOptionsSetCodeModel :: proc(Options: TargetMachineOptionsRef, CodeModel: CodeModel) ---

    /**
	* Create a new llvm::TargetMachine.
	*
	* \param T the target to create a machine for.
	* \param Triple a triple describing the target machine.
	* \param Options additional configuration (see
	*                CreateTargetMachineOptions()).
	*/
    @(link_name = "LLVMCreateTargetMachineWithOptions")
    CreateTargetMachineWithOptions :: proc(T: TargetRef, Triple: cstring, Options: TargetMachineOptionsRef) -> TargetMachineRef ---

    /** Creates a new llvm::TargetMachine. See llvm::Target::createTargetMachine */
    @(link_name = "LLVMCreateTargetMachine")
    CreateTargetMachine :: proc(T: TargetRef, Triple: cstring, CPU: cstring, Features: cstring, Level: CodeGenOptLevel, Reloc: RelocMode, CodeModel: CodeModel) -> TargetMachineRef ---

    /** Dispose the TargetMachineRef instance generated by
	CreateTargetMachine. */
    @(link_name = "LLVMDisposeTargetMachine")
    DisposeTargetMachine :: proc(T: TargetMachineRef) ---

    /** Returns the Target used in a TargetMachine */
    @(link_name = "LLVMGetTargetMachineTarget")
    GetTargetMachineTarget :: proc(T: TargetMachineRef) -> TargetRef ---

    /** Returns the triple used creating this target machine. See
	llvm::TargetMachine::getTriple. The result needs to be disposed with
	DisposeMessage. */
    @(link_name = "LLVMGetTargetMachineTriple")
    GetTargetMachineTriple :: proc(T: TargetMachineRef) -> cstring ---

    /** Returns the cpu used creating this target machine. See
	llvm::TargetMachine::getCPU. The result needs to be disposed with
	DisposeMessage. */
    @(link_name = "LLVMGetTargetMachineCPU")
    GetTargetMachineCPU :: proc(T: TargetMachineRef) -> cstring ---

    /** Returns the feature string used creating this target machine. See
	llvm::TargetMachine::getFeatureString. The result needs to be disposed with
	DisposeMessage. */
    @(link_name = "LLVMGetTargetMachineFeatureString")
    GetTargetMachineFeatureString :: proc(T: TargetMachineRef) -> cstring ---

    /** Create a DataLayout based on the targetMachine. */
    @(link_name = "LLVMCreateTargetDataLayout")
    CreateTargetDataLayout :: proc(T: TargetMachineRef) -> TargetDataRef ---

    /** Set the target machine's ASM verbosity. */
    @(link_name = "LLVMSetTargetMachineAsmVerbosity")
    SetTargetMachineAsmVerbosity :: proc(T: TargetMachineRef, VerboseAsm: Bool) ---

    /** Enable fast-path instruction selection. */
    @(link_name = "LLVMSetTargetMachineFastISel")
    SetTargetMachineFastISel :: proc(T: TargetMachineRef, Enable: Bool) ---

    /** Enable global instruction selection. */
    @(link_name = "LLVMSetTargetMachineGlobalISel")
    SetTargetMachineGlobalISel :: proc(T: TargetMachineRef, Enable: Bool) ---

    /** Set abort behaviour when global instruction selection fails to lower/select
	* an instruction. */
    @(link_name = "LLVMSetTargetMachineGlobalISelAbort")
    SetTargetMachineGlobalISelAbort :: proc(T: TargetMachineRef, Mode: GlobalISelAbortMode) ---

    /** Enable the MachineOutliner pass. */
    @(link_name = "LLVMSetTargetMachineMachineOutliner")
    SetTargetMachineMachineOutliner :: proc(T: TargetMachineRef, Enable: Bool) ---

    /** Emits an asm or object file for the given module to the filename. This
	wraps several c++ only classes (among them a file stream). Returns any
	error in ErrorMessage. Use DisposeMessage to dispose the message. */
    @(link_name = "LLVMTargetMachineEmitToFile")
    TargetMachineEmitToFile :: proc(T: TargetMachineRef, M: ModuleRef, Filename: cstring, codegen: CodeGenFileType, ErrorMessage: ^cstring) -> Bool ---

    /** Compile the LLVM IR stored in \p M and store the result in \p OutMemBuf. */
    @(link_name = "LLVMTargetMachineEmitToMemoryBuffer")
    TargetMachineEmitToMemoryBuffer :: proc(T: TargetMachineRef, M: ModuleRef, codegen: CodeGenFileType, ErrorMessage: ^cstring, OutMemBuf: ^MemoryBufferRef) -> Bool ---

    /*===-- Triple ------------------------------------------------------------===*/
    /** Get a triple for the host machine as a string. The result needs to be
	disposed with DisposeMessage. */
    @(link_name = "LLVMGetDefaultTargetTriple")
    GetDefaultTargetTriple :: proc() -> cstring ---

    /** Normalize a target triple. The result needs to be disposed with
	DisposeMessage. */
    @(link_name = "LLVMNormalizeTargetTriple")
    NormalizeTargetTriple :: proc(triple: cstring) -> cstring ---

    /** Get the host CPU as a string. The result needs to be disposed with
	DisposeMessage. */
    @(link_name = "LLVMGetHostCPUName")
    GetHostCPUName :: proc() -> cstring ---

    /** Get the host CPU's features as a string. The result needs to be disposed
	with DisposeMessage. */
    @(link_name = "LLVMGetHostCPUFeatures")
    GetHostCPUFeatures :: proc() -> cstring ---

    /** Adds the target-specific analysis passes to the pass manager. */
    @(link_name = "LLVMAddAnalysisPasses")
    AddAnalysisPasses :: proc(T: TargetMachineRef, PM: PassManagerRef) ---
}
