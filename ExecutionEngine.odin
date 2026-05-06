/*===-- llvm-c/ExecutionEngine.h - ExecutionEngine Lib C Iface --*- C++ -*-===*\
|*                                                                            *|
|* Part of the LLVM Project, under the Apache License v2.0 with LLVM          *|
|* Exceptions.                                                                *|
|* See https://llvm.org/LICENSE.txt for license information.                  *|
|* SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception                    *|
|*                                                                            *|
|*===----------------------------------------------------------------------===*|
|*                                                                            *|
|* This header declares the C interface to libLLVMExecutionEngine.o, which    *|
|* implements various analyses of the LLVM IR.                                *|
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


import "core:c"

@(default_calling_convention = "c")
foreign lib {
    /**
	* Empty function used to force the linker to link MCJIT.
	* Has no effect when called on a pre-built library (dylib interface).
	*/
    @(link_name = "LLVMLinkInMCJIT")
    LinkInMCJIT :: proc() ---

    /**
	* Empty function used to force the linker to link the LLVM interpreter.
	* Has no effect when called on a pre-built library (dylib interface).
	*/
    @(link_name = "LLVMLinkInInterpreter")
    LinkInInterpreter :: proc() ---
}

OpaqueGenericValue :: struct {}
GenericValueRef :: ^OpaqueGenericValue
OpaqueExecutionEngine :: struct {}
ExecutionEngineRef :: ^OpaqueExecutionEngine
OpaqueMCJITMemoryManager :: struct {}
MCJITMemoryManagerRef :: ^OpaqueMCJITMemoryManager

MCJITCompilerOptions :: struct {
    OptLevel:           u32,
    CodeModel:          CodeModel,
    NoFramePointerElim: Bool,
    EnableFastISel:     Bool,
    MCJMM:              MCJITMemoryManagerRef,
}

@(default_calling_convention = "c")
foreign lib {
    /*===-- Operations on generic values --------------------------------------===*/
    @(link_name = "LLVMCreateGenericValueOfInt")
    CreateGenericValueOfInt :: proc(Ty: TypeRef, N: u64, IsSigned: Bool) -> GenericValueRef ---
    @(link_name = "LLVMCreateGenericValueOfPointer")
    CreateGenericValueOfPointer :: proc(P: rawptr) -> GenericValueRef ---
    @(link_name = "LLVMCreateGenericValueOfFloat")
    CreateGenericValueOfFloat :: proc(Ty: TypeRef, N: f64) -> GenericValueRef ---
    @(link_name = "LLVMGenericValueIntWidth")
    GenericValueIntWidth :: proc(GenValRef: GenericValueRef) -> u32 ---
    @(link_name = "LLVMGenericValueToInt")
    GenericValueToInt :: proc(GenVal: GenericValueRef, IsSigned: Bool) -> u64 ---
    @(link_name = "LLVMGenericValueToPointer")
    GenericValueToPointer :: proc(GenVal: GenericValueRef) -> rawptr ---
    @(link_name = "LLVMGenericValueToFloat")
    GenericValueToFloat :: proc(TyRef: TypeRef, GenVal: GenericValueRef) -> f64 ---
    @(link_name = "LLVMDisposeGenericValue")
    DisposeGenericValue :: proc(GenVal: GenericValueRef) ---

    /*===-- Operations on execution engines -----------------------------------===*/
    @(link_name = "LLVMCreateExecutionEngineForModule")
    CreateExecutionEngineForModule :: proc(OutEE: ^ExecutionEngineRef, M: ModuleRef, OutError: ^cstring) -> Bool ---
    @(link_name = "LLVMCreateInterpreterForModule")
    CreateInterpreterForModule :: proc(OutInterp: ^ExecutionEngineRef, M: ModuleRef, OutError: ^cstring) -> Bool ---
    @(link_name = "LLVMCreateJITCompilerForModule")
    CreateJITCompilerForModule :: proc(OutJIT: ^ExecutionEngineRef, M: ModuleRef, OptLevel: u32, OutError: ^cstring) -> Bool ---
    @(link_name = "LLVMInitializeMCJITCompilerOptions")
    InitializeMCJITCompilerOptions :: proc(Options: ^MCJITCompilerOptions, SizeOfOptions: i32) ---

    /**
	* Create an MCJIT execution engine for a module, with the given options. It is
	* the responsibility of the caller to ensure that all fields in Options up to
	* the given SizeOfOptions are initialized. It is correct to pass a smaller
	* value of SizeOfOptions that omits some fields. The canonical way of using
	* this is:
	*
	* MCJITCompilerOptions options;
	* InitializeMCJITCompilerOptions(&options, sizeof(options));
	* ... fill in those options you care about
	* CreateMCJITCompilerForModule(&jit, mod, &options, sizeof(options),
	*                                  &error);
	*
	* Note that this is also correct, though possibly suboptimal:
	*
	* CreateMCJITCompilerForModule(&jit, mod, 0, 0, &error);
	*/
    @(link_name = "LLVMCreateMCJITCompilerForModule")
    CreateMCJITCompilerForModule :: proc(OutJIT: ^ExecutionEngineRef, M: ModuleRef, Options: ^MCJITCompilerOptions, SizeOfOptions: i32, OutError: ^cstring) -> Bool ---
    @(link_name = "LLVMDisposeExecutionEngine")
    DisposeExecutionEngine :: proc(EE: ExecutionEngineRef) ---
    @(link_name = "LLVMRunStaticConstructors")
    RunStaticConstructors :: proc(EE: ExecutionEngineRef) ---
    @(link_name = "LLVMRunStaticDestructors")
    RunStaticDestructors :: proc(EE: ExecutionEngineRef) ---
    @(link_name = "LLVMRunFunctionAsMain")
    RunFunctionAsMain :: proc(EE: ExecutionEngineRef, F: ValueRef, ArgC: u32, ArgV: ^cstring, EnvP: ^cstring) -> i32 ---
    @(link_name = "LLVMRunFunction")
    RunFunction :: proc(EE: ExecutionEngineRef, F: ValueRef, NumArgs: u32, Args: ^GenericValueRef) -> GenericValueRef ---
    @(link_name = "LLVMFreeMachineCodeForFunction")
    FreeMachineCodeForFunction :: proc(EE: ExecutionEngineRef, F: ValueRef) ---
    @(link_name = "LLVMAddModule")
    AddModule :: proc(EE: ExecutionEngineRef, M: ModuleRef) ---
    @(link_name = "LLVMRemoveModule")
    RemoveModule :: proc(EE: ExecutionEngineRef, M: ModuleRef, OutMod: ^ModuleRef, OutError: ^cstring) -> Bool ---
    @(link_name = "LLVMFindFunction")
    FindFunction :: proc(EE: ExecutionEngineRef, Name: cstring, OutFn: ^ValueRef) -> Bool ---
    @(link_name = "LLVMRecompileAndRelinkFunction")
    RecompileAndRelinkFunction :: proc(EE: ExecutionEngineRef, Fn: ValueRef) -> rawptr ---
    @(link_name = "LLVMGetExecutionEngineTargetData")
    GetExecutionEngineTargetData :: proc(EE: ExecutionEngineRef) -> TargetDataRef ---
    @(link_name = "LLVMGetExecutionEngineTargetMachine")
    GetExecutionEngineTargetMachine :: proc(EE: ExecutionEngineRef) -> TargetMachineRef ---
    @(link_name = "LLVMAddGlobalMapping")
    AddGlobalMapping :: proc(EE: ExecutionEngineRef, Global: ValueRef, Addr: rawptr) ---
    @(link_name = "LLVMGetPointerToGlobal")
    GetPointerToGlobal :: proc(EE: ExecutionEngineRef, Global: ValueRef) -> rawptr ---
    @(link_name = "LLVMGetGlobalValueAddress")
    GetGlobalValueAddress :: proc(EE: ExecutionEngineRef, Name: cstring) -> u64 ---
    @(link_name = "LLVMGetFunctionAddress")
    GetFunctionAddress :: proc(EE: ExecutionEngineRef, Name: cstring) -> u64 ---

    /// Returns true on error, false on success. If true is returned then the error
    /// message is copied to OutStr and cleared in the ExecutionEngine instance.
    @(link_name = "LLVMExecutionEngineGetErrMsg")
    ExecutionEngineGetErrMsg :: proc(EE: ExecutionEngineRef, OutError: ^cstring) -> Bool ---
}

/*===-- Operations on memory managers -------------------------------------===*/
MemoryManagerAllocateCodeSectionCallback :: proc "c" (
    Opaque: rawptr,
    Size: c.uintptr_t,
    Alignment: u32,
    SectionID: u32,
    SectionName: cstring,
) -> ^u8
MemoryManagerAllocateDataSectionCallback :: proc "c" (
    Opaque: rawptr,
    Size: c.uintptr_t,
    Alignment: u32,
    SectionID: u32,
    SectionName: cstring,
    IsReadOnly: Bool,
) -> ^u8
MemoryManagerFinalizeMemoryCallback :: proc "c" (Opaque: rawptr, ErrMsg: ^cstring) -> Bool
MemoryManagerDestroyCallback :: proc "c" (Opaque: rawptr)

@(default_calling_convention = "c")
foreign lib {
    /**
	* Create a simple custom MCJIT memory manager. This memory manager can
	* intercept allocations in a module-oblivious way. This will return NULL
	* if any of the passed functions are NULL.
	*
	* @param Opaque An opaque client object to pass back to the callbacks.
	* @param AllocateCodeSection Allocate a block of memory for executable code.
	* @param AllocateDataSection Allocate a block of memory for data.
	* @param FinalizeMemory Set page permissions and flush cache. Return 0 on
	*   success, 1 on error.
	*/
    @(link_name = "LLVMCreateSimpleMCJITMemoryManager")
    CreateSimpleMCJITMemoryManager :: proc(Opaque: rawptr, AllocateCodeSection: MemoryManagerAllocateCodeSectionCallback, AllocateDataSection: MemoryManagerAllocateDataSectionCallback, FinalizeMemory: MemoryManagerFinalizeMemoryCallback, Destroy: MemoryManagerDestroyCallback) -> MCJITMemoryManagerRef ---
    @(link_name = "LLVMDisposeMCJITMemoryManager")
    DisposeMCJITMemoryManager :: proc(MM: MCJITMemoryManagerRef) ---

    /*===-- JIT Event Listener functions -------------------------------------===*/
    @(link_name = "LLVMCreateGDBRegistrationListener")
    CreateGDBRegistrationListener :: proc() -> JITEventListenerRef ---
    @(link_name = "LLVMCreateIntelJITEventListener")
    CreateIntelJITEventListener :: proc() -> JITEventListenerRef ---
    @(link_name = "LLVMCreateOProfileJITEventListener")
    CreateOProfileJITEventListener :: proc() -> JITEventListenerRef ---
    @(link_name = "LLVMCreatePerfJITEventListener")
    CreatePerfJITEventListener :: proc() -> JITEventListenerRef ---
}
