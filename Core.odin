/*===-- llvm-c/Core.h - Core Library C Interface ------------------*- C -*-===*\
|*                                                                            *|
|* Part of the LLVM Project, under the Apache License v2.0 with LLVM          *|
|* Exceptions.                                                                *|
|* See https://llvm.org/LICENSE.txt for license information.                  *|
|* SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception                    *|
|*                                                                            *|
|*===----------------------------------------------------------------------===*|
|*                                                                            *|
|* This header declares the C interface to libLLVMCore.a, which implements    *|
|* the LLVM intermediate representation.                                      *|
|*                                                                            *|
\*===----------------------------------------------------------------------===*/
package llvm


when ODIN_OS == .Windows {
    foreign import lib {"system:LLVM.lib", "system:LTO.lib"}
} else {
    foreign import lib {"system:LLVM", "system:LTO"}
}


/// External users depend on the following values being stable. It is not safe
/// to reorder them.
Opcode :: enum u32 {
    /* Terminator Instructions */
    Ret            = 1,
    Br             = 2,
    Switch         = 3,
    IndirectBr     = 4,
    Invoke         = 5,

    /* removed 6 due to API changes */
    Unreachable    = 7,
    CallBr         = 67,

    /* Standard Unary Operators */
    FNeg           = 66,

    /* Standard Binary Operators */
    Add            = 8,
    FAdd           = 9,
    Sub            = 10,
    FSub           = 11,
    Mul            = 12,
    FMul           = 13,
    UDiv           = 14,
    SDiv           = 15,
    FDiv           = 16,
    URem           = 17,
    SRem           = 18,
    FRem           = 19,

    /* Logical Operators */
    Shl            = 20,
    LShr           = 21,
    AShr           = 22,
    And            = 23,
    Or             = 24,
    Xor            = 25,

    /* Memory Operators */
    Alloca         = 26,
    Load           = 27,
    Store          = 28,
    GetElementPtr  = 29,

    /* Cast Operators */
    Trunc          = 30,
    ZExt           = 31,
    SExt           = 32,
    FPToUI         = 33,
    FPToSI         = 34,
    UIToFP         = 35,
    SIToFP         = 36,
    FPTrunc        = 37,
    FPExt          = 38,
    PtrToInt       = 39,
    PtrToAddr      = 69,
    IntToPtr       = 40,
    BitCast        = 41,
    AddrSpaceCast  = 60,

    /* Other Operators */
    ICmp           = 42,
    FCmp           = 43,
    PHI            = 44,
    Call           = 45,
    Select         = 46,
    UserOp1        = 47,
    UserOp2        = 48,
    VAArg          = 49,
    ExtractElement = 50,
    InsertElement  = 51,
    ShuffleVector  = 52,
    ExtractValue   = 53,
    InsertValue    = 54,
    Freeze         = 68,

    /* Atomic operators */
    Fence          = 55,
    AtomicCmpXchg  = 56,
    AtomicRMW      = 57,

    /* Exception Handling Operators */
    Resume         = 58,
    LandingPad     = 59,
    CleanupRet     = 61,
    CatchRet       = 62,
    CatchPad       = 63,
    CleanupPad     = 64,
    CatchSwitch    = 65,
}

TypeKind :: enum u32 {
    VoidTypeKind           = 0, /**< type with no size */
    HalfTypeKind           = 1, /**< 16 bit floating point type */
    FloatTypeKind          = 2, /**< 32 bit floating point type */
    DoubleTypeKind         = 3, /**< 64 bit floating point type */
    X86_FP80TypeKind       = 4, /**< 80 bit floating point type (X87) */
    FP128TypeKind          = 5, /**< 128 bit floating point type (112-bit mantissa)*/
    PPC_FP128TypeKind      = 6, /**< 128 bit floating point type (two 64-bits) */
    LabelTypeKind          = 7, /**< Labels */
    IntegerTypeKind        = 8, /**< Arbitrary bit width integers */
    FunctionTypeKind       = 9, /**< Functions */
    StructTypeKind         = 10, /**< Structures */
    ArrayTypeKind          = 11, /**< Arrays */
    PointerTypeKind        = 12, /**< Pointers */
    VectorTypeKind         = 13, /**< Fixed width SIMD vector type */
    MetadataTypeKind       = 14, /**< Metadata */

    /* 15 previously used by LLVMX86_MMXTypeKind */
    TokenTypeKind          = 16, /**< Tokens */
    ScalableVectorTypeKind = 17, /**< Scalable SIMD vector type */
    BFloatTypeKind         = 18, /**< 16 bit brain floating point type */
    X86_AMXTypeKind        = 19, /**< X86 AMX */
    TargetExtTypeKind      = 20, /**< Target extension type */
}

Linkage :: enum u32 {
    ExternalLinkage            = 0, /**< Externally visible function */
    AvailableExternallyLinkage = 1,
    LinkOnceAnyLinkage         = 2, /**< Keep one copy of function when linking (inline)*/
    LinkOnceODRLinkage         = 3, /**< Same, but only replaced by something
                            equivalent. */
    LinkOnceODRAutoHideLinkage = 4, /**< Obsolete */
    WeakAnyLinkage             = 5, /**< Keep one copy of function when linking (weak) */
    WeakODRLinkage             = 6, /**< Same, but only replaced by something
                            equivalent. */
    AppendingLinkage           = 7, /**< Special purpose, only applies to global arrays */
    InternalLinkage            = 8, /**< Rename collisions when linking (static
                               functions) */
    PrivateLinkage             = 9, /**< Like Internal, but omit from symbol table */
    DLLImportLinkage           = 10, /**< Obsolete */
    DLLExportLinkage           = 11, /**< Obsolete */
    ExternalWeakLinkage        = 12, /**< ExternalWeak linkage description */
    GhostLinkage               = 13, /**< Obsolete */
    CommonLinkage              = 14, /**< Tentative definitions */
    LinkerPrivateLinkage       = 15, /**< Like Private, but linker removes. */
    LinkerPrivateWeakLinkage   = 16, /**< Like LinkerPrivate, but is weak. */
}

Visibility :: enum u32 {
    DefaultVisibility   = 0, /**< The GV is visible */
    HiddenVisibility    = 1, /**< The GV is hidden */
    ProtectedVisibility = 2, /**< The GV is protected */
}

UnnamedAddr :: enum u32 {
    NoUnnamedAddr     = 0, /**< Address of the GV is significant. */
    LocalUnnamedAddr  = 1, /**< Address of the GV is locally insignificant. */
    GlobalUnnamedAddr = 2, /**< Address of the GV is globally insignificant. */
}

DLLStorageClass :: enum u32 {
    efaultStorageClass   = 0,
    LLImportStorageClass = 1, /**< Function to be imported from DLL. */
    LLExportStorageClass = 2, /**< Function to be accessible from DLL. */
}

CallConv :: enum u32 {
    CCallConv             = 0,
    FastCallConv          = 8,
    ColdCallConv          = 9,
    GHCCallConv           = 10,
    HiPECallConv          = 11,
    AnyRegCallConv        = 13,
    PreserveMostCallConv  = 14,
    PreserveAllCallConv   = 15,
    SwiftCallConv         = 16,
    CXXFASTTLSCallConv    = 17,
    X86StdcallCallConv    = 64,
    X86FastcallCallConv   = 65,
    ARMAPCSCallConv       = 66,
    ARMAAPCSCallConv      = 67,
    ARMAAPCSVFPCallConv   = 68,
    MSP430INTRCallConv    = 69,
    X86ThisCallCallConv   = 70,
    PTXKernelCallConv     = 71,
    PTXDeviceCallConv     = 72,
    SPIRFUNCCallConv      = 75,
    SPIRKERNELCallConv    = 76,
    IntelOCLBICallConv    = 77,
    X8664SysVCallConv     = 78,
    Win64CallConv         = 79,
    X86VectorCallCallConv = 80,
    HHVMCallConv          = 81,
    HHVMCCallConv         = 82,
    X86INTRCallConv       = 83,
    AVRINTRCallConv       = 84,
    AVRSIGNALCallConv     = 85,
    AVRBUILTINCallConv    = 86,
    AMDGPUVSCallConv      = 87,
    AMDGPUGSCallConv      = 88,
    AMDGPUPSCallConv      = 89,
    AMDGPUCSCallConv      = 90,
    AMDGPUKERNELCallConv  = 91,
    X86RegCallCallConv    = 92,
    AMDGPUHSCallConv      = 93,
    MSP430BUILTINCallConv = 94,
    AMDGPULSCallConv      = 95,
    AMDGPUESCallConv      = 96,
}

ValueKind :: enum u32 {
    ArgumentValueKind              = 0,
    BasicBlockValueKind            = 1,
    MemoryUseValueKind             = 2,
    MemoryDefValueKind             = 3,
    MemoryPhiValueKind             = 4,
    FunctionValueKind              = 5,
    GlobalAliasValueKind           = 6,
    GlobalIFuncValueKind           = 7,
    GlobalVariableValueKind        = 8,
    BlockAddressValueKind          = 9,
    ConstantExprValueKind          = 10,
    ConstantArrayValueKind         = 11,
    ConstantStructValueKind        = 12,
    ConstantVectorValueKind        = 13,
    UndefValueValueKind            = 14,
    ConstantAggregateZeroValueKind = 15,
    ConstantDataArrayValueKind     = 16,
    ConstantDataVectorValueKind    = 17,
    ConstantIntValueKind           = 18,
    ConstantFPValueKind            = 19,
    ConstantPointerNullValueKind   = 20,
    ConstantTokenNoneValueKind     = 21,
    MetadataAsValueValueKind       = 22,
    InlineAsmValueKind             = 23,
    InstructionValueKind           = 24,
    PoisonValueValueKind           = 25,
    ConstantTargetNoneValueKind    = 26,
    ConstantPtrAuthValueKind       = 27,
}

IntPredicate :: enum u32 {
    EQ  = 32, /**< equal */
    NE  = 33, /**< not equal */
    UGT = 34, /**< unsigned greater than */
    UGE = 35, /**< unsigned greater or equal */
    ULT = 36, /**< unsigned less than */
    ULE = 37, /**< unsigned less or equal */
    SGT = 38, /**< signed greater than */
    SGE = 39, /**< signed greater or equal */
    SLT = 40, /**< signed less than */
    SLE = 41, /**< signed less or equal */
}

RealPredicate :: enum u32 {
    PredicateFalse = 0, /**< Always false (always folded) */
    OEQ            = 1, /**< True if ordered and equal */
    OGT            = 2, /**< True if ordered and greater than */
    OGE            = 3, /**< True if ordered and greater than or equal */
    OLT            = 4, /**< True if ordered and less than */
    OLE            = 5, /**< True if ordered and less than or equal */
    ONE            = 6, /**< True if ordered and operands are unequal */
    ORD            = 7, /**< True if ordered (no nans) */
    UNO            = 8, /**< True if unordered: isnan(X) | isnan(Y) */
    UEQ            = 9, /**< True if unordered or equal */
    UGT            = 10, /**< True if unordered or greater than */
    UGE            = 11, /**< True if unordered, greater than, or equal */
    ULT            = 12, /**< True if unordered or less than */
    ULE            = 13, /**< True if unordered, less than, or equal */
    UNE            = 14, /**< True if unordered or not equal */
    PredicateTrue  = 15, /**< Always true (always folded) */
}

ThreadLocalMode :: enum u32 {
    NotThreadLocal         = 0,
    GeneralDynamicTLSModel = 1,
    LocalDynamicTLSModel   = 2,
    InitialExecTLSModel    = 3,
    LocalExecTLSModel      = 4,
}

AtomicOrdering :: enum u32 {
    NotAtomic              = 0, /**< A load or store which is not atomic */
    Unordered              = 1, /**< Lowest level of atomicity, guarantees
                                     somewhat sane results, lock free. */
    Monotonic              = 2, /**< guarantees that if you take all the
                                     operations affecting a specific address,
                                     a consistent ordering exists */
    Acquire                = 4, /**< Acquire provides a barrier of the sort
                                   necessary to acquire a lock to access other
                                   memory with normal loads and stores. */
    Release                = 5, /**< Release is similar to Acquire, but with
                                   a barrier of the sort necessary to release
                                   a lock. */
    AcquireRelease         = 6, /**< provides both an Acquire and a
                                          Release barrier (for fences and
                                          operations which both read and write
                                           memory). */
    SequentiallyConsistent = 7, /**< provides Acquire semantics
                                                 for loads and Release
                                                 semantics for stores.
                                                 Additionally, it guarantees
                                                 that a total ordering exists
                                                 between all
                                                 SequentiallyConsistent
                                                 operations. */
}

AtomicRMWBinOp :: enum u32 {
    Xchg     = 0, /**< Set the new value and return the one old */
    Add      = 1, /**< Add a value and return the old one */
    Sub      = 2, /**< Subtract a value and return the old one */
    And      = 3, /**< And a value and return the old one */
    Nand     = 4, /**< Not-And a value and return the old one */
    Or       = 5, /**< OR a value and return the old one */
    Xor      = 6, /**< Xor a value and return the old one */
    Max      = 7, /**< Sets the value if it's greater than the
                            original using a signed comparison and return
                            the old one */
    Min      = 8, /**< Sets the value if it's Smaller than the
                            original using a signed comparison and return
                            the old one */
    UMax     = 9, /**< Sets the value if it's greater than the
                           original using an unsigned comparison and return
                           the old one */
    UMin     = 10, /**< Sets the value if it's greater than the
                            original using an unsigned comparison and return
                            the old one */
    FAdd     = 11, /**< Add a floating point value and return the
                            old one */
    FSub     = 12, /**< Subtract a floating point value and return the
                          old one */
    FMax     = 13, /**< Sets the value if it's greater than the
                           original using an floating point comparison and
                           return the old one */
    FMin     = 14, /**< Sets the value if it's smaller than the
                           original using an floating point comparison and
                           return the old one */
    UIncWrap = 15, /**< Increments the value, wrapping back to zero
                               when incremented above input value */
    UDecWrap = 16, /**< Decrements the value, wrapping back to
                               the input value when decremented below zero */
    USubCond = 17, /**<Subtracts the value only if no unsigned
                                 overflow */
    USubSat  = 18, /**<Subtracts the value, clamping to zero */
    FMaximum = 19, /**< Sets the value if it's greater than the
                           original using an floating point comparison and
                           return the old one */
    FMinimum = 20, /**< Sets the value if it's smaller than the
                           original using an floating point comparison and
                           return the old one */
}

DiagnosticSeverity :: enum u32 {
    Error   = 0,
    Warning = 1,
    Remark  = 2,
    Note    = 3,
}

InlineAsmDialect :: enum u32 {
    ATT   = 0,
    Intel = 1,
}

ModuleFlagBehavior :: enum u32 {
    /**
	* Emits an error if two values disagree, otherwise the resulting value is
	* that of the operands.
	*
	* @see Module::ModFlagBehavior::Error
	*/
    Error        = 0,

    /**
	* Emits a warning if two values disagree. The result value will be the
	* operand for the flag from the first module being linked.
	*
	* @see Module::ModFlagBehavior::Warning
	*/
    Warning      = 1,

    /**
	* Adds a requirement that another module flag be present and have a
	* specified value after linking is performed. The value must be a metadata
	* pair, where the first element of the pair is the ID of the module flag
	* to be restricted, and the second element of the pair is the value the
	* module flag should be restricted to. This behavior can be used to
	* restrict the allowable results (via triggering of an error) of linking
	* IDs with the **Override** behavior.
	*
	* @see Module::ModFlagBehavior::Require
	*/
    Require      = 2,

    /**
	* Uses the specified value, regardless of the behavior or value of the
	* other module. If both modules specify **Override**, but the values
	* differ, an error will be emitted.
	*
	* @see Module::ModFlagBehavior::Override
	*/
    Override     = 3,

    /**
	* Appends the two values, which are required to be metadata nodes.
	*
	* @see Module::ModFlagBehavior::Append
	*/
    Append       = 4,

    /**
	* Appends the two values, which are required to be metadata
	* nodes. However, duplicate entries in the second list are dropped
	* during the append operation.
	*
	* @see Module::ModFlagBehavior::AppendUnique
	*/
    AppendUnique = 5,
}

LLVMAttributeReturnIndex :: 0
LLVMAttributeFunctionIndex :: -1

AttributeIndex :: u32

/**
* Tail call kind for SetTailCallKind and GetTailCallKind.
*
* Note that 'musttail' implies 'tail'.
*
* @see CallInst::TailCallKind
*/
TailCallKind :: enum u32 {
    None     = 0,
    Tail     = 1,
    MustTail = 2,
    NoTail   = 3,
}

LLVMFastMathAllowReassoc :: 1
LLVMFastMathNoNaNs :: 2
LLVMFastMathNoInfs :: 4
LLVMFastMathNoSignedZeros :: 8
LLVMFastMathAllowReciprocal :: 16
LLVMFastMathAllowContract :: 32
LLVMFastMathApproxFunc :: 64
LLVMFastMathNone :: 0
LLVMFastMathAll :: 127

/**
* Flags to indicate what fast-math-style optimizations are allowed
* on operations.
*
* See https://llvm.org/docs/LangRef.html#fast-math-flags
*/
FastMathFlags :: u32

LLVMGEPFlagInBounds :: 1
LLVMGEPFlagNUSW :: 2
LLVMGEPFlagNUW :: 4

/**
* Flags that constrain the allowed wrap semantics of a getelementptr
* instruction.
*
* See https://llvm.org/docs/LangRef.html#getelementptr-instruction
*/
GEPNoWrapFlags :: u32

DbgRecordKind :: enum u32 {
    Label   = 0,
    Declare = 1,
    Value   = 2,
    Assign  = 3,
}

@(default_calling_convention = "c")
foreign lib {
    /** Deallocate and destroy all ManagedStatic variables.
	@see llvm::llvm_shutdown
	@see ManagedStatic */
    @(link_name = "LLVMShutdown")
    Shutdown :: proc() ---

    /**
	* Return the major, minor, and patch version of LLVM
	*
	* The version components are returned via the function's three output
	* parameters or skipped if a NULL pointer was supplied.
	*/
    @(link_name = "LLVMGetVersion")
    GetVersion :: proc(Major: ^u32, Minor: ^u32, Patch: ^u32) ---

    /*===-- Error handling ----------------------------------------------------===*/
    @(link_name = "LLVMCreateMessage")
    CreateMessage :: proc(Message: cstring) -> cstring ---
    @(link_name = "LLVMDisposeMessage")
    DisposeMessage :: proc(Message: cstring) ---
}

/**
* @defgroup LLVMCCoreContext Contexts
*
* Contexts are execution states for the core LLVM IR system.
*
* Most types are tied to a context instance. Multiple contexts can
* exist simultaneously. A single context is not thread safe. However,
* different contexts can execute on different threads simultaneously.
*
* @{
*/
DiagnosticHandler :: proc "c" (_: DiagnosticInfoRef, _: rawptr)
YieldCallback :: proc "c" (_: ContextRef, _: rawptr)

@(default_calling_convention = "c")
foreign lib {
    /**
	* Create a new context.
	*
	* Every call to this function should be paired with a call to
	* ContextDispose() or the context will leak memory.
	*/
    @(link_name = "LLVMContextCreate")
    ContextCreate :: proc() -> ContextRef ---

    /**
	* Obtain the global context instance.
	*/
    @(link_name = "LLVMGetGlobalContext")
    GetGlobalContext :: proc() -> ContextRef ---

    /**
	* Set the diagnostic handler for this context.
	*/
    @(link_name = "LLVMContextSetDiagnosticHandler")
    ContextSetDiagnosticHandler :: proc(C: ContextRef, Handler: DiagnosticHandler, DiagnosticContext: rawptr) ---

    /**
	* Get the diagnostic handler of this context.
	*/
    @(link_name = "LLVMContextGetDiagnosticHandler")
    ContextGetDiagnosticHandler :: proc(C: ContextRef) -> DiagnosticHandler ---

    /**
	* Get the diagnostic context of this context.
	*/
    @(link_name = "LLVMContextGetDiagnosticContext")
    ContextGetDiagnosticContext :: proc(C: ContextRef) -> rawptr ---

    /**
	* Set the yield callback function for this context.
	*
	* @see LLVMContext::setYieldCallback()
	*/
    @(link_name = "LLVMContextSetYieldCallback")
    ContextSetYieldCallback :: proc(C: ContextRef, Callback: YieldCallback, OpaqueHandle: rawptr) ---

    /**
	* Retrieve whether the given context is set to discard all value names.
	*
	* @see LLVMContext::shouldDiscardValueNames()
	*/
    @(link_name = "LLVMContextShouldDiscardValueNames")
    ContextShouldDiscardValueNames :: proc(C: ContextRef) -> Bool ---

    /**
	* Set whether the given context discards all value names.
	*
	* If true, only the names of GlobalValue objects will be available in the IR.
	* This can be used to save memory and runtime, especially in release mode.
	*
	* @see LLVMContext::setDiscardValueNames()
	*/
    @(link_name = "LLVMContextSetDiscardValueNames")
    ContextSetDiscardValueNames :: proc(C: ContextRef, Discard: Bool) ---

    /**
	* Destroy a context instance.
	*
	* This should be called for every call to ContextCreate() or memory
	* will be leaked.
	*/
    @(link_name = "LLVMContextDispose")
    ContextDispose :: proc(C: ContextRef) ---

    /**
	* Return a string representation of the DiagnosticInfo. Use
	* DisposeMessage to free the string.
	*
	* @see DiagnosticInfo::print()
	*/
    @(link_name = "LLVMGetDiagInfoDescription")
    GetDiagInfoDescription :: proc(DI: DiagnosticInfoRef) -> cstring ---

    /**
	* Return an enum DiagnosticSeverity.
	*
	* @see DiagnosticInfo::getSeverity()
	*/
    @(link_name = "LLVMGetDiagInfoSeverity")
    GetDiagInfoSeverity :: proc(DI: DiagnosticInfoRef) -> DiagnosticSeverity ---
    @(link_name = "LLVMGetMDKindIDInContext")
    GetMDKindIDInContext :: proc(C: ContextRef, Name: cstring, SLen: u32) -> u32 ---
    @(link_name = "LLVMGetMDKindID")
    GetMDKindID :: proc(Name: cstring, SLen: u32) -> u32 ---

    /**
	* Maps a synchronization scope name to a ID unique within this context.
	*/
    @(link_name = "LLVMGetSyncScopeID")
    GetSyncScopeID :: proc(C: ContextRef, Name: cstring, SLen: i32) -> u32 ---

    /**
	* Return an unique id given the name of a enum attribute,
	* or 0 if no attribute by that name exists.
	*
	* See http://llvm.org/docs/LangRef.html#parameter-attributes
	* and http://llvm.org/docs/LangRef.html#function-attributes
	* for the list of available attributes.
	*
	* NB: Attribute names and/or id are subject to change without
	* going through the C API deprecation cycle.
	*/
    @(link_name = "LLVMGetEnumAttributeKindForName")
    GetEnumAttributeKindForName :: proc(Name: cstring, SLen: i32) -> u32 ---
    @(link_name = "LLVMGetLastEnumAttributeKind")
    GetLastEnumAttributeKind :: proc() -> u32 ---

    /**
	* Create an enum attribute.
	*/
    @(link_name = "LLVMCreateEnumAttribute")
    CreateEnumAttribute :: proc(C: ContextRef, KindID: u32, Val: u64) -> AttributeRef ---

    /**
	* Get the unique id corresponding to the enum attribute
	* passed as argument.
	*/
    @(link_name = "LLVMGetEnumAttributeKind")
    GetEnumAttributeKind :: proc(A: AttributeRef) -> u32 ---

    /**
	* Get the enum attribute's value. 0 is returned if none exists.
	*/
    @(link_name = "LLVMGetEnumAttributeValue")
    GetEnumAttributeValue :: proc(A: AttributeRef) -> u64 ---

    /**
	* Create a type attribute
	*/
    @(link_name = "LLVMCreateTypeAttribute")
    CreateTypeAttribute :: proc(C: ContextRef, KindID: u32, type_ref: TypeRef) -> AttributeRef ---

    /**
	* Get the type attribute's value.
	*/
    @(link_name = "LLVMGetTypeAttributeValue")
    GetTypeAttributeValue :: proc(A: AttributeRef) -> TypeRef ---

    /**
	* Create a ConstantRange attribute.
	*
	* LowerWords and UpperWords need to be NumBits divided by 64 rounded up
	* elements long.
	*/
    @(link_name = "LLVMCreateConstantRangeAttribute")
    CreateConstantRangeAttribute :: proc(C: ContextRef, KindID: u32, NumBits: u32, LowerWords: [^]u64, UpperWords: [^]u64) -> AttributeRef ---

    /**
	* Create a string attribute.
	*/
    @(link_name = "LLVMCreateStringAttribute")
    CreateStringAttribute :: proc(C: ContextRef, K: cstring, KLength: u32, V: cstring, VLength: u32) -> AttributeRef ---

    /**
	* Get the string attribute's kind.
	*/
    @(link_name = "LLVMGetStringAttributeKind")
    GetStringAttributeKind :: proc(A: AttributeRef, Length: ^u32) -> cstring ---

    /**
	* Get the string attribute's value.
	*/
    @(link_name = "LLVMGetStringAttributeValue")
    GetStringAttributeValue :: proc(A: AttributeRef, Length: ^u32) -> cstring ---

    /**
	* Check for the different types of attributes.
	*/
    @(link_name = "LLVMIsEnumAttribute")
    IsEnumAttribute :: proc(A: AttributeRef) -> Bool ---
    @(link_name = "LLVMIsStringAttribute")
    IsStringAttribute :: proc(A: AttributeRef) -> Bool ---
    @(link_name = "LLVMIsTypeAttribute")
    IsTypeAttribute :: proc(A: AttributeRef) -> Bool ---

    /**
	* Obtain a Type from a context by its registered name.
	*/
    @(link_name = "LLVMGetTypeByName2")
    GetTypeByName2 :: proc(C: ContextRef, Name: cstring) -> TypeRef ---

    /**
	* Create a new, empty module in the global context.
	*
	* This is equivalent to calling ModuleCreateWithNameInContext with
	* GetGlobalContext() as the context parameter.
	*
	* Every invocation should be paired with DisposeModule() or memory
	* will be leaked.
	*/
    @(link_name = "LLVMModuleCreateWithName")
    ModuleCreateWithName :: proc(ModuleID: cstring) -> ModuleRef ---

    /**
	* Create a new, empty module in a specific context.
	*
	* Every invocation should be paired with DisposeModule() or memory
	* will be leaked.
	*/
    @(link_name = "LLVMModuleCreateWithNameInContext")
    ModuleCreateWithNameInContext :: proc(ModuleID: cstring, C: ContextRef) -> ModuleRef ---

    /**
	* Return an exact copy of the specified module.
	*/
    @(link_name = "LLVMCloneModule")
    CloneModule :: proc(M: ModuleRef) -> ModuleRef ---

    /**
	* Destroy a module instance.
	*
	* This must be called for every created module or memory will be
	* leaked.
	*/
    @(link_name = "LLVMDisposeModule")
    DisposeModule :: proc(M: ModuleRef) ---

    /**
	* Soon to be deprecated.
	* See https://llvm.org/docs/RemoveDIsDebugInfo.html#c-api-changes
	*
	* Returns true if the module is in the new debug info mode which uses
	* non-instruction debug records instead of debug intrinsics for variable
	* location tracking.
	*/
    @(link_name = "LLVMIsNewDbgInfoFormat")
    IsNewDbgInfoFormat :: proc(M: ModuleRef) -> Bool ---

    /**
	* Soon to be deprecated.
	* See https://llvm.org/docs/RemoveDIsDebugInfo.html#c-api-changes
	*
	* Convert module into desired debug info format.
	*/
    @(link_name = "LLVMSetIsNewDbgInfoFormat")
    SetIsNewDbgInfoFormat :: proc(M: ModuleRef, UseNewFormat: Bool) ---

    /**
	* Obtain the identifier of a module.
	*
	* @param M Module to obtain identifier of
	* @param Len Out parameter which holds the length of the returned string.
	* @return The identifier of M.
	* @see Module::getModuleIdentifier()
	*/
    @(link_name = "LLVMGetModuleIdentifier")
    GetModuleIdentifier :: proc(M: ModuleRef, Len: ^i32) -> cstring ---

    /**
	* Set the identifier of a module to a string Ident with length Len.
	*
	* @param M The module to set identifier
	* @param Ident The string to set M's identifier to
	* @param Len Length of Ident
	* @see Module::setModuleIdentifier()
	*/
    @(link_name = "LLVMSetModuleIdentifier")
    SetModuleIdentifier :: proc(M: ModuleRef, Ident: cstring, Len: i32) ---

    /**
	* Obtain the module's original source file name.
	*
	* @param M Module to obtain the name of
	* @param Len Out parameter which holds the length of the returned string
	* @return The original source file name of M
	* @see Module::getSourceFileName()
	*/
    @(link_name = "LLVMGetSourceFileName")
    GetSourceFileName :: proc(M: ModuleRef, Len: ^i32) -> cstring ---

    /**
	* Set the original source file name of a module to a string Name with length
	* Len.
	*
	* @param M The module to set the source file name of
	* @param Name The string to set M's source file name to
	* @param Len Length of Name
	* @see Module::setSourceFileName()
	*/
    @(link_name = "LLVMSetSourceFileName")
    SetSourceFileName :: proc(M: ModuleRef, Name: cstring, Len: i32) ---

    /**
	* Obtain the data layout for a module.
	*
	* @see Module::getDataLayoutStr()
	*
	* GetDataLayout is DEPRECATED, as the name is not only incorrect,
	* but match the name of another method on the module. Prefer the use
	* of GetDataLayoutStr, which is not ambiguous.
	*/
    @(link_name = "LLVMGetDataLayoutStr")
    GetDataLayoutStr :: proc(M: ModuleRef) -> cstring ---
    @(link_name = "LLVMGetDataLayout")
    GetDataLayout :: proc(M: ModuleRef) -> cstring ---

    /**
	* Set the data layout for a module.
	*
	* @see Module::setDataLayout()
	*/
    @(link_name = "LLVMSetDataLayout")
    SetDataLayout :: proc(M: ModuleRef, DataLayoutStr: cstring) ---

    /**
	* Obtain the target triple for a module.
	*
	* @see Module::getTargetTriple()
	*/
    @(link_name = "LLVMGetTarget")
    GetTarget :: proc(M: ModuleRef) -> cstring ---

    /**
	* Set the target triple for a module.
	*
	* @see Module::setTargetTriple()
	*/
    @(link_name = "LLVMSetTarget")
    SetTarget :: proc(M: ModuleRef, Triple: cstring) ---

    /**
	* Returns the module flags as an array of flag-key-value triples.  The caller
	* is responsible for freeing this array by calling
	* \c DisposeModuleFlagsMetadata.
	*
	* @see Module::getModuleFlagsMetadata()
	*/
    @(link_name = "LLVMCopyModuleFlagsMetadata")
    CopyModuleFlagsMetadata :: proc(M: ModuleRef, Len: ^i32) -> ^ModuleFlagEntry ---

    /**
	* Destroys module flags metadata entries.
	*/
    @(link_name = "LLVMDisposeModuleFlagsMetadata")
    DisposeModuleFlagsMetadata :: proc(Entries: ^ModuleFlagEntry) ---

    /**
	* Returns the flag behavior for a module flag entry at a specific index.
	*
	* @see Module::ModuleFlagEntry::Behavior
	*/
    @(link_name = "LLVMModuleFlagEntriesGetFlagBehavior")
    ModuleFlagEntriesGetFlagBehavior :: proc(Entries: ^ModuleFlagEntry, Index: u32) -> ModuleFlagBehavior ---

    /**
	* Returns the key for a module flag entry at a specific index.
	*
	* @see Module::ModuleFlagEntry::Key
	*/
    @(link_name = "LLVMModuleFlagEntriesGetKey")
    ModuleFlagEntriesGetKey :: proc(Entries: ^ModuleFlagEntry, Index: u32, Len: ^i32) -> cstring ---

    /**
	* Returns the metadata for a module flag entry at a specific index.
	*
	* @see Module::ModuleFlagEntry::Val
	*/
    @(link_name = "LLVMModuleFlagEntriesGetMetadata")
    ModuleFlagEntriesGetMetadata :: proc(Entries: ^ModuleFlagEntry, Index: u32) -> MetadataRef ---

    /**
	* Add a module-level flag to the module-level flags metadata if it doesn't
	* already exist.
	*
	* @see Module::getModuleFlag()
	*/
    @(link_name = "LLVMGetModuleFlag")
    GetModuleFlag :: proc(M: ModuleRef, Key: cstring, KeyLen: i32) -> MetadataRef ---

    /**
	* Add a module-level flag to the module-level flags metadata if it doesn't
	* already exist.
	*
	* @see Module::addModuleFlag()
	*/
    @(link_name = "LLVMAddModuleFlag")
    AddModuleFlag :: proc(M: ModuleRef, Behavior: ModuleFlagBehavior, Key: cstring, KeyLen: i32, Val: MetadataRef) ---

    /**
	* Dump a representation of a module to stderr.
	*
	* @see Module::dump()
	*/
    @(link_name = "LLVMDumpModule")
    DumpModule :: proc(M: ModuleRef) ---

    /**
	* Print a representation of a module to a file. The ErrorMessage needs to be
	* disposed with DisposeMessage. Returns 0 on success, 1 otherwise.
	*
	* @see Module::print()
	*/
    @(link_name = "LLVMPrintModuleToFile")
    PrintModuleToFile :: proc(M: ModuleRef, Filename: cstring, ErrorMessage: ^cstring) -> Bool ---

    /**
	* Return a string representation of the module. Use
	* DisposeMessage to free the string.
	*
	* @see Module::print()
	*/
    @(link_name = "LLVMPrintModuleToString")
    PrintModuleToString :: proc(M: ModuleRef) -> cstring ---

    /**
	* Get inline assembly for a module.
	*
	* @see Module::getModuleInlineAsm()
	*/
    @(link_name = "LLVMGetModuleInlineAsm")
    GetModuleInlineAsm :: proc(M: ModuleRef, Len: ^i32) -> cstring ---

    /**
	* Set inline assembly for a module.
	*
	* @see Module::setModuleInlineAsm()
	*/
    @(link_name = "LLVMSetModuleInlineAsm2")
    SetModuleInlineAsm2 :: proc(M: ModuleRef, Asm: cstring, Len: i32) ---

    /**
	* Append inline assembly to a module.
	*
	* @see Module::appendModuleInlineAsm()
	*/
    @(link_name = "LLVMAppendModuleInlineAsm")
    AppendModuleInlineAsm :: proc(M: ModuleRef, Asm: cstring, Len: i32) ---

    /**
	* Create the specified uniqued inline asm string.
	*
	* @see InlineAsm::get()
	*/
    @(link_name = "LLVMGetInlineAsm")
    GetInlineAsm :: proc(Ty: TypeRef, AsmString: cstring, AsmStringSize: i32, Constraints: cstring, ConstraintsSize: i32, HasSideEffects: Bool, IsAlignStack: Bool, Dialect: InlineAsmDialect, CanThrow: Bool) -> ValueRef ---

    /**
	* Get the template string used for an inline assembly snippet
	*
	*/
    @(link_name = "LLVMGetInlineAsmAsmString")
    GetInlineAsmAsmString :: proc(InlineAsmVal: ValueRef, Len: ^i32) -> cstring ---

    /**
	* Get the raw constraint string for an inline assembly snippet
	*
	*/
    @(link_name = "LLVMGetInlineAsmConstraintString")
    GetInlineAsmConstraintString :: proc(InlineAsmVal: ValueRef, Len: ^i32) -> cstring ---

    /**
	* Get the dialect used by the inline asm snippet
	*
	*/
    @(link_name = "LLVMGetInlineAsmDialect")
    GetInlineAsmDialect :: proc(InlineAsmVal: ValueRef) -> InlineAsmDialect ---

    /**
	* Get the function type of the inline assembly snippet. The same type that
	* was passed into GetInlineAsm originally
	*
	* @see GetInlineAsm
	*
	*/
    @(link_name = "LLVMGetInlineAsmFunctionType")
    GetInlineAsmFunctionType :: proc(InlineAsmVal: ValueRef) -> TypeRef ---

    /**
	* Get if the inline asm snippet has side effects
	*
	*/
    @(link_name = "LLVMGetInlineAsmHasSideEffects")
    GetInlineAsmHasSideEffects :: proc(InlineAsmVal: ValueRef) -> Bool ---

    /**
	* Get if the inline asm snippet needs an aligned stack
	*
	*/
    @(link_name = "LLVMGetInlineAsmNeedsAlignedStack")
    GetInlineAsmNeedsAlignedStack :: proc(InlineAsmVal: ValueRef) -> Bool ---

    /**
	* Get if the inline asm snippet may unwind the stack
	*
	*/
    @(link_name = "LLVMGetInlineAsmCanUnwind")
    GetInlineAsmCanUnwind :: proc(InlineAsmVal: ValueRef) -> Bool ---

    /**
	* Obtain the context to which this module is associated.
	*
	* @see Module::getContext()
	*/
    @(link_name = "LLVMGetModuleContext")
    GetModuleContext :: proc(M: ModuleRef) -> ContextRef ---

    /** Deprecated: Use GetTypeByName2 instead. */
    @(link_name = "LLVMGetTypeByName")
    GetTypeByName :: proc(M: ModuleRef, Name: cstring) -> TypeRef ---

    /**
	* Obtain an iterator to the first NamedMDNode in a Module.
	*
	* @see llvm::Module::named_metadata_begin()
	*/
    @(link_name = "LLVMGetFirstNamedMetadata")
    GetFirstNamedMetadata :: proc(M: ModuleRef) -> NamedMDNodeRef ---

    /**
	* Obtain an iterator to the last NamedMDNode in a Module.
	*
	* @see llvm::Module::named_metadata_end()
	*/
    @(link_name = "LLVMGetLastNamedMetadata")
    GetLastNamedMetadata :: proc(M: ModuleRef) -> NamedMDNodeRef ---

    /**
	* Advance a NamedMDNode iterator to the next NamedMDNode.
	*
	* Returns NULL if the iterator was already at the end and there are no more
	* named metadata nodes.
	*/
    @(link_name = "LLVMGetNextNamedMetadata")
    GetNextNamedMetadata :: proc(NamedMDNode: NamedMDNodeRef) -> NamedMDNodeRef ---

    /**
	* Decrement a NamedMDNode iterator to the previous NamedMDNode.
	*
	* Returns NULL if the iterator was already at the beginning and there are
	* no previous named metadata nodes.
	*/
    @(link_name = "LLVMGetPreviousNamedMetadata")
    GetPreviousNamedMetadata :: proc(NamedMDNode: NamedMDNodeRef) -> NamedMDNodeRef ---

    /**
	* Retrieve a NamedMDNode with the given name, returning NULL if no such
	* node exists.
	*
	* @see llvm::Module::getNamedMetadata()
	*/
    @(link_name = "LLVMGetNamedMetadata")
    GetNamedMetadata :: proc(M: ModuleRef, Name: cstring, NameLen: i32) -> NamedMDNodeRef ---

    /**
	* Retrieve a NamedMDNode with the given name, creating a new node if no such
	* node exists.
	*
	* @see llvm::Module::getOrInsertNamedMetadata()
	*/
    @(link_name = "LLVMGetOrInsertNamedMetadata")
    GetOrInsertNamedMetadata :: proc(M: ModuleRef, Name: cstring, NameLen: i32) -> NamedMDNodeRef ---

    /**
	* Retrieve the name of a NamedMDNode.
	*
	* @see llvm::NamedMDNode::getName()
	*/
    @(link_name = "LLVMGetNamedMetadataName")
    GetNamedMetadataName :: proc(NamedMD: NamedMDNodeRef, NameLen: ^i32) -> cstring ---

    /**
	* Obtain the number of operands for named metadata in a module.
	*
	* @see llvm::Module::getNamedMetadata()
	*/
    @(link_name = "LLVMGetNamedMetadataNumOperands")
    GetNamedMetadataNumOperands :: proc(M: ModuleRef, Name: cstring) -> u32 ---

    /**
	* Obtain the named metadata operands for a module.
	*
	* The passed ValueRef pointer should refer to an array of
	* ValueRef at least GetNamedMetadataNumOperands long. This
	* array will be populated with the ValueRef instances. Each
	* instance corresponds to a llvm::MDNode.
	*
	* @see llvm::Module::getNamedMetadata()
	* @see llvm::MDNode::getOperand()
	*/
    @(link_name = "LLVMGetNamedMetadataOperands")
    GetNamedMetadataOperands :: proc(M: ModuleRef, Name: cstring, Dest: ^ValueRef) ---

    /**
	* Add an operand to named metadata.
	*
	* @see llvm::Module::getNamedMetadata()
	* @see llvm::MDNode::addOperand()
	*/
    @(link_name = "LLVMAddNamedMetadataOperand")
    AddNamedMetadataOperand :: proc(M: ModuleRef, Name: cstring, Val: ValueRef) ---

    /**
	* Return the directory of the debug location for this value, which must be
	* an llvm::Instruction, llvm::GlobalVariable, or llvm::Function.
	*
	* @see llvm::Instruction::getDebugLoc()
	* @see llvm::GlobalVariable::getDebugInfo()
	* @see llvm::Function::getSubprogram()
	*/
    @(link_name = "LLVMGetDebugLocDirectory")
    GetDebugLocDirectory :: proc(Val: ValueRef, Length: ^u32) -> cstring ---

    /**
	* Return the filename of the debug location for this value, which must be
	* an llvm::Instruction, llvm::GlobalVariable, or llvm::Function.
	*
	* @see llvm::Instruction::getDebugLoc()
	* @see llvm::GlobalVariable::getDebugInfo()
	* @see llvm::Function::getSubprogram()
	*/
    @(link_name = "LLVMGetDebugLocFilename")
    GetDebugLocFilename :: proc(Val: ValueRef, Length: ^u32) -> cstring ---

    /**
	* Return the line number of the debug location for this value, which must be
	* an llvm::Instruction, llvm::GlobalVariable, or llvm::Function.
	*
	* @see llvm::Instruction::getDebugLoc()
	* @see llvm::GlobalVariable::getDebugInfo()
	* @see llvm::Function::getSubprogram()
	*/
    @(link_name = "LLVMGetDebugLocLine")
    GetDebugLocLine :: proc(Val: ValueRef) -> u32 ---

    /**
	* Return the column number of the debug location for this value, which must be
	* an llvm::Instruction.
	*
	* @see llvm::Instruction::getDebugLoc()
	*/
    @(link_name = "LLVMGetDebugLocColumn")
    GetDebugLocColumn :: proc(Val: ValueRef) -> u32 ---

    /**
	* Add a function to a module under a specified name.
	*
	* @see llvm::Function::Create()
	*/
    @(link_name = "LLVMAddFunction")
    AddFunction :: proc(M: ModuleRef, Name: cstring, FunctionTy: TypeRef) -> ValueRef ---

    /**
	* Obtain or insert a function into a module.
	*
	* If a function with the specified name already exists in the module, it
	* is returned. Otherwise, a new function is created in the module with the
	* specified name and type and is returned.
	*
	* The returned value corresponds to a llvm::Function instance.
	*
	* @see llvm::Module::getOrInsertFunction()
	*/
    @(link_name = "LLVMGetOrInsertFunction")
    GetOrInsertFunction :: proc(M: ModuleRef, Name: cstring, NameLen: i32, FunctionTy: TypeRef) -> ValueRef ---

    /**
	* Obtain a Function value from a Module by its name.
	*
	* The returned value corresponds to a llvm::Function value.
	*
	* @see llvm::Module::getFunction()
	*/
    @(link_name = "LLVMGetNamedFunction")
    GetNamedFunction :: proc(M: ModuleRef, Name: cstring) -> ValueRef ---

    /**
	* Obtain a Function value from a Module by its name.
	*
	* The returned value corresponds to a llvm::Function value.
	*
	* @see llvm::Module::getFunction()
	*/
    @(link_name = "LLVMGetNamedFunctionWithLength")
    GetNamedFunctionWithLength :: proc(M: ModuleRef, Name: cstring, Length: i32) -> ValueRef ---

    /**
	* Obtain an iterator to the first Function in a Module.
	*
	* @see llvm::Module::begin()
	*/
    @(link_name = "LLVMGetFirstFunction")
    GetFirstFunction :: proc(M: ModuleRef) -> ValueRef ---

    /**
	* Obtain an iterator to the last Function in a Module.
	*
	* @see llvm::Module::end()
	*/
    @(link_name = "LLVMGetLastFunction")
    GetLastFunction :: proc(M: ModuleRef) -> ValueRef ---

    /**
	* Advance a Function iterator to the next Function.
	*
	* Returns NULL if the iterator was already at the end and there are no more
	* functions.
	*/
    @(link_name = "LLVMGetNextFunction")
    GetNextFunction :: proc(Fn: ValueRef) -> ValueRef ---

    /**
	* Decrement a Function iterator to the previous Function.
	*
	* Returns NULL if the iterator was already at the beginning and there are
	* no previous functions.
	*/
    @(link_name = "LLVMGetPreviousFunction")
    GetPreviousFunction :: proc(Fn: ValueRef) -> ValueRef ---

    /** Deprecated: Use SetModuleInlineAsm2 instead. */
    @(link_name = "LLVMSetModuleInlineAsm")
    SetModuleInlineAsm :: proc(M: ModuleRef, Asm: cstring) ---

    /**
	* Obtain the enumerated type of a Type instance.
	*
	* @see llvm::Type:getTypeID()
	*/
    @(link_name = "LLVMGetTypeKind")
    GetTypeKind :: proc(Ty: TypeRef) -> TypeKind ---

    /**
	* Whether the type has a known size.
	*
	* Things that don't have a size are abstract types, labels, and void.a
	*
	* @see llvm::Type::isSized()
	*/
    @(link_name = "LLVMTypeIsSized")
    TypeIsSized :: proc(Ty: TypeRef) -> Bool ---

    /**
	* Obtain the context to which this type instance is associated.
	*
	* @see llvm::Type::getContext()
	*/
    @(link_name = "LLVMGetTypeContext")
    GetTypeContext :: proc(Ty: TypeRef) -> ContextRef ---

    /**
	* Dump a representation of a type to stderr.
	*
	* @see llvm::Type::dump()
	*/
    @(link_name = "LLVMDumpType")
    DumpType :: proc(Val: TypeRef) ---

    /**
	* Return a string representation of the type. Use
	* DisposeMessage to free the string.
	*
	* @see llvm::Type::print()
	*/
    @(link_name = "LLVMPrintTypeToString")
    PrintTypeToString :: proc(Val: TypeRef) -> cstring ---

    /**
	* Obtain an integer type from a context with specified bit width.
	*/
    @(link_name = "LLVMInt1TypeInContext")
    Int1TypeInContext :: proc(C: ContextRef) -> TypeRef ---
    @(link_name = "LLVMInt8TypeInContext")
    Int8TypeInContext :: proc(C: ContextRef) -> TypeRef ---
    @(link_name = "LLVMInt16TypeInContext")
    Int16TypeInContext :: proc(C: ContextRef) -> TypeRef ---
    @(link_name = "LLVMInt32TypeInContext")
    Int32TypeInContext :: proc(C: ContextRef) -> TypeRef ---
    @(link_name = "LLVMInt64TypeInContext")
    Int64TypeInContext :: proc(C: ContextRef) -> TypeRef ---
    @(link_name = "LLVMInt128TypeInContext")
    Int128TypeInContext :: proc(C: ContextRef) -> TypeRef ---
    @(link_name = "LLVMIntTypeInContext")
    IntTypeInContext :: proc(C: ContextRef, NumBits: u32) -> TypeRef ---

    /**
	* Obtain an integer type from the global context with a specified bit
	* width.
	*/
    @(link_name = "LLVMInt1Type")
    Int1Type :: proc() -> TypeRef ---
    @(link_name = "LLVMInt8Type")
    Int8Type :: proc() -> TypeRef ---
    @(link_name = "LLVMInt16Type")
    Int16Type :: proc() -> TypeRef ---
    @(link_name = "LLVMInt32Type")
    Int32Type :: proc() -> TypeRef ---
    @(link_name = "LLVMInt64Type")
    Int64Type :: proc() -> TypeRef ---
    @(link_name = "LLVMInt128Type")
    Int128Type :: proc() -> TypeRef ---
    @(link_name = "LLVMIntType")
    IntType :: proc(NumBits: u32) -> TypeRef ---
    @(link_name = "LLVMGetIntTypeWidth")
    GetIntTypeWidth :: proc(IntegerTy: TypeRef) -> u32 ---

    /**
	* Obtain a 16-bit floating point type from a context.
	*/
    @(link_name = "LLVMHalfTypeInContext")
    HalfTypeInContext :: proc(C: ContextRef) -> TypeRef ---

    /**
	* Obtain a 16-bit brain floating point type from a context.
	*/
    @(link_name = "LLVMBFloatTypeInContext")
    BFloatTypeInContext :: proc(C: ContextRef) -> TypeRef ---

    /**
	* Obtain a 32-bit floating point type from a context.
	*/
    @(link_name = "LLVMFloatTypeInContext")
    FloatTypeInContext :: proc(C: ContextRef) -> TypeRef ---

    /**
	* Obtain a 64-bit floating point type from a context.
	*/
    @(link_name = "LLVMDoubleTypeInContext")
    DoubleTypeInContext :: proc(C: ContextRef) -> TypeRef ---

    /**
	* Obtain a 80-bit floating point type (X87) from a context.
	*/
    @(link_name = "LLVMX86FP80TypeInContext")
    X86FP80TypeInContext :: proc(C: ContextRef) -> TypeRef ---

    /**
	* Obtain a 128-bit floating point type (112-bit mantissa) from a
	* context.
	*/
    @(link_name = "LLVMFP128TypeInContext")
    FP128TypeInContext :: proc(C: ContextRef) -> TypeRef ---

    /**
	* Obtain a 128-bit floating point type (two 64-bits) from a context.
	*/
    @(link_name = "LLVMPPCFP128TypeInContext")
    PPCFP128TypeInContext :: proc(C: ContextRef) -> TypeRef ---

    /**
	* Obtain a floating point type from the global context.
	*
	* These map to the functions in this group of the same name.
	*/
    @(link_name = "LLVMHalfType")
    HalfType :: proc() -> TypeRef ---
    @(link_name = "LLVMBFloatType")
    BFloatType :: proc() -> TypeRef ---
    @(link_name = "LLVMFloatType")
    FloatType :: proc() -> TypeRef ---
    @(link_name = "LLVMDoubleType")
    DoubleType :: proc() -> TypeRef ---
    @(link_name = "LLVMX86FP80Type")
    X86FP80Type :: proc() -> TypeRef ---
    @(link_name = "LLVMFP128Type")
    FP128Type :: proc() -> TypeRef ---
    @(link_name = "LLVMPPCFP128Type")
    PPCFP128Type :: proc() -> TypeRef ---

    /**
	* Obtain a function type consisting of a specified signature.
	*
	* The function is defined as a tuple of a return Type, a list of
	* parameter types, and whether the function is variadic.
	*/
    @(link_name = "LLVMFunctionType")
    FunctionType :: proc(ReturnType: TypeRef, ParamTypes: ^TypeRef, ParamCount: u32, IsVarArg: Bool) -> TypeRef ---

    /**
	* Returns whether a function type is variadic.
	*/
    @(link_name = "LLVMIsFunctionVarArg")
    IsFunctionVarArg :: proc(FunctionTy: TypeRef) -> Bool ---

    /**
	* Obtain the Type this function Type returns.
	*/
    @(link_name = "LLVMGetReturnType")
    GetReturnType :: proc(FunctionTy: TypeRef) -> TypeRef ---

    /**
	* Obtain the number of parameters this function accepts.
	*/
    @(link_name = "LLVMCountParamTypes")
    CountParamTypes :: proc(FunctionTy: TypeRef) -> u32 ---

    /**
	* Obtain the types of a function's parameters.
	*
	* The Dest parameter should point to a pre-allocated array of
	* TypeRef at least CountParamTypes() large. On return, the
	* first CountParamTypes() entries in the array will be populated
	* with TypeRef instances.
	*
	* @param FunctionTy The function type to operate on.
	* @param Dest Memory address of an array to be filled with result.
	*/
    @(link_name = "LLVMGetParamTypes")
    GetParamTypes :: proc(FunctionTy: TypeRef, Dest: ^TypeRef) ---

    /**
	* Create a new structure type in a context.
	*
	* A structure is specified by a list of inner elements/types and
	* whether these can be packed together.
	*
	* @see llvm::StructType::create()
	*/
    @(link_name = "LLVMStructTypeInContext")
    StructTypeInContext :: proc(C: ContextRef, ElementTypes: ^TypeRef, ElementCount: u32, Packed: Bool) -> TypeRef ---

    /**
	* Create a new structure type in the global context.
	*
	* @see llvm::StructType::create()
	*/
    @(link_name = "LLVMStructType")
    StructType :: proc(ElementTypes: ^TypeRef, ElementCount: u32, Packed: Bool) -> TypeRef ---

    /**
	* Create an empty structure in a context having a specified name.
	*
	* @see llvm::StructType::create()
	*/
    @(link_name = "LLVMStructCreateNamed")
    StructCreateNamed :: proc(C: ContextRef, Name: cstring) -> TypeRef ---

    /**
	* Obtain the name of a structure.
	*
	* @see llvm::StructType::getName()
	*/
    @(link_name = "LLVMGetStructName")
    GetStructName :: proc(Ty: TypeRef) -> cstring ---

    /**
	* Set the contents of a structure type.
	*
	* @see llvm::StructType::setBody()
	*/
    @(link_name = "LLVMStructSetBody")
    StructSetBody :: proc(StructTy: TypeRef, ElementTypes: ^TypeRef, ElementCount: u32, Packed: Bool) ---

    /**
	* Get the number of elements defined inside the structure.
	*
	* @see llvm::StructType::getNumElements()
	*/
    @(link_name = "LLVMCountStructElementTypes")
    CountStructElementTypes :: proc(StructTy: TypeRef) -> u32 ---

    /**
	* Get the elements within a structure.
	*
	* The function is passed the address of a pre-allocated array of
	* TypeRef at least CountStructElementTypes() long. After
	* invocation, this array will be populated with the structure's
	* elements. The objects in the destination array will have a lifetime
	* of the structure type itself, which is the lifetime of the context it
	* is contained in.
	*/
    @(link_name = "LLVMGetStructElementTypes")
    GetStructElementTypes :: proc(StructTy: TypeRef, Dest: ^TypeRef) ---

    /**
	* Get the type of the element at a given index in the structure.
	*
	* @see llvm::StructType::getTypeAtIndex()
	*/
    @(link_name = "LLVMStructGetTypeAtIndex")
    StructGetTypeAtIndex :: proc(StructTy: TypeRef, i: u32) -> TypeRef ---

    /**
	* Determine whether a structure is packed.
	*
	* @see llvm::StructType::isPacked()
	*/
    @(link_name = "LLVMIsPackedStruct")
    IsPackedStruct :: proc(StructTy: TypeRef) -> Bool ---

    /**
	* Determine whether a structure is opaque.
	*
	* @see llvm::StructType::isOpaque()
	*/
    @(link_name = "LLVMIsOpaqueStruct")
    IsOpaqueStruct :: proc(StructTy: TypeRef) -> Bool ---

    /**
	* Determine whether a structure is literal.
	*
	* @see llvm::StructType::isLiteral()
	*/
    @(link_name = "LLVMIsLiteralStruct")
    IsLiteralStruct :: proc(StructTy: TypeRef) -> Bool ---

    /**
	* Obtain the element type of an array or vector type.
	*
	* @see llvm::SequentialType::getElementType()
	*/
    @(link_name = "LLVMGetElementType")
    GetElementType :: proc(Ty: TypeRef) -> TypeRef ---

    /**
	* Returns type's subtypes
	*
	* @see llvm::Type::subtypes()
	*/
    @(link_name = "LLVMGetSubtypes")
    GetSubtypes :: proc(Tp: TypeRef, Arr: ^TypeRef) ---

    /**
	*  Return the number of types in the derived type.
	*
	* @see llvm::Type::getNumContainedTypes()
	*/
    @(link_name = "LLVMGetNumContainedTypes")
    GetNumContainedTypes :: proc(Tp: TypeRef) -> u32 ---

    /**
	* Create a fixed size array type that refers to a specific type.
	*
	* The created type will exist in the context that its element type
	* exists in.
	*
	* @deprecated ArrayType is deprecated in favor of the API accurate
	* ArrayType2
	* @see llvm::ArrayType::get()
	*/
    @(link_name = "LLVMArrayType")
    ArrayType :: proc(ElementType: TypeRef, ElementCount: u32) -> TypeRef ---

    /**
	* Create a fixed size array type that refers to a specific type.
	*
	* The created type will exist in the context that its element type
	* exists in.
	*
	* @see llvm::ArrayType::get()
	*/
    @(link_name = "LLVMArrayType2")
    ArrayType2 :: proc(ElementType: TypeRef, ElementCount: u64) -> TypeRef ---

    /**
	* Obtain the length of an array type.
	*
	* This only works on types that represent arrays.
	*
	* @deprecated GetArrayLength is deprecated in favor of the API accurate
	* GetArrayLength2
	* @see llvm::ArrayType::getNumElements()
	*/
    @(link_name = "LLVMGetArrayLength")
    GetArrayLength :: proc(ArrayTy: TypeRef) -> u32 ---

    /**
	* Obtain the length of an array type.
	*
	* This only works on types that represent arrays.
	*
	* @see llvm::ArrayType::getNumElements()
	*/
    @(link_name = "LLVMGetArrayLength2")
    GetArrayLength2 :: proc(ArrayTy: TypeRef) -> u64 ---

    /**
	* Create a pointer type that points to a defined type.
	*
	* The created type will exist in the context that its pointee type
	* exists in.
	*
	* @see llvm::PointerType::get()
	*/
    @(link_name = "LLVMPointerType")
    PointerType :: proc(ElementType: TypeRef, AddressSpace: u32) -> TypeRef ---

    /**
	* Determine whether a pointer is opaque.
	*
	* True if this is an instance of an opaque PointerType.
	*
	* @see llvm::Type::isOpaquePointerTy()
	*/
    @(link_name = "LLVMPointerTypeIsOpaque")
    PointerTypeIsOpaque :: proc(Ty: TypeRef) -> Bool ---

    /**
	* Create an opaque pointer type in a context.
	*
	* @see llvm::PointerType::get()
	*/
    @(link_name = "LLVMPointerTypeInContext")
    PointerTypeInContext :: proc(C: ContextRef, AddressSpace: u32) -> TypeRef ---

    /**
	* Obtain the address space of a pointer type.
	*
	* This only works on types that represent pointers.
	*
	* @see llvm::PointerType::getAddressSpace()
	*/
    @(link_name = "LLVMGetPointerAddressSpace")
    GetPointerAddressSpace :: proc(PointerTy: TypeRef) -> u32 ---

    /**
	* Create a vector type that contains a defined type and has a specific
	* number of elements.
	*
	* The created type will exist in the context thats its element type
	* exists in.
	*
	* @see llvm::VectorType::get()
	*/
    @(link_name = "LLVMVectorType")
    VectorType :: proc(ElementType: TypeRef, ElementCount: u32) -> TypeRef ---

    /**
	* Create a vector type that contains a defined type and has a scalable
	* number of elements.
	*
	* The created type will exist in the context thats its element type
	* exists in.
	*
	* @see llvm::ScalableVectorType::get()
	*/
    @(link_name = "LLVMScalableVectorType")
    ScalableVectorType :: proc(ElementType: TypeRef, ElementCount: u32) -> TypeRef ---

    /**
	* Obtain the (possibly scalable) number of elements in a vector type.
	*
	* This only works on types that represent vectors (fixed or scalable).
	*
	* @see llvm::VectorType::getNumElements()
	*/
    @(link_name = "LLVMGetVectorSize")
    GetVectorSize :: proc(VectorTy: TypeRef) -> u32 ---

    /**
	* Get the pointer value for the associated ConstantPtrAuth constant.
	*
	* @see llvm::ConstantPtrAuth::getPointer
	*/
    @(link_name = "LLVMGetConstantPtrAuthPointer")
    GetConstantPtrAuthPointer :: proc(PtrAuth: ValueRef) -> ValueRef ---

    /**
	* Get the key value for the associated ConstantPtrAuth constant.
	*
	* @see llvm::ConstantPtrAuth::getKey
	*/
    @(link_name = "LLVMGetConstantPtrAuthKey")
    GetConstantPtrAuthKey :: proc(PtrAuth: ValueRef) -> ValueRef ---

    /**
	* Get the discriminator value for the associated ConstantPtrAuth constant.
	*
	* @see llvm::ConstantPtrAuth::getDiscriminator
	*/
    @(link_name = "LLVMGetConstantPtrAuthDiscriminator")
    GetConstantPtrAuthDiscriminator :: proc(PtrAuth: ValueRef) -> ValueRef ---

    /**
	* Get the address discriminator value for the associated ConstantPtrAuth
	* constant.
	*
	* @see llvm::ConstantPtrAuth::getAddrDiscriminator
	*/
    @(link_name = "LLVMGetConstantPtrAuthAddrDiscriminator")
    GetConstantPtrAuthAddrDiscriminator :: proc(PtrAuth: ValueRef) -> ValueRef ---

    /**
	* Create a void type in a context.
	*/
    @(link_name = "LLVMVoidTypeInContext")
    VoidTypeInContext :: proc(C: ContextRef) -> TypeRef ---

    /**
	* Create a label type in a context.
	*/
    @(link_name = "LLVMLabelTypeInContext")
    LabelTypeInContext :: proc(C: ContextRef) -> TypeRef ---

    /**
	* Create a X86 AMX type in a context.
	*/
    @(link_name = "LLVMX86AMXTypeInContext")
    X86AMXTypeInContext :: proc(C: ContextRef) -> TypeRef ---

    /**
	* Create a token type in a context.
	*/
    @(link_name = "LLVMTokenTypeInContext")
    TokenTypeInContext :: proc(C: ContextRef) -> TypeRef ---

    /**
	* Create a metadata type in a context.
	*/
    @(link_name = "LLVMMetadataTypeInContext")
    MetadataTypeInContext :: proc(C: ContextRef) -> TypeRef ---

    /**
	* These are similar to the above functions except they operate on the
	* global context.
	*/
    @(link_name = "LLVMVoidType")
    VoidType :: proc() -> TypeRef ---
    @(link_name = "LLVMLabelType")
    LabelType :: proc() -> TypeRef ---
    @(link_name = "LLVMX86AMXType")
    X86AMXType :: proc() -> TypeRef ---

    /**
	* Create a target extension type in LLVM context.
	*/
    @(link_name = "LLVMTargetExtTypeInContext")
    TargetExtTypeInContext :: proc(C: ContextRef, Name: cstring, TypeParams: ^TypeRef, TypeParamCount: u32, IntParams: ^u32, IntParamCount: u32) -> TypeRef ---

    /**
	* Obtain the name for this target extension type.
	*
	* @see llvm::TargetExtType::getName()
	*/
    @(link_name = "LLVMGetTargetExtTypeName")
    GetTargetExtTypeName :: proc(TargetExtTy: TypeRef) -> cstring ---

    /**
	* Obtain the number of type parameters for this target extension type.
	*
	* @see llvm::TargetExtType::getNumTypeParameters()
	*/
    @(link_name = "LLVMGetTargetExtTypeNumTypeParams")
    GetTargetExtTypeNumTypeParams :: proc(TargetExtTy: TypeRef) -> u32 ---

    /**
	* Get the type parameter at the given index for the target extension type.
	*
	* @see llvm::TargetExtType::getTypeParameter()
	*/
    @(link_name = "LLVMGetTargetExtTypeTypeParam")
    GetTargetExtTypeTypeParam :: proc(TargetExtTy: TypeRef, Idx: u32) -> TypeRef ---

    /**
	* Obtain the number of int parameters for this target extension type.
	*
	* @see llvm::TargetExtType::getNumIntParameters()
	*/
    @(link_name = "LLVMGetTargetExtTypeNumIntParams")
    GetTargetExtTypeNumIntParams :: proc(TargetExtTy: TypeRef) -> u32 ---

    /**
	* Get the int parameter at the given index for the target extension type.
	*
	* @see llvm::TargetExtType::getIntParameter()
	*/
    @(link_name = "LLVMGetTargetExtTypeIntParam")
    GetTargetExtTypeIntParam :: proc(TargetExtTy: TypeRef, Idx: u32) -> u32 ---

    /**
	* Obtain the type of a value.
	*
	* @see llvm::Value::getType()
	*/
    @(link_name = "LLVMTypeOf")
    TypeOf :: proc(Val: ValueRef) -> TypeRef ---

    /**
	* Obtain the enumerated type of a Value instance.
	*
	* @see llvm::Value::getValueID()
	*/
    @(link_name = "LLVMGetValueKind")
    GetValueKind :: proc(Val: ValueRef) -> ValueKind ---

    /**
	* Obtain the string name of a value.
	*
	* @see llvm::Value::getName()
	*/
    @(link_name = "LLVMGetValueName2")
    GetValueName2 :: proc(Val: ValueRef, Length: ^i32) -> cstring ---

    /**
	* Set the string name of a value.
	*
	* @see llvm::Value::setName()
	*/
    @(link_name = "LLVMSetValueName2")
    SetValueName2 :: proc(Val: ValueRef, Name: cstring, NameLen: i32) ---

    /**
	* Dump a representation of a value to stderr.
	*
	* @see llvm::Value::dump()
	*/
    @(link_name = "LLVMDumpValue")
    DumpValue :: proc(Val: ValueRef) ---

    /**
	* Return a string representation of the value. Use
	* DisposeMessage to free the string.
	*
	* @see llvm::Value::print()
	*/
    @(link_name = "LLVMPrintValueToString")
    PrintValueToString :: proc(Val: ValueRef) -> cstring ---

    /**
	* Obtain the context to which this value is associated.
	*
	* @see llvm::Value::getContext()
	*/
    @(link_name = "LLVMGetValueContext")
    GetValueContext :: proc(Val: ValueRef) -> ContextRef ---

    /**
	* Return a string representation of the DbgRecord. Use
	* DisposeMessage to free the string.
	*
	* @see llvm::DbgRecord::print()
	*/
    @(link_name = "LLVMPrintDbgRecordToString")
    PrintDbgRecordToString :: proc(Record: DbgRecordRef) -> cstring ---

    /**
	* Replace all uses of a value with another one.
	*
	* @see llvm::Value::replaceAllUsesWith()
	*/
    @(link_name = "LLVMReplaceAllUsesWith")
    ReplaceAllUsesWith :: proc(OldVal: ValueRef, NewVal: ValueRef) ---

    /**
	* Determine whether the specified value instance is constant.
	*/
    @(link_name = "LLVMIsConstant")
    IsConstant :: proc(Val: ValueRef) -> Bool ---

    /**
	* Determine whether a value instance is undefined.
	*/
    @(link_name = "LLVMIsUndef")
    IsUndef :: proc(Val: ValueRef) -> Bool ---

    /**
	* Determine whether a value instance is poisonous.
	*/
    @(link_name = "LLVMIsPoison")
    IsPoison :: proc(Val: ValueRef) -> Bool ---
    @(link_name = "LLVMIsAArgument")
    IsAArgument :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsABasicBlock")
    IsABasicBlock :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAInlineAsm")
    IsAInlineAsm :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAUser")
    IsAUser :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAConstant")
    IsAConstant :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsABlockAddress")
    IsABlockAddress :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAConstantAggregateZero")
    IsAConstantAggregateZero :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAConstantArray")
    IsAConstantArray :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAConstantDataSequential")
    IsAConstantDataSequential :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAConstantDataArray")
    IsAConstantDataArray :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAConstantDataVector")
    IsAConstantDataVector :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAConstantExpr")
    IsAConstantExpr :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAConstantFP")
    IsAConstantFP :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAConstantInt")
    IsAConstantInt :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAConstantPointerNull")
    IsAConstantPointerNull :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAConstantStruct")
    IsAConstantStruct :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAConstantTokenNone")
    IsAConstantTokenNone :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAConstantVector")
    IsAConstantVector :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAConstantPtrAuth")
    IsAConstantPtrAuth :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAGlobalValue")
    IsAGlobalValue :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAGlobalAlias")
    IsAGlobalAlias :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAGlobalObject")
    IsAGlobalObject :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAFunction")
    IsAFunction :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAGlobalVariable")
    IsAGlobalVariable :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAGlobalIFunc")
    IsAGlobalIFunc :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAUndefValue")
    IsAUndefValue :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAPoisonValue")
    IsAPoisonValue :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAInstruction")
    IsAInstruction :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAUnaryOperator")
    IsAUnaryOperator :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsABinaryOperator")
    IsABinaryOperator :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsACallInst")
    IsACallInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAIntrinsicInst")
    IsAIntrinsicInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsADbgInfoIntrinsic")
    IsADbgInfoIntrinsic :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsADbgVariableIntrinsic")
    IsADbgVariableIntrinsic :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsADbgDeclareInst")
    IsADbgDeclareInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsADbgLabelInst")
    IsADbgLabelInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAMemIntrinsic")
    IsAMemIntrinsic :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAMemCpyInst")
    IsAMemCpyInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAMemMoveInst")
    IsAMemMoveInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAMemSetInst")
    IsAMemSetInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsACmpInst")
    IsACmpInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAFCmpInst")
    IsAFCmpInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAICmpInst")
    IsAICmpInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAExtractElementInst")
    IsAExtractElementInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAGetElementPtrInst")
    IsAGetElementPtrInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAInsertElementInst")
    IsAInsertElementInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAInsertValueInst")
    IsAInsertValueInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsALandingPadInst")
    IsALandingPadInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAPHINode")
    IsAPHINode :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsASelectInst")
    IsASelectInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAShuffleVectorInst")
    IsAShuffleVectorInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAStoreInst")
    IsAStoreInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsABranchInst")
    IsABranchInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAIndirectBrInst")
    IsAIndirectBrInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAInvokeInst")
    IsAInvokeInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAReturnInst")
    IsAReturnInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsASwitchInst")
    IsASwitchInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAUnreachableInst")
    IsAUnreachableInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAResumeInst")
    IsAResumeInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsACleanupReturnInst")
    IsACleanupReturnInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsACatchReturnInst")
    IsACatchReturnInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsACatchSwitchInst")
    IsACatchSwitchInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsACallBrInst")
    IsACallBrInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAFuncletPadInst")
    IsAFuncletPadInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsACatchPadInst")
    IsACatchPadInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsACleanupPadInst")
    IsACleanupPadInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAUnaryInstruction")
    IsAUnaryInstruction :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAAllocaInst")
    IsAAllocaInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsACastInst")
    IsACastInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAAddrSpaceCastInst")
    IsAAddrSpaceCastInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsABitCastInst")
    IsABitCastInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAFPExtInst")
    IsAFPExtInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAFPToSIInst")
    IsAFPToSIInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAFPToUIInst")
    IsAFPToUIInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAFPTruncInst")
    IsAFPTruncInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAIntToPtrInst")
    IsAIntToPtrInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAPtrToIntInst")
    IsAPtrToIntInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsASExtInst")
    IsASExtInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsASIToFPInst")
    IsASIToFPInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsATruncInst")
    IsATruncInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAUIToFPInst")
    IsAUIToFPInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAZExtInst")
    IsAZExtInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAExtractValueInst")
    IsAExtractValueInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsALoadInst")
    IsALoadInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAVAArgInst")
    IsAVAArgInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAFreezeInst")
    IsAFreezeInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAAtomicCmpXchgInst")
    IsAAtomicCmpXchgInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAAtomicRMWInst")
    IsAAtomicRMWInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAFenceInst")
    IsAFenceInst :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAMDNode")
    IsAMDNode :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAValueAsMetadata")
    IsAValueAsMetadata :: proc(Val: ValueRef) -> ValueRef ---
    @(link_name = "LLVMIsAMDString")
    IsAMDString :: proc(Val: ValueRef) -> ValueRef ---

    /** Deprecated: Use GetValueName2 instead. */
    @(link_name = "LLVMGetValueName")
    GetValueName :: proc(Val: ValueRef) -> cstring ---

    /** Deprecated: Use SetValueName2 instead. */
    @(link_name = "LLVMSetValueName")
    SetValueName :: proc(Val: ValueRef, Name: cstring) ---

    /**
	* Obtain the first use of a value.
	*
	* Uses are obtained in an iterator fashion. First, call this function
	* to obtain a reference to the first use. Then, call GetNextUse()
	* on that instance and all subsequently obtained instances until
	* GetNextUse() returns NULL.
	*
	* @see llvm::Value::use_begin()
	*/
    @(link_name = "LLVMGetFirstUse")
    GetFirstUse :: proc(Val: ValueRef) -> UseRef ---

    /**
	* Obtain the next use of a value.
	*
	* This effectively advances the iterator. It returns NULL if you are on
	* the final use and no more are available.
	*/
    @(link_name = "LLVMGetNextUse")
    GetNextUse :: proc(U: UseRef) -> UseRef ---

    /**
	* Obtain the user value for a user.
	*
	* The returned value corresponds to a llvm::User type.
	*
	* @see llvm::Use::getUser()
	*/
    @(link_name = "LLVMGetUser")
    GetUser :: proc(U: UseRef) -> ValueRef ---

    /**
	* Obtain the value this use corresponds to.
	*
	* @see llvm::Use::get().
	*/
    @(link_name = "LLVMGetUsedValue")
    GetUsedValue :: proc(U: UseRef) -> ValueRef ---

    /**
	* Obtain an operand at a specific index in a llvm::User value.
	*
	* @see llvm::User::getOperand()
	*/
    @(link_name = "LLVMGetOperand")
    GetOperand :: proc(Val: ValueRef, Index: u32) -> ValueRef ---

    /**
	* Obtain the use of an operand at a specific index in a llvm::User value.
	*
	* @see llvm::User::getOperandUse()
	*/
    @(link_name = "LLVMGetOperandUse")
    GetOperandUse :: proc(Val: ValueRef, Index: u32) -> UseRef ---

    /**
	* Set an operand at a specific index in a llvm::User value.
	*
	* @see llvm::User::setOperand()
	*/
    @(link_name = "LLVMSetOperand")
    SetOperand :: proc(User: ValueRef, Index: u32, Val: ValueRef) ---

    /**
	* Obtain the number of operands in a llvm::User value.
	*
	* @see llvm::User::getNumOperands()
	*/
    @(link_name = "LLVMGetNumOperands")
    GetNumOperands :: proc(Val: ValueRef) -> i32 ---

    /**
	* Obtain a constant value referring to the null instance of a type.
	*
	* @see llvm::Constant::getNullValue()
	*/
    @(link_name = "LLVMConstNull")
    ConstNull :: proc(Ty: TypeRef, /* all zeroes */) -> ValueRef --- /* all zeroes */

    /**
	* Obtain a constant value referring to the instance of a type
	* consisting of all ones.
	*
	* This is only valid for integer types.
	*
	* @see llvm::Constant::getAllOnesValue()
	*/
    @(link_name = "LLVMConstAllOnes")
    ConstAllOnes :: proc(Ty: TypeRef) -> ValueRef ---

    /**
	* Obtain a constant value referring to an undefined value of a type.
	*
	* @see llvm::UndefValue::get()
	*/
    @(link_name = "LLVMGetUndef")
    GetUndef :: proc(Ty: TypeRef) -> ValueRef ---

    /**
	* Obtain a constant value referring to a poison value of a type.
	*
	* @see llvm::PoisonValue::get()
	*/
    @(link_name = "LLVMGetPoison")
    GetPoison :: proc(Ty: TypeRef) -> ValueRef ---

    /**
	* Determine whether a value instance is null.
	*
	* @see llvm::Constant::isNullValue()
	*/
    @(link_name = "LLVMIsNull")
    IsNull :: proc(Val: ValueRef) -> Bool ---

    /**
	* Obtain a constant that is a constant pointer pointing to NULL for a
	* specified type.
	*/
    @(link_name = "LLVMConstPointerNull")
    ConstPointerNull :: proc(Ty: TypeRef) -> ValueRef ---

    /**
	* Obtain a constant value for an integer type.
	*
	* The returned value corresponds to a llvm::ConstantInt.
	*
	* @see llvm::ConstantInt::get()
	*
	* @param IntTy Integer type to obtain value of.
	* @param N The value the returned instance should refer to.
	* @param SignExtend Whether to sign extend the produced value.
	*/
    @(link_name = "LLVMConstInt")
    ConstInt :: proc(IntTy: TypeRef, N: u64, SignExtend: Bool) -> ValueRef ---

    /**
	* Obtain a constant value for an integer of arbitrary precision.
	*
	* @see llvm::ConstantInt::get()
	*/
    @(link_name = "LLVMConstIntOfArbitraryPrecision")
    ConstIntOfArbitraryPrecision :: proc(IntTy: TypeRef, NumWords: u32, Words: [^]u64) -> ValueRef ---

    /**
	* Obtain a constant value for an integer parsed from a string.
	*
	* A similar API, ConstIntOfStringAndSize is also available. If the
	* string's length is available, it is preferred to call that function
	* instead.
	*
	* @see llvm::ConstantInt::get()
	*/
    @(link_name = "LLVMConstIntOfString")
    ConstIntOfString :: proc(IntTy: TypeRef, Text: cstring, Radix: u8) -> ValueRef ---

    /**
	* Obtain a constant value for an integer parsed from a string with
	* specified length.
	*
	* @see llvm::ConstantInt::get()
	*/
    @(link_name = "LLVMConstIntOfStringAndSize")
    ConstIntOfStringAndSize :: proc(IntTy: TypeRef, Text: cstring, SLen: u32, Radix: u8) -> ValueRef ---

    /**
	* Obtain a constant value referring to a double floating point value.
	*/
    @(link_name = "LLVMConstReal")
    ConstReal :: proc(RealTy: TypeRef, N: f64) -> ValueRef ---

    /**
	* Obtain a constant for a floating point value parsed from a string.
	*
	* A similar API, ConstRealOfStringAndSize is also available. It
	* should be used if the input string's length is known.
	*/
    @(link_name = "LLVMConstRealOfString")
    ConstRealOfString :: proc(RealTy: TypeRef, Text: cstring) -> ValueRef ---

    /**
	* Obtain a constant for a floating point value parsed from a string.
	*/
    @(link_name = "LLVMConstRealOfStringAndSize")
    ConstRealOfStringAndSize :: proc(RealTy: TypeRef, Text: cstring, SLen: u32) -> ValueRef ---

    /**
	* Obtain a constant for a floating point value from array of 64 bit values.
	* The length of the array N must be ceildiv(bits, 64), where bits is the
	* scalar size in bits of the floating-point type.
	*/
    @(link_name = "LLVMConstFPFromBits")
    ConstFPFromBits :: proc(Ty: TypeRef, N: [^]u64) -> ValueRef ---

    /**
	* Obtain the zero extended value for an integer constant value.
	*
	* @see llvm::ConstantInt::getZExtValue()
	*/
    @(link_name = "LLVMConstIntGetZExtValue")
    ConstIntGetZExtValue :: proc(ConstantVal: ValueRef) -> u64 ---

    /**
	* Obtain the sign extended value for an integer constant value.
	*
	* @see llvm::ConstantInt::getSExtValue()
	*/
    @(link_name = "LLVMConstIntGetSExtValue")
    ConstIntGetSExtValue :: proc(ConstantVal: ValueRef) -> i64 ---

    /**
	* Obtain the double value for an floating point constant value.
	* losesInfo indicates if some precision was lost in the conversion.
	*
	* @see llvm::ConstantFP::getDoubleValue
	*/
    @(link_name = "LLVMConstRealGetDouble")
    ConstRealGetDouble :: proc(ConstantVal: ValueRef, losesInfo: ^Bool) -> f64 ---

    /**
	* Create a ConstantDataSequential and initialize it with a string.
	*
	* @deprecated ConstStringInContext is deprecated in favor of the API
	* accurate ConstStringInContext2
	* @see llvm::ConstantDataArray::getString()
	*/
    @(link_name = "LLVMConstStringInContext")
    ConstStringInContext :: proc(C: ContextRef, Str: cstring, Length: u32, DontNullTerminate: Bool) -> ValueRef ---

    /**
	* Create a ConstantDataSequential and initialize it with a string.
	*
	* @see llvm::ConstantDataArray::getString()
	*/
    @(link_name = "LLVMConstStringInContext2")
    ConstStringInContext2 :: proc(C: ContextRef, Str: cstring, Length: i32, DontNullTerminate: Bool) -> ValueRef ---

    /**
	* Create a ConstantDataSequential with string content in the global context.
	*
	* This is the same as ConstStringInContext except it operates on the
	* global context.
	*
	* @see ConstStringInContext()
	* @see llvm::ConstantDataArray::getString()
	*/
    @(link_name = "LLVMConstString")
    ConstString :: proc(Str: cstring, Length: u32, DontNullTerminate: Bool) -> ValueRef ---

    /**
	* Returns true if the specified constant is an array of i8.
	*
	* @see ConstantDataSequential::getAsString()
	*/
    @(link_name = "LLVMIsConstantString")
    IsConstantString :: proc(_c: ValueRef) -> Bool ---

    /**
	* Get the given constant data sequential as a string.
	*
	* @see ConstantDataSequential::getAsString()
	*/
    @(link_name = "LLVMGetAsString")
    GetAsString :: proc(_c: ValueRef, Length: ^i32) -> cstring ---

    /**
	* Get the raw, underlying bytes of the given constant data sequential.
	*
	* This is the same as GetAsString except it works for all constant data
	* sequentials, not just i8 arrays.
	*
	* @see ConstantDataSequential::getRawDataValues()
	*/
    @(link_name = "LLVMGetRawDataValues")
    GetRawDataValues :: proc(_c: ValueRef, SizeInBytes: ^i32) -> cstring ---

    /**
	* Create an anonymous ConstantStruct with the specified values.
	*
	* @see llvm::ConstantStruct::getAnon()
	*/
    @(link_name = "LLVMConstStructInContext")
    ConstStructInContext :: proc(C: ContextRef, ConstantVals: ^ValueRef, Count: u32, Packed: Bool) -> ValueRef ---

    /**
	* Create a ConstantStruct in the global Context.
	*
	* This is the same as ConstStructInContext except it operates on the
	* global Context.
	*
	* @see ConstStructInContext()
	*/
    @(link_name = "LLVMConstStruct")
    ConstStruct :: proc(ConstantVals: ^ValueRef, Count: u32, Packed: Bool) -> ValueRef ---

    /**
	* Create a ConstantArray from values.
	*
	* @deprecated ConstArray is deprecated in favor of the API accurate
	* ConstArray2
	* @see llvm::ConstantArray::get()
	*/
    @(link_name = "LLVMConstArray")
    ConstArray :: proc(ElementTy: TypeRef, ConstantVals: ^ValueRef, Length: u32) -> ValueRef ---

    /**
	* Create a ConstantArray from values.
	*
	* @see llvm::ConstantArray::get()
	*/
    @(link_name = "LLVMConstArray2")
    ConstArray2 :: proc(ElementTy: TypeRef, ConstantVals: ^ValueRef, Length: u64) -> ValueRef ---

    /**
	* Create a ConstantDataArray from raw values.
	*
	* ElementTy must be one of i8, i16, i32, i64, half, bfloat, float, or double.
	* Data points to a contiguous buffer of raw values in the host endianness. The
	* element count is inferred from the element type and the data size in bytes.
	*
	* @see llvm::ConstantDataArray::getRaw()
	*/
    @(link_name = "LLVMConstDataArray")
    ConstDataArray :: proc(ElementTy: TypeRef, Data: cstring, SizeInBytes: i32) -> ValueRef ---

    /**
	* Create a non-anonymous ConstantStruct from values.
	*
	* @see llvm::ConstantStruct::get()
	*/
    @(link_name = "LLVMConstNamedStruct")
    ConstNamedStruct :: proc(StructTy: TypeRef, ConstantVals: ^ValueRef, Count: u32) -> ValueRef ---

    /**
	* Get element of a constant aggregate (struct, array or vector) at the
	* specified index. Returns null if the index is out of range, or it's not
	* possible to determine the element (e.g., because the constant is a
	* constant expression.)
	*
	* @see llvm::Constant::getAggregateElement()
	*/
    @(link_name = "LLVMGetAggregateElement")
    GetAggregateElement :: proc(C: ValueRef, Idx: u32) -> ValueRef ---

    /**
	* Get an element at specified index as a constant.
	*
	* @see ConstantDataSequential::getElementAsConstant()
	*/
    @(link_name = "LLVMGetElementAsConstant")
    GetElementAsConstant :: proc(C: ValueRef, idx: u32) -> ValueRef ---

    /**
	* Create a ConstantVector from values.
	*
	* @see llvm::ConstantVector::get()
	*/
    @(link_name = "LLVMConstVector")
    ConstVector :: proc(ScalarConstantVals: ^ValueRef, Size: u32) -> ValueRef ---

    /**
	* Create a ConstantPtrAuth constant with the given values.
	*
	* @see llvm::ConstantPtrAuth::get()
	*/
    @(link_name = "LLVMConstantPtrAuth")
    ConstantPtrAuth :: proc(Ptr: ValueRef, Key: ValueRef, Disc: ValueRef, AddrDisc: ValueRef) -> ValueRef ---

    /**
	* @defgroup LLVMCCoreValueConstantExpressions Constant Expressions
	*
	* Functions in this group correspond to APIs on llvm::ConstantExpr.
	*
	* @see llvm::ConstantExpr.
	*
	* @{
	*/
    @(link_name = "LLVMGetConstOpcode")
    GetConstOpcode :: proc(ConstantVal: ValueRef) -> Opcode ---
    @(link_name = "LLVMAlignOf")
    AlignOf :: proc(Ty: TypeRef) -> ValueRef ---
    @(link_name = "LLVMSizeOf")
    SizeOf :: proc(Ty: TypeRef) -> ValueRef ---
    @(link_name = "LLVMConstNeg")
    ConstNeg :: proc(ConstantVal: ValueRef) -> ValueRef ---
    @(link_name = "LLVMConstNSWNeg")
    ConstNSWNeg :: proc(ConstantVal: ValueRef) -> ValueRef ---
    @(link_name = "LLVMConstNUWNeg")
    ConstNUWNeg :: proc(ConstantVal: ValueRef) -> ValueRef ---
    @(link_name = "LLVMConstNot")
    ConstNot :: proc(ConstantVal: ValueRef) -> ValueRef ---
    @(link_name = "LLVMConstAdd")
    ConstAdd :: proc(LHSConstant: ValueRef, RHSConstant: ValueRef) -> ValueRef ---
    @(link_name = "LLVMConstNSWAdd")
    ConstNSWAdd :: proc(LHSConstant: ValueRef, RHSConstant: ValueRef) -> ValueRef ---
    @(link_name = "LLVMConstNUWAdd")
    ConstNUWAdd :: proc(LHSConstant: ValueRef, RHSConstant: ValueRef) -> ValueRef ---
    @(link_name = "LLVMConstSub")
    ConstSub :: proc(LHSConstant: ValueRef, RHSConstant: ValueRef) -> ValueRef ---
    @(link_name = "LLVMConstNSWSub")
    ConstNSWSub :: proc(LHSConstant: ValueRef, RHSConstant: ValueRef) -> ValueRef ---
    @(link_name = "LLVMConstNUWSub")
    ConstNUWSub :: proc(LHSConstant: ValueRef, RHSConstant: ValueRef) -> ValueRef ---
    @(link_name = "LLVMConstXor")
    ConstXor :: proc(LHSConstant: ValueRef, RHSConstant: ValueRef) -> ValueRef ---
    @(link_name = "LLVMConstGEP2")
    ConstGEP2 :: proc(Ty: TypeRef, ConstantVal: ValueRef, ConstantIndices: ^ValueRef, NumIndices: u32) -> ValueRef ---
    @(link_name = "LLVMConstInBoundsGEP2")
    ConstInBoundsGEP2 :: proc(Ty: TypeRef, ConstantVal: ValueRef, ConstantIndices: ^ValueRef, NumIndices: u32) -> ValueRef ---

    /**
	* Creates a constant GetElementPtr expression. Similar to ConstGEP2, but
	* allows specifying the no-wrap flags.
	*
	* @see llvm::ConstantExpr::getGetElementPtr()
	*/
    @(link_name = "LLVMConstGEPWithNoWrapFlags")
    ConstGEPWithNoWrapFlags :: proc(Ty: TypeRef, ConstantVal: ValueRef, ConstantIndices: ^ValueRef, NumIndices: u32, NoWrapFlags: GEPNoWrapFlags) -> ValueRef ---
    @(link_name = "LLVMConstTrunc")
    ConstTrunc :: proc(ConstantVal: ValueRef, ToType: TypeRef) -> ValueRef ---
    @(link_name = "LLVMConstPtrToInt")
    ConstPtrToInt :: proc(ConstantVal: ValueRef, ToType: TypeRef) -> ValueRef ---
    @(link_name = "LLVMConstIntToPtr")
    ConstIntToPtr :: proc(ConstantVal: ValueRef, ToType: TypeRef) -> ValueRef ---
    @(link_name = "LLVMConstBitCast")
    ConstBitCast :: proc(ConstantVal: ValueRef, ToType: TypeRef) -> ValueRef ---
    @(link_name = "LLVMConstAddrSpaceCast")
    ConstAddrSpaceCast :: proc(ConstantVal: ValueRef, ToType: TypeRef) -> ValueRef ---
    @(link_name = "LLVMConstTruncOrBitCast")
    ConstTruncOrBitCast :: proc(ConstantVal: ValueRef, ToType: TypeRef) -> ValueRef ---
    @(link_name = "LLVMConstPointerCast")
    ConstPointerCast :: proc(ConstantVal: ValueRef, ToType: TypeRef) -> ValueRef ---
    @(link_name = "LLVMConstExtractElement")
    ConstExtractElement :: proc(VectorConstant: ValueRef, IndexConstant: ValueRef) -> ValueRef ---
    @(link_name = "LLVMConstInsertElement")
    ConstInsertElement :: proc(VectorConstant: ValueRef, ElementValueConstant: ValueRef, IndexConstant: ValueRef) -> ValueRef ---
    @(link_name = "LLVMConstShuffleVector")
    ConstShuffleVector :: proc(VectorAConstant: ValueRef, VectorBConstant: ValueRef, MaskConstant: ValueRef) -> ValueRef ---
    @(link_name = "LLVMBlockAddress")
    BlockAddress :: proc(F: ValueRef, BB: BasicBlockRef) -> ValueRef ---

    /**
	* Gets the function associated with a given BlockAddress constant value.
	*/
    @(link_name = "LLVMGetBlockAddressFunction")
    GetBlockAddressFunction :: proc(BlockAddr: ValueRef) -> ValueRef ---

    /**
	* Gets the basic block associated with a given BlockAddress constant value.
	*/
    @(link_name = "LLVMGetBlockAddressBasicBlock")
    GetBlockAddressBasicBlock :: proc(BlockAddr: ValueRef) -> BasicBlockRef ---

    /** Deprecated: Use GetInlineAsm instead. */
    @(link_name = "LLVMConstInlineAsm")
    ConstInlineAsm :: proc(Ty: TypeRef, AsmString: cstring, Constraints: cstring, HasSideEffects: Bool, IsAlignStack: Bool) -> ValueRef ---

    /**
	* @defgroup LLVMCCoreValueConstantGlobals Global Values
	*
	* This group contains functions that operate on global values. Functions in
	* this group relate to functions in the llvm::GlobalValue class tree.
	*
	* @see llvm::GlobalValue
	*
	* @{
	*/
    @(link_name = "LLVMGetGlobalParent")
    GetGlobalParent :: proc(Global: ValueRef) -> ModuleRef ---
    @(link_name = "LLVMIsDeclaration")
    IsDeclaration :: proc(Global: ValueRef) -> Bool ---
    @(link_name = "LLVMGetLinkage")
    GetLinkage :: proc(Global: ValueRef) -> Linkage ---
    @(link_name = "LLVMSetLinkage")
    SetLinkage :: proc(Global: ValueRef, Linkage: Linkage) ---
    @(link_name = "LLVMGetSection")
    GetSection :: proc(Global: ValueRef) -> cstring ---
    @(link_name = "LLVMSetSection")
    SetSection :: proc(Global: ValueRef, Section: cstring) ---
    @(link_name = "LLVMGetVisibility")
    GetVisibility :: proc(Global: ValueRef) -> Visibility ---
    @(link_name = "LLVMSetVisibility")
    SetVisibility :: proc(Global: ValueRef, Viz: Visibility) ---
    @(link_name = "LLVMGetDLLStorageClass")
    GetDLLStorageClass :: proc(Global: ValueRef) -> DLLStorageClass ---
    @(link_name = "LLVMSetDLLStorageClass")
    SetDLLStorageClass :: proc(Global: ValueRef, Class: DLLStorageClass) ---
    @(link_name = "LLVMGetUnnamedAddress")
    GetUnnamedAddress :: proc(Global: ValueRef) -> UnnamedAddr ---
    @(link_name = "LLVMSetUnnamedAddress")
    SetUnnamedAddress :: proc(Global: ValueRef, UnnamedAddr: UnnamedAddr) ---

    /**
	* Returns the "value type" of a global value.  This differs from the formal
	* type of a global value which is always a pointer type.
	*
	* @see llvm::GlobalValue::getValueType()
	* @see llvm::Function::getFunctionType()
	*/
    @(link_name = "LLVMGlobalGetValueType")
    GlobalGetValueType :: proc(Global: ValueRef) -> TypeRef ---

    /** Deprecated: Use GetUnnamedAddress instead. */
    @(link_name = "LLVMHasUnnamedAddr")
    HasUnnamedAddr :: proc(Global: ValueRef) -> Bool ---

    /** Deprecated: Use SetUnnamedAddress instead. */
    @(link_name = "LLVMSetUnnamedAddr")
    SetUnnamedAddr :: proc(Global: ValueRef, HasUnnamedAddr: Bool) ---

    /**
	* Obtain the preferred alignment of the value.
	* @see llvm::AllocaInst::getAlignment()
	* @see llvm::LoadInst::getAlignment()
	* @see llvm::StoreInst::getAlignment()
	* @see llvm::AtomicRMWInst::setAlignment()
	* @see llvm::AtomicCmpXchgInst::setAlignment()
	* @see llvm::GlobalValue::getAlignment()
	*/
    @(link_name = "LLVMGetAlignment")
    GetAlignment :: proc(V: ValueRef) -> u32 ---

    /**
	* Set the preferred alignment of the value.
	* @see llvm::AllocaInst::setAlignment()
	* @see llvm::LoadInst::setAlignment()
	* @see llvm::StoreInst::setAlignment()
	* @see llvm::AtomicRMWInst::setAlignment()
	* @see llvm::AtomicCmpXchgInst::setAlignment()
	* @see llvm::GlobalValue::setAlignment()
	*/
    @(link_name = "LLVMSetAlignment")
    SetAlignment :: proc(V: ValueRef, Bytes: u32) ---

    /**
	* Sets a metadata attachment, erasing the existing metadata attachment if
	* it already exists for the given kind.
	*
	* @see llvm::GlobalObject::setMetadata()
	*/
    @(link_name = "LLVMGlobalSetMetadata")
    GlobalSetMetadata :: proc(Global: ValueRef, Kind: u32, MD: MetadataRef) ---

    /**
	* Adds a metadata attachment.
	*
	* @see llvm::GlobalObject::addMetadata()
	*/
    @(link_name = "LLVMGlobalAddMetadata")
    GlobalAddMetadata :: proc(Global: ValueRef, Kind: u32, MD: MetadataRef) ---

    /**
	* Erases a metadata attachment of the given kind if it exists.
	*
	* @see llvm::GlobalObject::eraseMetadata()
	*/
    @(link_name = "LLVMGlobalEraseMetadata")
    GlobalEraseMetadata :: proc(Global: ValueRef, Kind: u32) ---

    /**
	* Removes all metadata attachments from this value.
	*
	* @see llvm::GlobalObject::clearMetadata()
	*/
    @(link_name = "LLVMGlobalClearMetadata")
    GlobalClearMetadata :: proc(Global: ValueRef) ---

    /**
	* Add debuginfo metadata to this global.
	*
	* @see llvm::GlobalVariable::addDebugInfo()
	*/
    @(link_name = "LLVMGlobalAddDebugInfo")
    GlobalAddDebugInfo :: proc(Global: ValueRef, GVE: MetadataRef) ---

    /**
	* Retrieves an array of metadata entries representing the metadata attached to
	* this value. The caller is responsible for freeing this array by calling
	* \c DisposeValueMetadataEntries.
	*
	* @see llvm::GlobalObject::getAllMetadata()
	*/
    @(link_name = "LLVMGlobalCopyAllMetadata")
    GlobalCopyAllMetadata :: proc(Value: ValueRef, NumEntries: ^i32) -> ^ValueMetadataEntry ---

    /**
	* Destroys value metadata entries.
	*/
    @(link_name = "LLVMDisposeValueMetadataEntries")
    DisposeValueMetadataEntries :: proc(Entries: ^ValueMetadataEntry) ---

    /**
	* Returns the kind of a value metadata entry at a specific index.
	*/
    @(link_name = "LLVMValueMetadataEntriesGetKind")
    ValueMetadataEntriesGetKind :: proc(Entries: ^ValueMetadataEntry, Index: u32) -> u32 ---

    /**
	* Returns the underlying metadata node of a value metadata entry at a
	* specific index.
	*/
    @(link_name = "LLVMValueMetadataEntriesGetMetadata")
    ValueMetadataEntriesGetMetadata :: proc(Entries: ^ValueMetadataEntry, Index: u32) -> MetadataRef ---

    /**
	* @defgroup LLVMCoreValueConstantGlobalVariable Global Variables
	*
	* This group contains functions that operate on global variable values.
	*
	* @see llvm::GlobalVariable
	*
	* @{
	*/
    @(link_name = "LLVMAddGlobal")
    AddGlobal :: proc(M: ModuleRef, Ty: TypeRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMAddGlobalInAddressSpace")
    AddGlobalInAddressSpace :: proc(M: ModuleRef, Ty: TypeRef, Name: cstring, AddressSpace: u32) -> ValueRef ---
    @(link_name = "LLVMGetNamedGlobal")
    GetNamedGlobal :: proc(M: ModuleRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMGetNamedGlobalWithLength")
    GetNamedGlobalWithLength :: proc(M: ModuleRef, Name: cstring, Length: i32) -> ValueRef ---
    @(link_name = "LLVMGetFirstGlobal")
    GetFirstGlobal :: proc(M: ModuleRef) -> ValueRef ---
    @(link_name = "LLVMGetLastGlobal")
    GetLastGlobal :: proc(M: ModuleRef) -> ValueRef ---
    @(link_name = "LLVMGetNextGlobal")
    GetNextGlobal :: proc(GlobalVar: ValueRef) -> ValueRef ---
    @(link_name = "LLVMGetPreviousGlobal")
    GetPreviousGlobal :: proc(GlobalVar: ValueRef) -> ValueRef ---
    @(link_name = "LLVMDeleteGlobal")
    DeleteGlobal :: proc(GlobalVar: ValueRef) ---
    @(link_name = "LLVMGetInitializer")
    GetInitializer :: proc(GlobalVar: ValueRef) -> ValueRef ---
    @(link_name = "LLVMSetInitializer")
    SetInitializer :: proc(GlobalVar: ValueRef, ConstantVal: ValueRef) ---
    @(link_name = "LLVMIsThreadLocal")
    IsThreadLocal :: proc(GlobalVar: ValueRef) -> Bool ---
    @(link_name = "LLVMSetThreadLocal")
    SetThreadLocal :: proc(GlobalVar: ValueRef, IsThreadLocal: Bool) ---
    @(link_name = "LLVMIsGlobalConstant")
    IsGlobalConstant :: proc(GlobalVar: ValueRef) -> Bool ---
    @(link_name = "LLVMSetGlobalConstant")
    SetGlobalConstant :: proc(GlobalVar: ValueRef, IsConstant: Bool) ---
    @(link_name = "LLVMGetThreadLocalMode")
    GetThreadLocalMode :: proc(GlobalVar: ValueRef) -> ThreadLocalMode ---
    @(link_name = "LLVMSetThreadLocalMode")
    SetThreadLocalMode :: proc(GlobalVar: ValueRef, Mode: ThreadLocalMode) ---
    @(link_name = "LLVMIsExternallyInitialized")
    IsExternallyInitialized :: proc(GlobalVar: ValueRef) -> Bool ---
    @(link_name = "LLVMSetExternallyInitialized")
    SetExternallyInitialized :: proc(GlobalVar: ValueRef, IsExtInit: Bool) ---

    /**
	* Add a GlobalAlias with the given value type, address space and aliasee.
	*
	* @see llvm::GlobalAlias::create()
	*/
    @(link_name = "LLVMAddAlias2")
    AddAlias2 :: proc(M: ModuleRef, ValueTy: TypeRef, AddrSpace: u32, Aliasee: ValueRef, Name: cstring) -> ValueRef ---

    /**
	* Obtain a GlobalAlias value from a Module by its name.
	*
	* The returned value corresponds to a llvm::GlobalAlias value.
	*
	* @see llvm::Module::getNamedAlias()
	*/
    @(link_name = "LLVMGetNamedGlobalAlias")
    GetNamedGlobalAlias :: proc(M: ModuleRef, Name: cstring, NameLen: i32) -> ValueRef ---

    /**
	* Obtain an iterator to the first GlobalAlias in a Module.
	*
	* @see llvm::Module::alias_begin()
	*/
    @(link_name = "LLVMGetFirstGlobalAlias")
    GetFirstGlobalAlias :: proc(M: ModuleRef) -> ValueRef ---

    /**
	* Obtain an iterator to the last GlobalAlias in a Module.
	*
	* @see llvm::Module::alias_end()
	*/
    @(link_name = "LLVMGetLastGlobalAlias")
    GetLastGlobalAlias :: proc(M: ModuleRef) -> ValueRef ---

    /**
	* Advance a GlobalAlias iterator to the next GlobalAlias.
	*
	* Returns NULL if the iterator was already at the end and there are no more
	* global aliases.
	*/
    @(link_name = "LLVMGetNextGlobalAlias")
    GetNextGlobalAlias :: proc(GA: ValueRef) -> ValueRef ---

    /**
	* Decrement a GlobalAlias iterator to the previous GlobalAlias.
	*
	* Returns NULL if the iterator was already at the beginning and there are
	* no previous global aliases.
	*/
    @(link_name = "LLVMGetPreviousGlobalAlias")
    GetPreviousGlobalAlias :: proc(GA: ValueRef) -> ValueRef ---

    /**
	* Retrieve the target value of an alias.
	*/
    @(link_name = "LLVMAliasGetAliasee")
    AliasGetAliasee :: proc(Alias: ValueRef) -> ValueRef ---

    /**
	* Set the target value of an alias.
	*/
    @(link_name = "LLVMAliasSetAliasee")
    AliasSetAliasee :: proc(Alias: ValueRef, Aliasee: ValueRef) ---

    /**
	* Remove a function from its containing module and deletes it.
	*
	* @see llvm::Function::eraseFromParent()
	*/
    @(link_name = "LLVMDeleteFunction")
    DeleteFunction :: proc(Fn: ValueRef) ---

    /**
	* Check whether the given function has a personality function.
	*
	* @see llvm::Function::hasPersonalityFn()
	*/
    @(link_name = "LLVMHasPersonalityFn")
    HasPersonalityFn :: proc(Fn: ValueRef) -> Bool ---

    /**
	* Obtain the personality function attached to the function.
	*
	* @see llvm::Function::getPersonalityFn()
	*/
    @(link_name = "LLVMGetPersonalityFn")
    GetPersonalityFn :: proc(Fn: ValueRef) -> ValueRef ---

    /**
	* Set the personality function attached to the function.
	*
	* @see llvm::Function::setPersonalityFn()
	*/
    @(link_name = "LLVMSetPersonalityFn")
    SetPersonalityFn :: proc(Fn: ValueRef, PersonalityFn: ValueRef) ---

    /**
	* Obtain the intrinsic ID number which matches the given function name.
	*
	* @see llvm::Intrinsic::lookupIntrinsicID()
	*/
    @(link_name = "LLVMLookupIntrinsicID")
    LookupIntrinsicID :: proc(Name: cstring, NameLen: i32) -> u32 ---

    /**
	* Obtain the ID number from a function instance.
	*
	* @see llvm::Function::getIntrinsicID()
	*/
    @(link_name = "LLVMGetIntrinsicID")
    GetIntrinsicID :: proc(Fn: ValueRef) -> u32 ---

    /**
	* Get or insert the declaration of an intrinsic.  For overloaded intrinsics,
	* parameter types must be provided to uniquely identify an overload.
	*
	* @see llvm::Intrinsic::getOrInsertDeclaration()
	*/
    @(link_name = "LLVMGetIntrinsicDeclaration")
    GetIntrinsicDeclaration :: proc(Mod: ModuleRef, ID: u32, ParamTypes: ^TypeRef, ParamCount: i32) -> ValueRef ---

    /**
	* Retrieves the type of an intrinsic.  For overloaded intrinsics, parameter
	* types must be provided to uniquely identify an overload.
	*
	* @see llvm::Intrinsic::getType()
	*/
    @(link_name = "LLVMIntrinsicGetType")
    IntrinsicGetType :: proc(Ctx: ContextRef, ID: u32, ParamTypes: ^TypeRef, ParamCount: i32) -> TypeRef ---

    /**
	* Retrieves the name of an intrinsic.
	*
	* @see llvm::Intrinsic::getName()
	*/
    @(link_name = "LLVMIntrinsicGetName")
    IntrinsicGetName :: proc(ID: u32, NameLength: ^i32) -> cstring ---

    /** Deprecated: Use IntrinsicCopyOverloadedName2 instead. */
    @(link_name = "LLVMIntrinsicCopyOverloadedName")
    IntrinsicCopyOverloadedName :: proc(ID: u32, ParamTypes: ^TypeRef, ParamCount: i32, NameLength: ^i32) -> cstring ---

    /**
	* Copies the name of an overloaded intrinsic identified by a given list of
	* parameter types.
	*
	* Unlike IntrinsicGetName, the caller is responsible for freeing the
	* returned string.
	*
	* This version also supports unnamed types.
	*
	* @see llvm::Intrinsic::getName()
	*/
    @(link_name = "LLVMIntrinsicCopyOverloadedName2")
    IntrinsicCopyOverloadedName2 :: proc(Mod: ModuleRef, ID: u32, ParamTypes: ^TypeRef, ParamCount: i32, NameLength: ^i32) -> cstring ---

    /**
	* Obtain if the intrinsic identified by the given ID is overloaded.
	*
	* @see llvm::Intrinsic::isOverloaded()
	*/
    @(link_name = "LLVMIntrinsicIsOverloaded")
    IntrinsicIsOverloaded :: proc(ID: u32) -> Bool ---

    /**
	* Obtain the calling function of a function.
	*
	* The returned value corresponds to the CallConv enumeration.
	*
	* @see llvm::Function::getCallingConv()
	*/
    @(link_name = "LLVMGetFunctionCallConv")
    GetFunctionCallConv :: proc(Fn: ValueRef) -> u32 ---

    /**
	* Set the calling convention of a function.
	*
	* @see llvm::Function::setCallingConv()
	*
	* @param Fn Function to operate on
	* @param CC CallConv to set calling convention to
	*/
    @(link_name = "LLVMSetFunctionCallConv")
    SetFunctionCallConv :: proc(Fn: ValueRef, CC: u32) ---

    /**
	* Obtain the name of the garbage collector to use during code
	* generation.
	*
	* @see llvm::Function::getGC()
	*/
    @(link_name = "LLVMGetGC")
    GetGC :: proc(Fn: ValueRef) -> cstring ---

    /**
	* Define the garbage collector to use during code generation.
	*
	* @see llvm::Function::setGC()
	*/
    @(link_name = "LLVMSetGC")
    SetGC :: proc(Fn: ValueRef, Name: cstring) ---

    /**
	* Gets the prefix data associated with a function. Only valid on functions, and
	* only if HasPrefixData returns true.
	* See https://llvm.org/docs/LangRef.html#prefix-data
	*/
    @(link_name = "LLVMGetPrefixData")
    GetPrefixData :: proc(Fn: ValueRef) -> ValueRef ---

    /**
	* Check if a given function has prefix data. Only valid on functions.
	* See https://llvm.org/docs/LangRef.html#prefix-data
	*/
    @(link_name = "LLVMHasPrefixData")
    HasPrefixData :: proc(Fn: ValueRef) -> Bool ---

    /**
	* Sets the prefix data for the function. Only valid on functions.
	* See https://llvm.org/docs/LangRef.html#prefix-data
	*/
    @(link_name = "LLVMSetPrefixData")
    SetPrefixData :: proc(Fn: ValueRef, prefixData: ValueRef) ---

    /**
	* Gets the prologue data associated with a function. Only valid on functions,
	* and only if HasPrologueData returns true.
	* See https://llvm.org/docs/LangRef.html#prologue-data
	*/
    @(link_name = "LLVMGetPrologueData")
    GetPrologueData :: proc(Fn: ValueRef) -> ValueRef ---

    /**
	* Check if a given function has prologue data. Only valid on functions.
	* See https://llvm.org/docs/LangRef.html#prologue-data
	*/
    @(link_name = "LLVMHasPrologueData")
    HasPrologueData :: proc(Fn: ValueRef) -> Bool ---

    /**
	* Sets the prologue data for the function. Only valid on functions.
	* See https://llvm.org/docs/LangRef.html#prologue-data
	*/
    @(link_name = "LLVMSetPrologueData")
    SetPrologueData :: proc(Fn: ValueRef, prologueData: ValueRef) ---

    /**
	* Add an attribute to a function.
	*
	* @see llvm::Function::addAttribute()
	*/
    @(link_name = "LLVMAddAttributeAtIndex")
    AddAttributeAtIndex :: proc(F: ValueRef, Idx: AttributeIndex, A: AttributeRef) ---
    @(link_name = "LLVMGetAttributeCountAtIndex")
    GetAttributeCountAtIndex :: proc(F: ValueRef, Idx: AttributeIndex) -> u32 ---
    @(link_name = "LLVMGetAttributesAtIndex")
    GetAttributesAtIndex :: proc(F: ValueRef, Idx: AttributeIndex, Attrs: ^AttributeRef) ---
    @(link_name = "LLVMGetEnumAttributeAtIndex")
    GetEnumAttributeAtIndex :: proc(F: ValueRef, Idx: AttributeIndex, KindID: u32) -> AttributeRef ---
    @(link_name = "LLVMGetStringAttributeAtIndex")
    GetStringAttributeAtIndex :: proc(F: ValueRef, Idx: AttributeIndex, K: cstring, KLen: u32) -> AttributeRef ---
    @(link_name = "LLVMRemoveEnumAttributeAtIndex")
    RemoveEnumAttributeAtIndex :: proc(F: ValueRef, Idx: AttributeIndex, KindID: u32) ---
    @(link_name = "LLVMRemoveStringAttributeAtIndex")
    RemoveStringAttributeAtIndex :: proc(F: ValueRef, Idx: AttributeIndex, K: cstring, KLen: u32) ---

    /**
	* Add a target-dependent attribute to a function
	* @see llvm::AttrBuilder::addAttribute()
	*/
    @(link_name = "LLVMAddTargetDependentFunctionAttr")
    AddTargetDependentFunctionAttr :: proc(Fn: ValueRef, A: cstring, V: cstring) ---

    /**
	* Obtain the number of parameters in a function.
	*
	* @see llvm::Function::arg_size()
	*/
    @(link_name = "LLVMCountParams")
    CountParams :: proc(Fn: ValueRef) -> u32 ---

    /**
	* Obtain the parameters in a function.
	*
	* The takes a pointer to a pre-allocated array of ValueRef that is
	* at least CountParams() long. This array will be filled with
	* ValueRef instances which correspond to the parameters the
	* function receives. Each ValueRef corresponds to a llvm::Argument
	* instance.
	*
	* @see llvm::Function::arg_begin()
	*/
    @(link_name = "LLVMGetParams")
    GetParams :: proc(Fn: ValueRef, Params: ^ValueRef) ---

    /**
	* Obtain the parameter at the specified index.
	*
	* Parameters are indexed from 0.
	*
	* @see llvm::Function::arg_begin()
	*/
    @(link_name = "LLVMGetParam")
    GetParam :: proc(Fn: ValueRef, Index: u32) -> ValueRef ---

    /**
	* Obtain the function to which this argument belongs.
	*
	* Unlike other functions in this group, this one takes an ValueRef
	* that corresponds to a llvm::Attribute.
	*
	* The returned ValueRef is the llvm::Function to which this
	* argument belongs.
	*/
    @(link_name = "LLVMGetParamParent")
    GetParamParent :: proc(Inst: ValueRef) -> ValueRef ---

    /**
	* Obtain the first parameter to a function.
	*
	* @see llvm::Function::arg_begin()
	*/
    @(link_name = "LLVMGetFirstParam")
    GetFirstParam :: proc(Fn: ValueRef) -> ValueRef ---

    /**
	* Obtain the last parameter to a function.
	*
	* @see llvm::Function::arg_end()
	*/
    @(link_name = "LLVMGetLastParam")
    GetLastParam :: proc(Fn: ValueRef) -> ValueRef ---

    /**
	* Obtain the next parameter to a function.
	*
	* This takes an ValueRef obtained from GetFirstParam() (which is
	* actually a wrapped iterator) and obtains the next parameter from the
	* underlying iterator.
	*/
    @(link_name = "LLVMGetNextParam")
    GetNextParam :: proc(Arg: ValueRef) -> ValueRef ---

    /**
	* Obtain the previous parameter to a function.
	*
	* This is the opposite of GetNextParam().
	*/
    @(link_name = "LLVMGetPreviousParam")
    GetPreviousParam :: proc(Arg: ValueRef) -> ValueRef ---

    /**
	* Set the alignment for a function parameter.
	*
	* @see llvm::Argument::addAttr()
	* @see llvm::AttrBuilder::addAlignmentAttr()
	*/
    @(link_name = "LLVMSetParamAlignment")
    SetParamAlignment :: proc(Arg: ValueRef, Align: u32) ---

    /**
	* Add a global indirect function to a module under a specified name.
	*
	* @see llvm::GlobalIFunc::create()
	*/
    @(link_name = "LLVMAddGlobalIFunc")
    AddGlobalIFunc :: proc(M: ModuleRef, Name: cstring, NameLen: i32, Ty: TypeRef, AddrSpace: u32, Resolver: ValueRef) -> ValueRef ---

    /**
	* Obtain a GlobalIFunc value from a Module by its name.
	*
	* The returned value corresponds to a llvm::GlobalIFunc value.
	*
	* @see llvm::Module::getNamedIFunc()
	*/
    @(link_name = "LLVMGetNamedGlobalIFunc")
    GetNamedGlobalIFunc :: proc(M: ModuleRef, Name: cstring, NameLen: i32) -> ValueRef ---

    /**
	* Obtain an iterator to the first GlobalIFunc in a Module.
	*
	* @see llvm::Module::ifunc_begin()
	*/
    @(link_name = "LLVMGetFirstGlobalIFunc")
    GetFirstGlobalIFunc :: proc(M: ModuleRef) -> ValueRef ---

    /**
	* Obtain an iterator to the last GlobalIFunc in a Module.
	*
	* @see llvm::Module::ifunc_end()
	*/
    @(link_name = "LLVMGetLastGlobalIFunc")
    GetLastGlobalIFunc :: proc(M: ModuleRef) -> ValueRef ---

    /**
	* Advance a GlobalIFunc iterator to the next GlobalIFunc.
	*
	* Returns NULL if the iterator was already at the end and there are no more
	* global aliases.
	*/
    @(link_name = "LLVMGetNextGlobalIFunc")
    GetNextGlobalIFunc :: proc(IFunc: ValueRef) -> ValueRef ---

    /**
	* Decrement a GlobalIFunc iterator to the previous GlobalIFunc.
	*
	* Returns NULL if the iterator was already at the beginning and there are
	* no previous global aliases.
	*/
    @(link_name = "LLVMGetPreviousGlobalIFunc")
    GetPreviousGlobalIFunc :: proc(IFunc: ValueRef) -> ValueRef ---

    /**
	* Retrieves the resolver function associated with this indirect function, or
	* NULL if it doesn't not exist.
	*
	* @see llvm::GlobalIFunc::getResolver()
	*/
    @(link_name = "LLVMGetGlobalIFuncResolver")
    GetGlobalIFuncResolver :: proc(IFunc: ValueRef) -> ValueRef ---

    /**
	* Sets the resolver function associated with this indirect function.
	*
	* @see llvm::GlobalIFunc::setResolver()
	*/
    @(link_name = "LLVMSetGlobalIFuncResolver")
    SetGlobalIFuncResolver :: proc(IFunc: ValueRef, Resolver: ValueRef) ---

    /**
	* Remove a global indirect function from its parent module and delete it.
	*
	* @see llvm::GlobalIFunc::eraseFromParent()
	*/
    @(link_name = "LLVMEraseGlobalIFunc")
    EraseGlobalIFunc :: proc(IFunc: ValueRef) ---

    /**
	* Remove a global indirect function from its parent module.
	*
	* This unlinks the global indirect function from its containing module but
	* keeps it alive.
	*
	* @see llvm::GlobalIFunc::removeFromParent()
	*/
    @(link_name = "LLVMRemoveGlobalIFunc")
    RemoveGlobalIFunc :: proc(IFunc: ValueRef) ---

    /**
	* Create an MDString value from a given string value.
	*
	* The MDString value does not take ownership of the given string, it remains
	* the responsibility of the caller to free it.
	*
	* @see llvm::MDString::get()
	*/
    @(link_name = "LLVMMDStringInContext2")
    MDStringInContext2 :: proc(C: ContextRef, Str: cstring, SLen: i32) -> MetadataRef ---

    /**
	* Create an MDNode value with the given array of operands.
	*
	* @see llvm::MDNode::get()
	*/
    @(link_name = "LLVMMDNodeInContext2")
    MDNodeInContext2 :: proc(C: ContextRef, MDs: ^MetadataRef, Count: i32) -> MetadataRef ---

    /**
	* Obtain a Metadata as a Value.
	*/
    @(link_name = "LLVMMetadataAsValue")
    MetadataAsValue :: proc(C: ContextRef, MD: MetadataRef) -> ValueRef ---

    /**
	* Obtain a Value as a Metadata.
	*/
    @(link_name = "LLVMValueAsMetadata")
    ValueAsMetadata :: proc(Val: ValueRef) -> MetadataRef ---

    /**
	* Obtain the underlying string from a MDString value.
	*
	* @param V Instance to obtain string from.
	* @param Length Memory address which will hold length of returned string.
	* @return String data in MDString.
	*/
    @(link_name = "LLVMGetMDString")
    GetMDString :: proc(V: ValueRef, Length: ^u32) -> cstring ---

    /**
	* Obtain the number of operands from an MDNode value.
	*
	* @param V MDNode to get number of operands from.
	* @return Number of operands of the MDNode.
	*/
    @(link_name = "LLVMGetMDNodeNumOperands")
    GetMDNodeNumOperands :: proc(V: ValueRef) -> u32 ---

    /**
	* Obtain the given MDNode's operands.
	*
	* The passed ValueRef pointer should point to enough memory to hold all of
	* the operands of the given MDNode (see GetMDNodeNumOperands) as
	* LLVMValueRefs. This memory will be populated with the LLVMValueRefs of the
	* MDNode's operands.
	*
	* @param V MDNode to get the operands from.
	* @param Dest Destination array for operands.
	*/
    @(link_name = "LLVMGetMDNodeOperands")
    GetMDNodeOperands :: proc(V: ValueRef, Dest: ^ValueRef) ---

    /**
	* Replace an operand at a specific index in a llvm::MDNode value.
	*
	* @see llvm::MDNode::replaceOperandWith()
	*/
    @(link_name = "LLVMReplaceMDNodeOperandWith")
    ReplaceMDNodeOperandWith :: proc(V: ValueRef, Index: u32, Replacement: MetadataRef) ---

    /** Deprecated: Use MDStringInContext2 instead. */
    @(link_name = "LLVMMDStringInContext")
    MDStringInContext :: proc(C: ContextRef, Str: cstring, SLen: u32) -> ValueRef ---

    /** Deprecated: Use MDStringInContext2 instead. */
    @(link_name = "LLVMMDString")
    MDString :: proc(Str: cstring, SLen: u32) -> ValueRef ---

    /** Deprecated: Use MDNodeInContext2 instead. */
    @(link_name = "LLVMMDNodeInContext")
    MDNodeInContext :: proc(C: ContextRef, Vals: ^ValueRef, Count: u32) -> ValueRef ---

    /** Deprecated: Use MDNodeInContext2 instead. */
    @(link_name = "LLVMMDNode")
    MDNode :: proc(Vals: ^ValueRef, Count: u32) -> ValueRef ---

    /**
	* Create a new operand bundle.
	*
	* Every invocation should be paired with DisposeOperandBundle() or memory
	* will be leaked.
	*
	* @param Tag Tag name of the operand bundle
	* @param TagLen Length of Tag
	* @param Args Memory address of an array of bundle operands
	* @param NumArgs Length of Args
	*/
    @(link_name = "LLVMCreateOperandBundle")
    CreateOperandBundle :: proc(Tag: cstring, TagLen: i32, Args: ^ValueRef, NumArgs: u32) -> OperandBundleRef ---

    /**
	* Destroy an operand bundle.
	*
	* This must be called for every created operand bundle or memory will be
	* leaked.
	*/
    @(link_name = "LLVMDisposeOperandBundle")
    DisposeOperandBundle :: proc(Bundle: OperandBundleRef) ---

    /**
	* Obtain the tag of an operand bundle as a string.
	*
	* @param Bundle Operand bundle to obtain tag of.
	* @param Len Out parameter which holds the length of the returned string.
	* @return The tag name of Bundle.
	* @see OperandBundleDef::getTag()
	*/
    @(link_name = "LLVMGetOperandBundleTag")
    GetOperandBundleTag :: proc(Bundle: OperandBundleRef, Len: ^i32) -> cstring ---

    /**
	* Obtain the number of operands for an operand bundle.
	*
	* @param Bundle Operand bundle to obtain operand count of.
	* @return The number of operands.
	* @see OperandBundleDef::input_size()
	*/
    @(link_name = "LLVMGetNumOperandBundleArgs")
    GetNumOperandBundleArgs :: proc(Bundle: OperandBundleRef) -> u32 ---

    /**
	* Obtain the operand for an operand bundle at the given index.
	*
	* @param Bundle Operand bundle to obtain operand of.
	* @param Index An operand index, must be less than
	* GetNumOperandBundleArgs().
	* @return The operand.
	*/
    @(link_name = "LLVMGetOperandBundleArgAtIndex")
    GetOperandBundleArgAtIndex :: proc(Bundle: OperandBundleRef, Index: u32) -> ValueRef ---

    /**
	* Convert a basic block instance to a value type.
	*/
    @(link_name = "LLVMBasicBlockAsValue")
    BasicBlockAsValue :: proc(BB: BasicBlockRef) -> ValueRef ---

    /**
	* Determine whether an ValueRef is itself a basic block.
	*/
    @(link_name = "LLVMValueIsBasicBlock")
    ValueIsBasicBlock :: proc(Val: ValueRef) -> Bool ---

    /**
	* Convert an ValueRef to an BasicBlockRef instance.
	*/
    @(link_name = "LLVMValueAsBasicBlock")
    ValueAsBasicBlock :: proc(Val: ValueRef) -> BasicBlockRef ---

    /**
	* Obtain the string name of a basic block.
	*/
    @(link_name = "LLVMGetBasicBlockName")
    GetBasicBlockName :: proc(BB: BasicBlockRef) -> cstring ---

    /**
	* Obtain the function to which a basic block belongs.
	*
	* @see llvm::BasicBlock::getParent()
	*/
    @(link_name = "LLVMGetBasicBlockParent")
    GetBasicBlockParent :: proc(BB: BasicBlockRef) -> ValueRef ---

    /**
	* Obtain the terminator instruction for a basic block.
	*
	* If the basic block does not have a terminator (it is not well-formed
	* if it doesn't), then NULL is returned.
	*
	* The returned ValueRef corresponds to an llvm::Instruction.
	*
	* @see llvm::BasicBlock::getTerminator()
	*/
    @(link_name = "LLVMGetBasicBlockTerminator")
    GetBasicBlockTerminator :: proc(BB: BasicBlockRef) -> ValueRef ---

    /**
	* Obtain the number of basic blocks in a function.
	*
	* @param Fn Function value to operate on.
	*/
    @(link_name = "LLVMCountBasicBlocks")
    CountBasicBlocks :: proc(Fn: ValueRef) -> u32 ---

    /**
	* Obtain all of the basic blocks in a function.
	*
	* This operates on a function value. The BasicBlocks parameter is a
	* pointer to a pre-allocated array of BasicBlockRef of at least
	* CountBasicBlocks() in length. This array is populated with
	* BasicBlockRef instances.
	*/
    @(link_name = "LLVMGetBasicBlocks")
    GetBasicBlocks :: proc(Fn: ValueRef, BasicBlocks: ^BasicBlockRef) ---

    /**
	* Obtain the first basic block in a function.
	*
	* The returned basic block can be used as an iterator. You will likely
	* eventually call into GetNextBasicBlock() with it.
	*
	* @see llvm::Function::begin()
	*/
    @(link_name = "LLVMGetFirstBasicBlock")
    GetFirstBasicBlock :: proc(Fn: ValueRef) -> BasicBlockRef ---

    /**
	* Obtain the last basic block in a function.
	*
	* @see llvm::Function::end()
	*/
    @(link_name = "LLVMGetLastBasicBlock")
    GetLastBasicBlock :: proc(Fn: ValueRef) -> BasicBlockRef ---

    /**
	* Advance a basic block iterator.
	*/
    @(link_name = "LLVMGetNextBasicBlock")
    GetNextBasicBlock :: proc(BB: BasicBlockRef) -> BasicBlockRef ---

    /**
	* Go backwards in a basic block iterator.
	*/
    @(link_name = "LLVMGetPreviousBasicBlock")
    GetPreviousBasicBlock :: proc(BB: BasicBlockRef) -> BasicBlockRef ---

    /**
	* Obtain the basic block that corresponds to the entry point of a
	* function.
	*
	* @see llvm::Function::getEntryBlock()
	*/
    @(link_name = "LLVMGetEntryBasicBlock")
    GetEntryBasicBlock :: proc(Fn: ValueRef) -> BasicBlockRef ---

    /**
	* Insert the given basic block after the insertion point of the given builder.
	*
	* The insertion point must be valid.
	*
	* @see llvm::Function::BasicBlockListType::insertAfter()
	*/
    @(link_name = "LLVMInsertExistingBasicBlockAfterInsertBlock")
    InsertExistingBasicBlockAfterInsertBlock :: proc(Builder: BuilderRef, BB: BasicBlockRef) ---

    /**
	* Append the given basic block to the basic block list of the given function.
	*
	* @see llvm::Function::BasicBlockListType::push_back()
	*/
    @(link_name = "LLVMAppendExistingBasicBlock")
    AppendExistingBasicBlock :: proc(Fn: ValueRef, BB: BasicBlockRef) ---

    /**
	* Create a new basic block without inserting it into a function.
	*
	* @see llvm::BasicBlock::Create()
	*/
    @(link_name = "LLVMCreateBasicBlockInContext")
    CreateBasicBlockInContext :: proc(C: ContextRef, Name: cstring) -> BasicBlockRef ---

    /**
	* Append a basic block to the end of a function.
	*
	* @see llvm::BasicBlock::Create()
	*/
    @(link_name = "LLVMAppendBasicBlockInContext")
    AppendBasicBlockInContext :: proc(C: ContextRef, Fn: ValueRef, Name: cstring) -> BasicBlockRef ---

    /**
	* Append a basic block to the end of a function using the global
	* context.
	*
	* @see llvm::BasicBlock::Create()
	*/
    @(link_name = "LLVMAppendBasicBlock")
    AppendBasicBlock :: proc(Fn: ValueRef, Name: cstring) -> BasicBlockRef ---

    /**
	* Insert a basic block in a function before another basic block.
	*
	* The function to add to is determined by the function of the
	* passed basic block.
	*
	* @see llvm::BasicBlock::Create()
	*/
    @(link_name = "LLVMInsertBasicBlockInContext")
    InsertBasicBlockInContext :: proc(C: ContextRef, BB: BasicBlockRef, Name: cstring) -> BasicBlockRef ---

    /**
	* Insert a basic block in a function using the global context.
	*
	* @see llvm::BasicBlock::Create()
	*/
    @(link_name = "LLVMInsertBasicBlock")
    InsertBasicBlock :: proc(InsertBeforeBB: BasicBlockRef, Name: cstring) -> BasicBlockRef ---

    /**
	* Remove a basic block from a function and delete it.
	*
	* This deletes the basic block from its containing function and deletes
	* the basic block itself.
	*
	* @see llvm::BasicBlock::eraseFromParent()
	*/
    @(link_name = "LLVMDeleteBasicBlock")
    DeleteBasicBlock :: proc(BB: BasicBlockRef) ---

    /**
	* Remove a basic block from a function.
	*
	* This deletes the basic block from its containing function but keep
	* the basic block alive.
	*
	* @see llvm::BasicBlock::removeFromParent()
	*/
    @(link_name = "LLVMRemoveBasicBlockFromParent")
    RemoveBasicBlockFromParent :: proc(BB: BasicBlockRef) ---

    /**
	* Move a basic block to before another one.
	*
	* @see llvm::BasicBlock::moveBefore()
	*/
    @(link_name = "LLVMMoveBasicBlockBefore")
    MoveBasicBlockBefore :: proc(BB: BasicBlockRef, MovePos: BasicBlockRef) ---

    /**
	* Move a basic block to after another one.
	*
	* @see llvm::BasicBlock::moveAfter()
	*/
    @(link_name = "LLVMMoveBasicBlockAfter")
    MoveBasicBlockAfter :: proc(BB: BasicBlockRef, MovePos: BasicBlockRef) ---

    /**
	* Obtain the first instruction in a basic block.
	*
	* The returned ValueRef corresponds to a llvm::Instruction
	* instance.
	*/
    @(link_name = "LLVMGetFirstInstruction")
    GetFirstInstruction :: proc(BB: BasicBlockRef) -> ValueRef ---

    /**
	* Obtain the last instruction in a basic block.
	*
	* The returned ValueRef corresponds to an LLVM:Instruction.
	*/
    @(link_name = "LLVMGetLastInstruction")
    GetLastInstruction :: proc(BB: BasicBlockRef) -> ValueRef ---

    /**
	* Determine whether an instruction has any metadata attached.
	*/
    @(link_name = "LLVMHasMetadata")
    HasMetadata :: proc(Val: ValueRef) -> i32 ---

    /**
	* Return metadata associated with an instruction value.
	*/
    @(link_name = "LLVMGetMetadata")
    GetMetadata :: proc(Val: ValueRef, KindID: u32) -> ValueRef ---

    /**
	* Set metadata associated with an instruction value.
	*/
    @(link_name = "LLVMSetMetadata")
    SetMetadata :: proc(Val: ValueRef, KindID: u32, Node: ValueRef) ---

    /**
	* Returns the metadata associated with an instruction value, but filters out
	* all the debug locations.
	*
	* @see llvm::Instruction::getAllMetadataOtherThanDebugLoc()
	*/
    @(link_name = "LLVMInstructionGetAllMetadataOtherThanDebugLoc")
    InstructionGetAllMetadataOtherThanDebugLoc :: proc(Instr: ValueRef, NumEntries: ^i32) -> ^ValueMetadataEntry ---

    /**
	* Obtain the basic block to which an instruction belongs.
	*
	* @see llvm::Instruction::getParent()
	*/
    @(link_name = "LLVMGetInstructionParent")
    GetInstructionParent :: proc(Inst: ValueRef) -> BasicBlockRef ---

    /**
	* Obtain the instruction that occurs after the one specified.
	*
	* The next instruction will be from the same basic block.
	*
	* If this is the last instruction in a basic block, NULL will be
	* returned.
	*/
    @(link_name = "LLVMGetNextInstruction")
    GetNextInstruction :: proc(Inst: ValueRef) -> ValueRef ---

    /**
	* Obtain the instruction that occurred before this one.
	*
	* If the instruction is the first instruction in a basic block, NULL
	* will be returned.
	*/
    @(link_name = "LLVMGetPreviousInstruction")
    GetPreviousInstruction :: proc(Inst: ValueRef) -> ValueRef ---

    /**
	* Remove an instruction.
	*
	* The instruction specified is removed from its containing building
	* block but is kept alive.
	*
	* @see llvm::Instruction::removeFromParent()
	*/
    @(link_name = "LLVMInstructionRemoveFromParent")
    InstructionRemoveFromParent :: proc(Inst: ValueRef) ---

    /**
	* Remove and delete an instruction.
	*
	* The instruction specified is removed from its containing building
	* block and then deleted.
	*
	* @see llvm::Instruction::eraseFromParent()
	*/
    @(link_name = "LLVMInstructionEraseFromParent")
    InstructionEraseFromParent :: proc(Inst: ValueRef) ---

    /**
	* Delete an instruction.
	*
	* The instruction specified is deleted. It must have previously been
	* removed from its containing building block.
	*
	* @see llvm::Value::deleteValue()
	*/
    @(link_name = "LLVMDeleteInstruction")
    DeleteInstruction :: proc(Inst: ValueRef) ---

    /**
	* Obtain the code opcode for an individual instruction.
	*
	* @see llvm::Instruction::getOpCode()
	*/
    @(link_name = "LLVMGetInstructionOpcode")
    GetInstructionOpcode :: proc(Inst: ValueRef) -> Opcode ---

    /**
	* Obtain the predicate of an instruction.
	*
	* This is only valid for instructions that correspond to llvm::ICmpInst.
	*
	* @see llvm::ICmpInst::getPredicate()
	*/
    @(link_name = "LLVMGetICmpPredicate")
    GetICmpPredicate :: proc(Inst: ValueRef) -> IntPredicate ---

    /**
	* Get whether or not an icmp instruction has the samesign flag.
	*
	* This is only valid for instructions that correspond to llvm::ICmpInst.
	*
	* @see llvm::ICmpInst::hasSameSign()
	*/
    @(link_name = "LLVMGetICmpSameSign")
    GetICmpSameSign :: proc(Inst: ValueRef) -> Bool ---

    /**
	* Set the samesign flag on an icmp instruction.
	*
	* This is only valid for instructions that correspond to llvm::ICmpInst.
	*
	* @see llvm::ICmpInst::setSameSign()
	*/
    @(link_name = "LLVMSetICmpSameSign")
    SetICmpSameSign :: proc(Inst: ValueRef, SameSign: Bool) ---

    /**
	* Obtain the float predicate of an instruction.
	*
	* This is only valid for instructions that correspond to llvm::FCmpInst.
	*
	* @see llvm::FCmpInst::getPredicate()
	*/
    @(link_name = "LLVMGetFCmpPredicate")
    GetFCmpPredicate :: proc(Inst: ValueRef) -> RealPredicate ---

    /**
	* Create a copy of 'this' instruction that is identical in all ways
	* except the following:
	*   * The instruction has no parent
	*   * The instruction has no name
	*
	* @see llvm::Instruction::clone()
	*/
    @(link_name = "LLVMInstructionClone")
    InstructionClone :: proc(Inst: ValueRef) -> ValueRef ---

    /**
	* Determine whether an instruction is a terminator. This routine is named to
	* be compatible with historical functions that did this by querying the
	* underlying C++ type.
	*
	* @see llvm::Instruction::isTerminator()
	*/
    @(link_name = "LLVMIsATerminatorInst")
    IsATerminatorInst :: proc(Inst: ValueRef) -> ValueRef ---

    /**
	* Obtain the first debug record attached to an instruction.
	*
	* Use GetNextDbgRecord() and GetPreviousDbgRecord() to traverse the
	* sequence of DbgRecords.
	*
	* Return the first DbgRecord attached to Inst or NULL if there are none.
	*
	* @see llvm::Instruction::getDbgRecordRange()
	*/
    @(link_name = "LLVMGetFirstDbgRecord")
    GetFirstDbgRecord :: proc(Inst: ValueRef) -> DbgRecordRef ---

    /**
	* Obtain the last debug record attached to an instruction.
	*
	* Return the last DbgRecord attached to Inst or NULL if there are none.
	*
	* @see llvm::Instruction::getDbgRecordRange()
	*/
    @(link_name = "LLVMGetLastDbgRecord")
    GetLastDbgRecord :: proc(Inst: ValueRef) -> DbgRecordRef ---

    /**
	* Obtain the next DbgRecord in the sequence or NULL if there are no more.
	*
	* @see llvm::Instruction::getDbgRecordRange()
	*/
    @(link_name = "LLVMGetNextDbgRecord")
    GetNextDbgRecord :: proc(DbgRecord: DbgRecordRef) -> DbgRecordRef ---

    /**
	* Obtain the previous DbgRecord in the sequence or NULL if there are no more.
	*
	* @see llvm::Instruction::getDbgRecordRange()
	*/
    @(link_name = "LLVMGetPreviousDbgRecord")
    GetPreviousDbgRecord :: proc(DbgRecord: DbgRecordRef) -> DbgRecordRef ---

    /**
	* Get the debug location attached to the debug record.
	*
	* @see llvm::DbgRecord::getDebugLoc()
	*/
    @(link_name = "LLVMDbgRecordGetDebugLoc")
    DbgRecordGetDebugLoc :: proc(Rec: DbgRecordRef) -> MetadataRef ---
    @(link_name = "LLVMDbgRecordGetKind")
    DbgRecordGetKind :: proc(Rec: DbgRecordRef) -> DbgRecordKind ---

    /**
	* Get the value of the DbgVariableRecord.
	*
	* @see llvm::DbgVariableRecord::getValue()
	*/
    @(link_name = "LLVMDbgVariableRecordGetValue")
    DbgVariableRecordGetValue :: proc(Rec: DbgRecordRef, OpIdx: u32) -> ValueRef ---

    /**
	* Get the debug info variable of the DbgVariableRecord.
	*
	* @see llvm::DbgVariableRecord::getVariable()
	*/
    @(link_name = "LLVMDbgVariableRecordGetVariable")
    DbgVariableRecordGetVariable :: proc(Rec: DbgRecordRef) -> MetadataRef ---

    /**
	* Get the debug info expression of the DbgVariableRecord.
	*
	* @see llvm::DbgVariableRecord::getExpression()
	*/
    @(link_name = "LLVMDbgVariableRecordGetExpression")
    DbgVariableRecordGetExpression :: proc(Rec: DbgRecordRef) -> MetadataRef ---

    /**
	* Obtain the argument count for a call instruction.
	*
	* This expects an ValueRef that corresponds to a llvm::CallInst,
	* llvm::InvokeInst, or llvm:FuncletPadInst.
	*
	* @see llvm::CallInst::getNumArgOperands()
	* @see llvm::InvokeInst::getNumArgOperands()
	* @see llvm::FuncletPadInst::getNumArgOperands()
	*/
    @(link_name = "LLVMGetNumArgOperands")
    GetNumArgOperands :: proc(Instr: ValueRef) -> u32 ---

    /**
	* Set the calling convention for a call instruction.
	*
	* This expects an ValueRef that corresponds to a llvm::CallInst or
	* llvm::InvokeInst.
	*
	* @see llvm::CallInst::setCallingConv()
	* @see llvm::InvokeInst::setCallingConv()
	*/
    @(link_name = "LLVMSetInstructionCallConv")
    SetInstructionCallConv :: proc(Instr: ValueRef, CC: u32) ---

    /**
	* Obtain the calling convention for a call instruction.
	*
	* This is the opposite of SetInstructionCallConv(). Reads its
	* usage.
	*
	* @see SetInstructionCallConv()
	*/
    @(link_name = "LLVMGetInstructionCallConv")
    GetInstructionCallConv :: proc(Instr: ValueRef) -> u32 ---
    @(link_name = "LLVMSetInstrParamAlignment")
    SetInstrParamAlignment :: proc(Instr: ValueRef, Idx: AttributeIndex, Align: u32) ---
    @(link_name = "LLVMAddCallSiteAttribute")
    AddCallSiteAttribute :: proc(C: ValueRef, Idx: AttributeIndex, A: AttributeRef) ---
    @(link_name = "LLVMGetCallSiteAttributeCount")
    GetCallSiteAttributeCount :: proc(C: ValueRef, Idx: AttributeIndex) -> u32 ---
    @(link_name = "LLVMGetCallSiteAttributes")
    GetCallSiteAttributes :: proc(C: ValueRef, Idx: AttributeIndex, Attrs: ^AttributeRef) ---
    @(link_name = "LLVMGetCallSiteEnumAttribute")
    GetCallSiteEnumAttribute :: proc(C: ValueRef, Idx: AttributeIndex, KindID: u32) -> AttributeRef ---
    @(link_name = "LLVMGetCallSiteStringAttribute")
    GetCallSiteStringAttribute :: proc(C: ValueRef, Idx: AttributeIndex, K: cstring, KLen: u32) -> AttributeRef ---
    @(link_name = "LLVMRemoveCallSiteEnumAttribute")
    RemoveCallSiteEnumAttribute :: proc(C: ValueRef, Idx: AttributeIndex, KindID: u32) ---
    @(link_name = "LLVMRemoveCallSiteStringAttribute")
    RemoveCallSiteStringAttribute :: proc(C: ValueRef, Idx: AttributeIndex, K: cstring, KLen: u32) ---

    /**
	* Obtain the function type called by this instruction.
	*
	* @see llvm::CallBase::getFunctionType()
	*/
    @(link_name = "LLVMGetCalledFunctionType")
    GetCalledFunctionType :: proc(C: ValueRef) -> TypeRef ---

    /**
	* Obtain the pointer to the function invoked by this instruction.
	*
	* This expects an ValueRef that corresponds to a llvm::CallInst or
	* llvm::InvokeInst.
	*
	* @see llvm::CallInst::getCalledOperand()
	* @see llvm::InvokeInst::getCalledOperand()
	*/
    @(link_name = "LLVMGetCalledValue")
    GetCalledValue :: proc(Instr: ValueRef) -> ValueRef ---

    /**
	* Obtain the number of operand bundles attached to this instruction.
	*
	* This only works on llvm::CallInst and llvm::InvokeInst instructions.
	*
	* @see llvm::CallBase::getNumOperandBundles()
	*/
    @(link_name = "LLVMGetNumOperandBundles")
    GetNumOperandBundles :: proc(C: ValueRef) -> u32 ---

    /**
	* Obtain the operand bundle attached to this instruction at the given index.
	* Use DisposeOperandBundle to free the operand bundle.
	*
	* This only works on llvm::CallInst and llvm::InvokeInst instructions.
	*/
    @(link_name = "LLVMGetOperandBundleAtIndex")
    GetOperandBundleAtIndex :: proc(C: ValueRef, Index: u32) -> OperandBundleRef ---

    /**
	* Obtain whether a call instruction is a tail call.
	*
	* This only works on llvm::CallInst instructions.
	*
	* @see llvm::CallInst::isTailCall()
	*/
    @(link_name = "LLVMIsTailCall")
    IsTailCall :: proc(CallInst: ValueRef) -> Bool ---

    /**
	* Set whether a call instruction is a tail call.
	*
	* This only works on llvm::CallInst instructions.
	*
	* @see llvm::CallInst::setTailCall()
	*/
    @(link_name = "LLVMSetTailCall")
    SetTailCall :: proc(CallInst: ValueRef, IsTailCall: Bool) ---

    /**
	* Obtain a tail call kind of the call instruction.
	*
	* @see llvm::CallInst::setTailCallKind()
	*/
    @(link_name = "LLVMGetTailCallKind")
    GetTailCallKind :: proc(CallInst: ValueRef) -> TailCallKind ---

    /**
	* Set the call kind of the call instruction.
	*
	* @see llvm::CallInst::getTailCallKind()
	*/
    @(link_name = "LLVMSetTailCallKind")
    SetTailCallKind :: proc(CallInst: ValueRef, kind: TailCallKind) ---

    /**
	* Return the normal destination basic block.
	*
	* This only works on llvm::InvokeInst instructions.
	*
	* @see llvm::InvokeInst::getNormalDest()
	*/
    @(link_name = "LLVMGetNormalDest")
    GetNormalDest :: proc(InvokeInst: ValueRef) -> BasicBlockRef ---

    /**
	* Return the unwind destination basic block.
	*
	* Works on llvm::InvokeInst, llvm::CleanupReturnInst, and
	* llvm::CatchSwitchInst instructions.
	*
	* @see llvm::InvokeInst::getUnwindDest()
	* @see llvm::CleanupReturnInst::getUnwindDest()
	* @see llvm::CatchSwitchInst::getUnwindDest()
	*/
    @(link_name = "LLVMGetUnwindDest")
    GetUnwindDest :: proc(InvokeInst: ValueRef) -> BasicBlockRef ---

    /**
	* Set the normal destination basic block.
	*
	* This only works on llvm::InvokeInst instructions.
	*
	* @see llvm::InvokeInst::setNormalDest()
	*/
    @(link_name = "LLVMSetNormalDest")
    SetNormalDest :: proc(InvokeInst: ValueRef, B: BasicBlockRef) ---

    /**
	* Set the unwind destination basic block.
	*
	* Works on llvm::InvokeInst, llvm::CleanupReturnInst, and
	* llvm::CatchSwitchInst instructions.
	*
	* @see llvm::InvokeInst::setUnwindDest()
	* @see llvm::CleanupReturnInst::setUnwindDest()
	* @see llvm::CatchSwitchInst::setUnwindDest()
	*/
    @(link_name = "LLVMSetUnwindDest")
    SetUnwindDest :: proc(InvokeInst: ValueRef, B: BasicBlockRef) ---

    /**
	* Get the default destination of a CallBr instruction.
	*
	* @see llvm::CallBrInst::getDefaultDest()
	*/
    @(link_name = "LLVMGetCallBrDefaultDest")
    GetCallBrDefaultDest :: proc(CallBr: ValueRef) -> BasicBlockRef ---

    /**
	* Get the number of indirect destinations of a CallBr instruction.
	*
	* @see llvm::CallBrInst::getNumIndirectDests()
	
	*/
    @(link_name = "LLVMGetCallBrNumIndirectDests")
    GetCallBrNumIndirectDests :: proc(CallBr: ValueRef) -> u32 ---

    /**
	* Get the indirect destination of a CallBr instruction at the given index.
	*
	* @see llvm::CallBrInst::getIndirectDest()
	*/
    @(link_name = "LLVMGetCallBrIndirectDest")
    GetCallBrIndirectDest :: proc(CallBr: ValueRef, Idx: u32) -> BasicBlockRef ---

    /**
	* Return the number of successors that this terminator has.
	*
	* @see llvm::Instruction::getNumSuccessors
	*/
    @(link_name = "LLVMGetNumSuccessors")
    GetNumSuccessors :: proc(Term: ValueRef) -> u32 ---

    /**
	* Return the specified successor.
	*
	* @see llvm::Instruction::getSuccessor
	*/
    @(link_name = "LLVMGetSuccessor")
    GetSuccessor :: proc(Term: ValueRef, i: u32) -> BasicBlockRef ---

    /**
	* Update the specified successor to point at the provided block.
	*
	* @see llvm::Instruction::setSuccessor
	*/
    @(link_name = "LLVMSetSuccessor")
    SetSuccessor :: proc(Term: ValueRef, i: u32, block: BasicBlockRef) ---

    /**
	* Return if a branch is conditional.
	*
	* This only works on llvm::BranchInst instructions.
	*
	* @see llvm::BranchInst::isConditional
	*/
    @(link_name = "LLVMIsConditional")
    IsConditional :: proc(Branch: ValueRef) -> Bool ---

    /**
	* Return the condition of a branch instruction.
	*
	* This only works on llvm::BranchInst instructions.
	*
	* @see llvm::BranchInst::getCondition
	*/
    @(link_name = "LLVMGetCondition")
    GetCondition :: proc(Branch: ValueRef) -> ValueRef ---

    /**
	* Set the condition of a branch instruction.
	*
	* This only works on llvm::BranchInst instructions.
	*
	* @see llvm::BranchInst::setCondition
	*/
    @(link_name = "LLVMSetCondition")
    SetCondition :: proc(Branch: ValueRef, Cond: ValueRef) ---

    /**
	* Obtain the default destination basic block of a switch instruction.
	*
	* This only works on llvm::SwitchInst instructions.
	*
	* @see llvm::SwitchInst::getDefaultDest()
	*/
    @(link_name = "LLVMGetSwitchDefaultDest")
    GetSwitchDefaultDest :: proc(SwitchInstr: ValueRef) -> BasicBlockRef ---

    /**
	* Obtain the case value for a successor of a switch instruction. i corresponds
	* to the successor index. The first successor is the default destination, so i
	* must be greater than zero.
	*
	* This only works on llvm::SwitchInst instructions.
	*
	* @see llvm::SwitchInst::CaseHandle::getCaseValue()
	*/
    @(link_name = "LLVMGetSwitchCaseValue")
    GetSwitchCaseValue :: proc(SwitchInstr: ValueRef, i: u32) -> ValueRef ---

    /**
	* Set the case value for a successor of a switch instruction. i corresponds to
	* the successor index. The first successor is the default destination, so i
	* must be greater than zero.
	*
	* This only works on llvm::SwitchInst instructions.
	*
	* @see llvm::SwitchInst::CaseHandle::setValue()
	*/
    @(link_name = "LLVMSetSwitchCaseValue")
    SetSwitchCaseValue :: proc(SwitchInstr: ValueRef, i: u32, CaseValue: ValueRef) ---

    /**
	* Obtain the type that is being allocated by the alloca instruction.
	*/
    @(link_name = "LLVMGetAllocatedType")
    GetAllocatedType :: proc(Alloca: ValueRef) -> TypeRef ---

    /**
	* Check whether the given GEP operator is inbounds.
	*/
    @(link_name = "LLVMIsInBounds")
    IsInBounds :: proc(GEP: ValueRef) -> Bool ---

    /**
	* Set the given GEP instruction to be inbounds or not.
	*/
    @(link_name = "LLVMSetIsInBounds")
    SetIsInBounds :: proc(GEP: ValueRef, InBounds: Bool) ---

    /**
	* Get the source element type of the given GEP operator.
	*/
    @(link_name = "LLVMGetGEPSourceElementType")
    GetGEPSourceElementType :: proc(GEP: ValueRef) -> TypeRef ---

    /**
	* Get the no-wrap related flags for the given GEP instruction.
	*
	* @see llvm::GetElementPtrInst::getNoWrapFlags
	*/
    @(link_name = "LLVMGEPGetNoWrapFlags")
    GEPGetNoWrapFlags :: proc(GEP: ValueRef) -> GEPNoWrapFlags ---

    /**
	* Set the no-wrap related flags for the given GEP instruction.
	*
	* @see llvm::GetElementPtrInst::setNoWrapFlags
	*/
    @(link_name = "LLVMGEPSetNoWrapFlags")
    GEPSetNoWrapFlags :: proc(GEP: ValueRef, NoWrapFlags: GEPNoWrapFlags) ---

    /**
	* Add an incoming value to the end of a PHI list.
	*/
    @(link_name = "LLVMAddIncoming")
    AddIncoming :: proc(PhiNode: ValueRef, IncomingValues: ^ValueRef, IncomingBlocks: ^BasicBlockRef, Count: u32) ---

    /**
	* Obtain the number of incoming basic blocks to a PHI node.
	*/
    @(link_name = "LLVMCountIncoming")
    CountIncoming :: proc(PhiNode: ValueRef) -> u32 ---

    /**
	* Obtain an incoming value to a PHI node as an ValueRef.
	*/
    @(link_name = "LLVMGetIncomingValue")
    GetIncomingValue :: proc(PhiNode: ValueRef, Index: u32) -> ValueRef ---

    /**
	* Obtain an incoming value to a PHI node as an BasicBlockRef.
	*/
    @(link_name = "LLVMGetIncomingBlock")
    GetIncomingBlock :: proc(PhiNode: ValueRef, Index: u32) -> BasicBlockRef ---

    /**
	* Obtain the number of indices.
	* NB: This also works on GEP operators.
	*/
    @(link_name = "LLVMGetNumIndices")
    GetNumIndices :: proc(Inst: ValueRef) -> u32 ---

    /**
	* Obtain the indices as an array.
	*/
    @(link_name = "LLVMGetIndices")
    GetIndices :: proc(Inst: ValueRef) -> ^u32 ---

    /**
	* @defgroup LLVMCCoreInstructionBuilder Instruction Builders
	*
	* An instruction builder represents a point within a basic block and is
	* the exclusive means of building instructions using the C interface.
	*
	* @{
	*/
    @(link_name = "LLVMCreateBuilderInContext")
    CreateBuilderInContext :: proc(C: ContextRef) -> BuilderRef ---
    @(link_name = "LLVMCreateBuilder")
    CreateBuilder :: proc() -> BuilderRef ---

    /**
	* Set the builder position before Instr but after any attached debug records,
	* or if Instr is null set the position to the end of Block.
	*/
    @(link_name = "LLVMPositionBuilder")
    PositionBuilder :: proc(Builder: BuilderRef, Block: BasicBlockRef, Instr: ValueRef) ---

    /**
	* Set the builder position before Instr and any attached debug records,
	* or if Instr is null set the position to the end of Block.
	*/
    @(link_name = "LLVMPositionBuilderBeforeDbgRecords")
    PositionBuilderBeforeDbgRecords :: proc(Builder: BuilderRef, Block: BasicBlockRef, Inst: ValueRef) ---

    /**
	* Set the builder position before Instr but after any attached debug records.
	*/
    @(link_name = "LLVMPositionBuilderBefore")
    PositionBuilderBefore :: proc(Builder: BuilderRef, Instr: ValueRef) ---

    /**
	* Set the builder position before Instr and any attached debug records.
	*/
    @(link_name = "LLVMPositionBuilderBeforeInstrAndDbgRecords")
    PositionBuilderBeforeInstrAndDbgRecords :: proc(Builder: BuilderRef, Instr: ValueRef) ---
    @(link_name = "LLVMPositionBuilderAtEnd")
    PositionBuilderAtEnd :: proc(Builder: BuilderRef, Block: BasicBlockRef) ---
    @(link_name = "LLVMGetInsertBlock")
    GetInsertBlock :: proc(Builder: BuilderRef) -> BasicBlockRef ---
    @(link_name = "LLVMClearInsertionPosition")
    ClearInsertionPosition :: proc(Builder: BuilderRef) ---
    @(link_name = "LLVMInsertIntoBuilder")
    InsertIntoBuilder :: proc(Builder: BuilderRef, Instr: ValueRef) ---
    @(link_name = "LLVMInsertIntoBuilderWithName")
    InsertIntoBuilderWithName :: proc(Builder: BuilderRef, Instr: ValueRef, Name: cstring) ---
    @(link_name = "LLVMDisposeBuilder")
    DisposeBuilder :: proc(Builder: BuilderRef) ---

    /**
	* Get location information used by debugging information.
	*
	* @see llvm::IRBuilder::getCurrentDebugLocation()
	*/
    @(link_name = "LLVMGetCurrentDebugLocation2")
    GetCurrentDebugLocation2 :: proc(Builder: BuilderRef) -> MetadataRef ---

    /**
	* Set location information used by debugging information.
	*
	* To clear the location metadata of the given instruction, pass NULL to \p Loc.
	*
	* @see llvm::IRBuilder::SetCurrentDebugLocation()
	*/
    @(link_name = "LLVMSetCurrentDebugLocation2")
    SetCurrentDebugLocation2 :: proc(Builder: BuilderRef, Loc: MetadataRef) ---

    /**
	* Attempts to set the debug location for the given instruction using the
	* current debug location for the given builder.  If the builder has no current
	* debug location, this function is a no-op.
	*
	* @deprecated SetInstDebugLocation is deprecated in favor of the more general
	*             AddMetadataToInst.
	*
	* @see llvm::IRBuilder::SetInstDebugLocation()
	*/
    @(link_name = "LLVMSetInstDebugLocation")
    SetInstDebugLocation :: proc(Builder: BuilderRef, Inst: ValueRef) ---

    /**
	* Adds the metadata registered with the given builder to the given instruction.
	*
	* @see llvm::IRBuilder::AddMetadataToInst()
	*/
    @(link_name = "LLVMAddMetadataToInst")
    AddMetadataToInst :: proc(Builder: BuilderRef, Inst: ValueRef) ---

    /**
	* Get the dafult floating-point math metadata for a given builder.
	*
	* @see llvm::IRBuilder::getDefaultFPMathTag()
	*/
    @(link_name = "LLVMBuilderGetDefaultFPMathTag")
    BuilderGetDefaultFPMathTag :: proc(Builder: BuilderRef) -> MetadataRef ---

    /**
	* Set the default floating-point math metadata for the given builder.
	*
	* To clear the metadata, pass NULL to \p FPMathTag.
	*
	* @see llvm::IRBuilder::setDefaultFPMathTag()
	*/
    @(link_name = "LLVMBuilderSetDefaultFPMathTag")
    BuilderSetDefaultFPMathTag :: proc(Builder: BuilderRef, FPMathTag: MetadataRef) ---

    /**
	* Obtain the context to which this builder is associated.
	*
	* @see llvm::IRBuilder::getContext()
	*/
    @(link_name = "LLVMGetBuilderContext")
    GetBuilderContext :: proc(Builder: BuilderRef) -> ContextRef ---

    /**
	* Deprecated: Passing the NULL location will crash.
	* Use GetCurrentDebugLocation2 instead.
	*/
    @(link_name = "LLVMSetCurrentDebugLocation")
    SetCurrentDebugLocation :: proc(Builder: BuilderRef, L: ValueRef) ---

    /**
	* Deprecated: Returning the NULL location will crash.
	* Use GetCurrentDebugLocation2 instead.
	*/
    @(link_name = "LLVMGetCurrentDebugLocation")
    GetCurrentDebugLocation :: proc(Builder: BuilderRef) -> ValueRef ---

    /* Terminators */
    @(link_name = "LLVMBuildRetVoid")
    BuildRetVoid :: proc(_: BuilderRef) -> ValueRef ---
    @(link_name = "LLVMBuildRet")
    BuildRet :: proc(_: BuilderRef, V: ValueRef) -> ValueRef ---
    @(link_name = "LLVMBuildAggregateRet")
    BuildAggregateRet :: proc(_: BuilderRef, RetVals: ^ValueRef, N: u32) -> ValueRef ---
    @(link_name = "LLVMBuildBr")
    BuildBr :: proc(_: BuilderRef, Dest: BasicBlockRef) -> ValueRef ---
    @(link_name = "LLVMBuildCondBr")
    BuildCondBr :: proc(_: BuilderRef, If: ValueRef, Then: BasicBlockRef, Else: BasicBlockRef) -> ValueRef ---
    @(link_name = "LLVMBuildSwitch")
    BuildSwitch :: proc(_: BuilderRef, V: ValueRef, Else: BasicBlockRef, NumCases: u32) -> ValueRef ---
    @(link_name = "LLVMBuildIndirectBr")
    BuildIndirectBr :: proc(B: BuilderRef, Addr: ValueRef, NumDests: u32) -> ValueRef ---
    @(link_name = "LLVMBuildCallBr")
    BuildCallBr :: proc(B: BuilderRef, Ty: TypeRef, Fn: ValueRef, DefaultDest: BasicBlockRef, IndirectDests: ^BasicBlockRef, NumIndirectDests: u32, Args: ^ValueRef, NumArgs: u32, Bundles: ^OperandBundleRef, NumBundles: u32, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildInvoke2")
    BuildInvoke2 :: proc(_: BuilderRef, Ty: TypeRef, Fn: ValueRef, Args: ^ValueRef, NumArgs: u32, Then: BasicBlockRef, Catch: BasicBlockRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildInvokeWithOperandBundles")
    BuildInvokeWithOperandBundles :: proc(_: BuilderRef, Ty: TypeRef, Fn: ValueRef, Args: ^ValueRef, NumArgs: u32, Then: BasicBlockRef, Catch: BasicBlockRef, Bundles: ^OperandBundleRef, NumBundles: u32, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildUnreachable")
    BuildUnreachable :: proc(_: BuilderRef) -> ValueRef ---

    /* Exception Handling */
    @(link_name = "LLVMBuildResume")
    BuildResume :: proc(B: BuilderRef, Exn: ValueRef) -> ValueRef ---
    @(link_name = "LLVMBuildLandingPad")
    BuildLandingPad :: proc(B: BuilderRef, Ty: TypeRef, PersFn: ValueRef, NumClauses: u32, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildCleanupRet")
    BuildCleanupRet :: proc(B: BuilderRef, CatchPad: ValueRef, BB: BasicBlockRef) -> ValueRef ---
    @(link_name = "LLVMBuildCatchRet")
    BuildCatchRet :: proc(B: BuilderRef, CatchPad: ValueRef, BB: BasicBlockRef) -> ValueRef ---
    @(link_name = "LLVMBuildCatchPad")
    BuildCatchPad :: proc(B: BuilderRef, ParentPad: ValueRef, Args: ^ValueRef, NumArgs: u32, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildCleanupPad")
    BuildCleanupPad :: proc(B: BuilderRef, ParentPad: ValueRef, Args: ^ValueRef, NumArgs: u32, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildCatchSwitch")
    BuildCatchSwitch :: proc(B: BuilderRef, ParentPad: ValueRef, UnwindBB: BasicBlockRef, NumHandlers: u32, Name: cstring) -> ValueRef ---

    /* Add a case to the switch instruction */
    @(link_name = "LLVMAddCase")
    AddCase :: proc(Switch: ValueRef, OnVal: ValueRef, Dest: BasicBlockRef) ---

    /* Add a destination to the indirectbr instruction */
    @(link_name = "LLVMAddDestination")
    AddDestination :: proc(IndirectBr: ValueRef, Dest: BasicBlockRef) ---

    /* Get the number of clauses on the landingpad instruction */
    @(link_name = "LLVMGetNumClauses")
    GetNumClauses :: proc(LandingPad: ValueRef) -> u32 ---

    /* Get the value of the clause at index Idx on the landingpad instruction */
    @(link_name = "LLVMGetClause")
    GetClause :: proc(LandingPad: ValueRef, Idx: u32) -> ValueRef ---

    /* Add a catch or filter clause to the landingpad instruction */
    @(link_name = "LLVMAddClause")
    AddClause :: proc(LandingPad: ValueRef, ClauseVal: ValueRef) ---

    /* Get the 'cleanup' flag in the landingpad instruction */
    @(link_name = "LLVMIsCleanup")
    IsCleanup :: proc(LandingPad: ValueRef) -> Bool ---

    /* Set the 'cleanup' flag in the landingpad instruction */
    @(link_name = "LLVMSetCleanup")
    SetCleanup :: proc(LandingPad: ValueRef, Val: Bool) ---

    /* Add a destination to the catchswitch instruction */
    @(link_name = "LLVMAddHandler")
    AddHandler :: proc(CatchSwitch: ValueRef, Dest: BasicBlockRef) ---

    /* Get the number of handlers on the catchswitch instruction */
    @(link_name = "LLVMGetNumHandlers")
    GetNumHandlers :: proc(CatchSwitch: ValueRef) -> u32 ---

    /**
	* Obtain the basic blocks acting as handlers for a catchswitch instruction.
	*
	* The Handlers parameter should point to a pre-allocated array of
	* LLVMBasicBlockRefs at least GetNumHandlers() large. On return, the
	* first GetNumHandlers() entries in the array will be populated
	* with BasicBlockRef instances.
	*
	* @param CatchSwitch The catchswitch instruction to operate on.
	* @param Handlers Memory address of an array to be filled with basic blocks.
	*/
    @(link_name = "LLVMGetHandlers")
    GetHandlers :: proc(CatchSwitch: ValueRef, Handlers: ^BasicBlockRef) ---

    /* Get the number of funcletpad arguments. */
    @(link_name = "LLVMGetArgOperand")
    GetArgOperand :: proc(Funclet: ValueRef, i: u32) -> ValueRef ---

    /* Set a funcletpad argument at the given index. */
    @(link_name = "LLVMSetArgOperand")
    SetArgOperand :: proc(Funclet: ValueRef, i: u32, value: ValueRef) ---

    /**
	* Get the parent catchswitch instruction of a catchpad instruction.
	*
	* This only works on llvm::CatchPadInst instructions.
	*
	* @see llvm::CatchPadInst::getCatchSwitch()
	*/
    @(link_name = "LLVMGetParentCatchSwitch")
    GetParentCatchSwitch :: proc(CatchPad: ValueRef) -> ValueRef ---

    /**
	* Set the parent catchswitch instruction of a catchpad instruction.
	*
	* This only works on llvm::CatchPadInst instructions.
	*
	* @see llvm::CatchPadInst::setCatchSwitch()
	*/
    @(link_name = "LLVMSetParentCatchSwitch")
    SetParentCatchSwitch :: proc(CatchPad: ValueRef, CatchSwitch: ValueRef) ---

    /* Arithmetic */
    @(link_name = "LLVMBuildAdd")
    BuildAdd :: proc(_: BuilderRef, LHS: ValueRef, RHS: ValueRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildNSWAdd")
    BuildNSWAdd :: proc(_: BuilderRef, LHS: ValueRef, RHS: ValueRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildNUWAdd")
    BuildNUWAdd :: proc(_: BuilderRef, LHS: ValueRef, RHS: ValueRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildFAdd")
    BuildFAdd :: proc(_: BuilderRef, LHS: ValueRef, RHS: ValueRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildSub")
    BuildSub :: proc(_: BuilderRef, LHS: ValueRef, RHS: ValueRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildNSWSub")
    BuildNSWSub :: proc(_: BuilderRef, LHS: ValueRef, RHS: ValueRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildNUWSub")
    BuildNUWSub :: proc(_: BuilderRef, LHS: ValueRef, RHS: ValueRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildFSub")
    BuildFSub :: proc(_: BuilderRef, LHS: ValueRef, RHS: ValueRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildMul")
    BuildMul :: proc(_: BuilderRef, LHS: ValueRef, RHS: ValueRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildNSWMul")
    BuildNSWMul :: proc(_: BuilderRef, LHS: ValueRef, RHS: ValueRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildNUWMul")
    BuildNUWMul :: proc(_: BuilderRef, LHS: ValueRef, RHS: ValueRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildFMul")
    BuildFMul :: proc(_: BuilderRef, LHS: ValueRef, RHS: ValueRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildUDiv")
    BuildUDiv :: proc(_: BuilderRef, LHS: ValueRef, RHS: ValueRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildExactUDiv")
    BuildExactUDiv :: proc(_: BuilderRef, LHS: ValueRef, RHS: ValueRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildSDiv")
    BuildSDiv :: proc(_: BuilderRef, LHS: ValueRef, RHS: ValueRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildExactSDiv")
    BuildExactSDiv :: proc(_: BuilderRef, LHS: ValueRef, RHS: ValueRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildFDiv")
    BuildFDiv :: proc(_: BuilderRef, LHS: ValueRef, RHS: ValueRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildURem")
    BuildURem :: proc(_: BuilderRef, LHS: ValueRef, RHS: ValueRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildSRem")
    BuildSRem :: proc(_: BuilderRef, LHS: ValueRef, RHS: ValueRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildFRem")
    BuildFRem :: proc(_: BuilderRef, LHS: ValueRef, RHS: ValueRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildShl")
    BuildShl :: proc(_: BuilderRef, LHS: ValueRef, RHS: ValueRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildLShr")
    BuildLShr :: proc(_: BuilderRef, LHS: ValueRef, RHS: ValueRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildAShr")
    BuildAShr :: proc(_: BuilderRef, LHS: ValueRef, RHS: ValueRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildAnd")
    BuildAnd :: proc(_: BuilderRef, LHS: ValueRef, RHS: ValueRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildOr")
    BuildOr :: proc(_: BuilderRef, LHS: ValueRef, RHS: ValueRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildXor")
    BuildXor :: proc(_: BuilderRef, LHS: ValueRef, RHS: ValueRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildBinOp")
    BuildBinOp :: proc(B: BuilderRef, Op: Opcode, LHS: ValueRef, RHS: ValueRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildNeg")
    BuildNeg :: proc(_: BuilderRef, V: ValueRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildNSWNeg")
    BuildNSWNeg :: proc(B: BuilderRef, V: ValueRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildNUWNeg")
    BuildNUWNeg :: proc(B: BuilderRef, V: ValueRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildFNeg")
    BuildFNeg :: proc(_: BuilderRef, V: ValueRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildNot")
    BuildNot :: proc(_: BuilderRef, V: ValueRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMGetNUW")
    GetNUW :: proc(ArithInst: ValueRef) -> Bool ---
    @(link_name = "LLVMSetNUW")
    SetNUW :: proc(ArithInst: ValueRef, HasNUW: Bool) ---
    @(link_name = "LLVMGetNSW")
    GetNSW :: proc(ArithInst: ValueRef) -> Bool ---
    @(link_name = "LLVMSetNSW")
    SetNSW :: proc(ArithInst: ValueRef, HasNSW: Bool) ---
    @(link_name = "LLVMGetExact")
    GetExact :: proc(DivOrShrInst: ValueRef) -> Bool ---
    @(link_name = "LLVMSetExact")
    SetExact :: proc(DivOrShrInst: ValueRef, IsExact: Bool) ---

    /**
	* Gets if the instruction has the non-negative flag set.
	* Only valid for zext instructions.
	*/
    @(link_name = "LLVMGetNNeg")
    GetNNeg :: proc(NonNegInst: ValueRef) -> Bool ---

    /**
	* Sets the non-negative flag for the instruction.
	* Only valid for zext instructions.
	*/
    @(link_name = "LLVMSetNNeg")
    SetNNeg :: proc(NonNegInst: ValueRef, IsNonNeg: Bool) ---

    /**
	* Get the flags for which fast-math-style optimizations are allowed for this
	* value.
	*
	* Only valid on floating point instructions.
	* @see CanValueUseFastMathFlags
	*/
    @(link_name = "LLVMGetFastMathFlags")
    GetFastMathFlags :: proc(FPMathInst: ValueRef) -> FastMathFlags ---

    /**
	* Sets the flags for which fast-math-style optimizations are allowed for this
	* value.
	*
	* Only valid on floating point instructions.
	* @see CanValueUseFastMathFlags
	*/
    @(link_name = "LLVMSetFastMathFlags")
    SetFastMathFlags :: proc(FPMathInst: ValueRef, FMF: FastMathFlags) ---

    /**
	* Check if a given value can potentially have fast math flags.
	*
	* Will return true for floating point arithmetic instructions, and for select,
	* phi, and call instructions whose type is a floating point type, or a vector
	* or array thereof. See https://llvm.org/docs/LangRef.html#fast-math-flags
	*/
    @(link_name = "LLVMCanValueUseFastMathFlags")
    CanValueUseFastMathFlags :: proc(Inst: ValueRef) -> Bool ---

    /**
	* Gets whether the instruction has the disjoint flag set.
	* Only valid for or instructions.
	*/
    @(link_name = "LLVMGetIsDisjoint")
    GetIsDisjoint :: proc(Inst: ValueRef) -> Bool ---

    /**
	* Sets the disjoint flag for the instruction.
	* Only valid for or instructions.
	*/
    @(link_name = "LLVMSetIsDisjoint")
    SetIsDisjoint :: proc(Inst: ValueRef, IsDisjoint: Bool) ---

    /* Memory */
    @(link_name = "LLVMBuildMalloc")
    BuildMalloc :: proc(_: BuilderRef, Ty: TypeRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildArrayMalloc")
    BuildArrayMalloc :: proc(_: BuilderRef, Ty: TypeRef, Val: ValueRef, Name: cstring) -> ValueRef ---

    /**
	* Creates and inserts a memset to the specified pointer and the
	* specified value.
	*
	* @see llvm::IRRBuilder::CreateMemSet()
	*/
    @(link_name = "LLVMBuildMemSet")
    BuildMemSet :: proc(B: BuilderRef, Ptr: ValueRef, Val: ValueRef, Len: ValueRef, Align: u32) -> ValueRef ---

    /**
	* Creates and inserts a memcpy between the specified pointers.
	*
	* @see llvm::IRRBuilder::CreateMemCpy()
	*/
    @(link_name = "LLVMBuildMemCpy")
    BuildMemCpy :: proc(B: BuilderRef, Dst: ValueRef, DstAlign: u32, Src: ValueRef, SrcAlign: u32, Size: ValueRef) -> ValueRef ---

    /**
	* Creates and inserts a memmove between the specified pointers.
	*
	* @see llvm::IRRBuilder::CreateMemMove()
	*/
    @(link_name = "LLVMBuildMemMove")
    BuildMemMove :: proc(B: BuilderRef, Dst: ValueRef, DstAlign: u32, Src: ValueRef, SrcAlign: u32, Size: ValueRef) -> ValueRef ---
    @(link_name = "LLVMBuildAlloca")
    BuildAlloca :: proc(_: BuilderRef, Ty: TypeRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildArrayAlloca")
    BuildArrayAlloca :: proc(_: BuilderRef, Ty: TypeRef, Val: ValueRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildFree")
    BuildFree :: proc(_: BuilderRef, PointerVal: ValueRef) -> ValueRef ---
    @(link_name = "LLVMBuildLoad2")
    BuildLoad2 :: proc(_: BuilderRef, Ty: TypeRef, PointerVal: ValueRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildStore")
    BuildStore :: proc(_: BuilderRef, Val: ValueRef, Ptr: ValueRef) -> ValueRef ---
    @(link_name = "LLVMBuildGEP2")
    BuildGEP2 :: proc(B: BuilderRef, Ty: TypeRef, Pointer: ValueRef, Indices: ^ValueRef, NumIndices: u32, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildInBoundsGEP2")
    BuildInBoundsGEP2 :: proc(B: BuilderRef, Ty: TypeRef, Pointer: ValueRef, Indices: ^ValueRef, NumIndices: u32, Name: cstring) -> ValueRef ---

    /**
	* Creates a GetElementPtr instruction. Similar to BuildGEP2, but allows
	* specifying the no-wrap flags.
	*
	* @see llvm::IRBuilder::CreateGEP()
	*/
    @(link_name = "LLVMBuildGEPWithNoWrapFlags")
    BuildGEPWithNoWrapFlags :: proc(B: BuilderRef, Ty: TypeRef, Pointer: ValueRef, Indices: ^ValueRef, NumIndices: u32, Name: cstring, NoWrapFlags: GEPNoWrapFlags) -> ValueRef ---
    @(link_name = "LLVMBuildStructGEP2")
    BuildStructGEP2 :: proc(B: BuilderRef, Ty: TypeRef, Pointer: ValueRef, Idx: u32, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildGlobalString")
    BuildGlobalString :: proc(B: BuilderRef, Str: cstring, Name: cstring) -> ValueRef ---

    /**
	* Deprecated: Use BuildGlobalString instead, which has identical behavior.
	*/
    @(link_name = "LLVMBuildGlobalStringPtr")
    BuildGlobalStringPtr :: proc(B: BuilderRef, Str: cstring, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMGetVolatile")
    GetVolatile :: proc(Inst: ValueRef) -> Bool ---
    @(link_name = "LLVMSetVolatile")
    SetVolatile :: proc(MemoryAccessInst: ValueRef, IsVolatile: Bool) ---
    @(link_name = "LLVMGetWeak")
    GetWeak :: proc(CmpXchgInst: ValueRef) -> Bool ---
    @(link_name = "LLVMSetWeak")
    SetWeak :: proc(CmpXchgInst: ValueRef, IsWeak: Bool) ---
    @(link_name = "LLVMGetOrdering")
    GetOrdering :: proc(MemoryAccessInst: ValueRef) -> AtomicOrdering ---
    @(link_name = "LLVMSetOrdering")
    SetOrdering :: proc(MemoryAccessInst: ValueRef, Ordering: AtomicOrdering) ---
    @(link_name = "LLVMGetAtomicRMWBinOp")
    GetAtomicRMWBinOp :: proc(AtomicRMWInst: ValueRef) -> AtomicRMWBinOp ---
    @(link_name = "LLVMSetAtomicRMWBinOp")
    SetAtomicRMWBinOp :: proc(AtomicRMWInst: ValueRef, BinOp: AtomicRMWBinOp) ---

    /* Casts */
    @(link_name = "LLVMBuildTrunc")
    BuildTrunc :: proc(_: BuilderRef, Val: ValueRef, DestTy: TypeRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildZExt")
    BuildZExt :: proc(_: BuilderRef, Val: ValueRef, DestTy: TypeRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildSExt")
    BuildSExt :: proc(_: BuilderRef, Val: ValueRef, DestTy: TypeRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildFPToUI")
    BuildFPToUI :: proc(_: BuilderRef, Val: ValueRef, DestTy: TypeRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildFPToSI")
    BuildFPToSI :: proc(_: BuilderRef, Val: ValueRef, DestTy: TypeRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildUIToFP")
    BuildUIToFP :: proc(_: BuilderRef, Val: ValueRef, DestTy: TypeRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildSIToFP")
    BuildSIToFP :: proc(_: BuilderRef, Val: ValueRef, DestTy: TypeRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildFPTrunc")
    BuildFPTrunc :: proc(_: BuilderRef, Val: ValueRef, DestTy: TypeRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildFPExt")
    BuildFPExt :: proc(_: BuilderRef, Val: ValueRef, DestTy: TypeRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildPtrToInt")
    BuildPtrToInt :: proc(_: BuilderRef, Val: ValueRef, DestTy: TypeRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildIntToPtr")
    BuildIntToPtr :: proc(_: BuilderRef, Val: ValueRef, DestTy: TypeRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildBitCast")
    BuildBitCast :: proc(_: BuilderRef, Val: ValueRef, DestTy: TypeRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildAddrSpaceCast")
    BuildAddrSpaceCast :: proc(_: BuilderRef, Val: ValueRef, DestTy: TypeRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildZExtOrBitCast")
    BuildZExtOrBitCast :: proc(_: BuilderRef, Val: ValueRef, DestTy: TypeRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildSExtOrBitCast")
    BuildSExtOrBitCast :: proc(_: BuilderRef, Val: ValueRef, DestTy: TypeRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildTruncOrBitCast")
    BuildTruncOrBitCast :: proc(_: BuilderRef, Val: ValueRef, DestTy: TypeRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildCast")
    BuildCast :: proc(B: BuilderRef, Op: Opcode, Val: ValueRef, DestTy: TypeRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildPointerCast")
    BuildPointerCast :: proc(_: BuilderRef, Val: ValueRef, DestTy: TypeRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildIntCast2")
    BuildIntCast2 :: proc(_: BuilderRef, Val: ValueRef, DestTy: TypeRef, IsSigned: Bool, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildFPCast")
    BuildFPCast :: proc(_: BuilderRef, Val: ValueRef, DestTy: TypeRef, Name: cstring) -> ValueRef ---

    /** Deprecated: This cast is always signed. Use BuildIntCast2 instead. */
    @(link_name = "LLVMBuildIntCast")
    BuildIntCast :: proc(_: BuilderRef, Val: ValueRef, DestTy: TypeRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMGetCastOpcode")
    GetCastOpcode :: proc(Src: ValueRef, SrcIsSigned: Bool, DestTy: TypeRef, DestIsSigned: Bool) -> Opcode ---

    /* Comparisons */
    @(link_name = "LLVMBuildICmp")
    BuildICmp :: proc(_: BuilderRef, Op: IntPredicate, LHS: ValueRef, RHS: ValueRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildFCmp")
    BuildFCmp :: proc(_: BuilderRef, Op: RealPredicate, LHS: ValueRef, RHS: ValueRef, Name: cstring) -> ValueRef ---

    /* Miscellaneous instructions */
    @(link_name = "LLVMBuildPhi")
    BuildPhi :: proc(_: BuilderRef, Ty: TypeRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildCall2")
    BuildCall2 :: proc(_: BuilderRef, _: TypeRef, Fn: ValueRef, Args: ^ValueRef, NumArgs: u32, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildCallWithOperandBundles")
    BuildCallWithOperandBundles :: proc(_: BuilderRef, _: TypeRef, Fn: ValueRef, Args: ^ValueRef, NumArgs: u32, Bundles: ^OperandBundleRef, NumBundles: u32, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildSelect")
    BuildSelect :: proc(_: BuilderRef, If: ValueRef, Then: ValueRef, Else: ValueRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildVAArg")
    BuildVAArg :: proc(_: BuilderRef, List: ValueRef, Ty: TypeRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildExtractElement")
    BuildExtractElement :: proc(_: BuilderRef, VecVal: ValueRef, Index: ValueRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildInsertElement")
    BuildInsertElement :: proc(_: BuilderRef, VecVal: ValueRef, EltVal: ValueRef, Index: ValueRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildShuffleVector")
    BuildShuffleVector :: proc(_: BuilderRef, V1: ValueRef, V2: ValueRef, Mask: ValueRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildExtractValue")
    BuildExtractValue :: proc(_: BuilderRef, AggVal: ValueRef, Index: u32, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildInsertValue")
    BuildInsertValue :: proc(_: BuilderRef, AggVal: ValueRef, EltVal: ValueRef, Index: u32, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildFreeze")
    BuildFreeze :: proc(_: BuilderRef, Val: ValueRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildIsNull")
    BuildIsNull :: proc(_: BuilderRef, Val: ValueRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildIsNotNull")
    BuildIsNotNull :: proc(_: BuilderRef, Val: ValueRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildPtrDiff2")
    BuildPtrDiff2 :: proc(_: BuilderRef, ElemTy: TypeRef, LHS: ValueRef, RHS: ValueRef, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildFence")
    BuildFence :: proc(B: BuilderRef, ordering: AtomicOrdering, singleThread: Bool, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildFenceSyncScope")
    BuildFenceSyncScope :: proc(B: BuilderRef, ordering: AtomicOrdering, SSID: u32, Name: cstring) -> ValueRef ---
    @(link_name = "LLVMBuildAtomicRMW")
    BuildAtomicRMW :: proc(B: BuilderRef, op: AtomicRMWBinOp, PTR: ValueRef, Val: ValueRef, ordering: AtomicOrdering, singleThread: Bool) -> ValueRef ---
    @(link_name = "LLVMBuildAtomicRMWSyncScope")
    BuildAtomicRMWSyncScope :: proc(B: BuilderRef, op: AtomicRMWBinOp, PTR: ValueRef, Val: ValueRef, ordering: AtomicOrdering, SSID: u32) -> ValueRef ---
    @(link_name = "LLVMBuildAtomicCmpXchg")
    BuildAtomicCmpXchg :: proc(B: BuilderRef, Ptr: ValueRef, Cmp: ValueRef, New: ValueRef, SuccessOrdering: AtomicOrdering, FailureOrdering: AtomicOrdering, SingleThread: Bool) -> ValueRef ---
    @(link_name = "LLVMBuildAtomicCmpXchgSyncScope")
    BuildAtomicCmpXchgSyncScope :: proc(B: BuilderRef, Ptr: ValueRef, Cmp: ValueRef, New: ValueRef, SuccessOrdering: AtomicOrdering, FailureOrdering: AtomicOrdering, SSID: u32) -> ValueRef ---

    /**
	* Get the number of elements in the mask of a ShuffleVector instruction.
	*/
    @(link_name = "LLVMGetNumMaskElements")
    GetNumMaskElements :: proc(ShuffleVectorInst: ValueRef) -> u32 ---

    /**
	* \returns a constant that specifies that the result of a \c ShuffleVectorInst
	* is undefined.
	*/
    @(link_name = "LLVMGetUndefMaskElem")
    GetUndefMaskElem :: proc() -> i32 ---

    /**
	* Get the mask value at position Elt in the mask of a ShuffleVector
	* instruction.
	*
	* \Returns the result of \c GetUndefMaskElem() if the mask value is
	* poison at that position.
	*/
    @(link_name = "LLVMGetMaskValue")
    GetMaskValue :: proc(ShuffleVectorInst: ValueRef, Elt: u32) -> i32 ---
    @(link_name = "LLVMIsAtomicSingleThread")
    IsAtomicSingleThread :: proc(AtomicInst: ValueRef) -> Bool ---
    @(link_name = "LLVMSetAtomicSingleThread")
    SetAtomicSingleThread :: proc(AtomicInst: ValueRef, SingleThread: Bool) ---

    /**
	* Returns whether an instruction is an atomic instruction, e.g., atomicrmw,
	* cmpxchg, fence, or loads and stores with atomic ordering.
	*/
    @(link_name = "LLVMIsAtomic")
    IsAtomic :: proc(Inst: ValueRef) -> Bool ---

    /**
	* Returns the synchronization scope ID of an atomic instruction.
	*/
    @(link_name = "LLVMGetAtomicSyncScopeID")
    GetAtomicSyncScopeID :: proc(AtomicInst: ValueRef) -> u32 ---

    /**
	* Sets the synchronization scope ID of an atomic instruction.
	*/
    @(link_name = "LLVMSetAtomicSyncScopeID")
    SetAtomicSyncScopeID :: proc(AtomicInst: ValueRef, SSID: u32) ---
    @(link_name = "LLVMGetCmpXchgSuccessOrdering")
    GetCmpXchgSuccessOrdering :: proc(CmpXchgInst: ValueRef) -> AtomicOrdering ---
    @(link_name = "LLVMSetCmpXchgSuccessOrdering")
    SetCmpXchgSuccessOrdering :: proc(CmpXchgInst: ValueRef, Ordering: AtomicOrdering) ---
    @(link_name = "LLVMGetCmpXchgFailureOrdering")
    GetCmpXchgFailureOrdering :: proc(CmpXchgInst: ValueRef) -> AtomicOrdering ---
    @(link_name = "LLVMSetCmpXchgFailureOrdering")
    SetCmpXchgFailureOrdering :: proc(CmpXchgInst: ValueRef, Ordering: AtomicOrdering) ---

    /**
	* Changes the type of M so it can be passed to FunctionPassManagers and the
	* JIT.  They take ModuleProviders for historical reasons.
	*/
    @(link_name = "LLVMCreateModuleProviderForExistingModule")
    CreateModuleProviderForExistingModule :: proc(M: ModuleRef) -> ModuleProviderRef ---

    /**
	* Destroys the module M.
	*/
    @(link_name = "LLVMDisposeModuleProvider")
    DisposeModuleProvider :: proc(M: ModuleProviderRef) ---

    /**
	* @defgroup LLVMCCoreMemoryBuffers Memory Buffers
	*
	* @{
	*/
    @(link_name = "LLVMCreateMemoryBufferWithContentsOfFile")
    CreateMemoryBufferWithContentsOfFile :: proc(Path: cstring, OutMemBuf: ^MemoryBufferRef, OutMessage: ^cstring) -> Bool ---
    @(link_name = "LLVMCreateMemoryBufferWithSTDIN")
    CreateMemoryBufferWithSTDIN :: proc(OutMemBuf: ^MemoryBufferRef, OutMessage: ^cstring) -> Bool ---
    @(link_name = "LLVMCreateMemoryBufferWithMemoryRange")
    CreateMemoryBufferWithMemoryRange :: proc(InputData: cstring, InputDataLength: i32, BufferName: cstring, RequiresNullTerminator: Bool) -> MemoryBufferRef ---
    @(link_name = "LLVMCreateMemoryBufferWithMemoryRangeCopy")
    CreateMemoryBufferWithMemoryRangeCopy :: proc(InputData: cstring, InputDataLength: i32, BufferName: cstring) -> MemoryBufferRef ---
    @(link_name = "LLVMGetBufferStart")
    GetBufferStart :: proc(MemBuf: MemoryBufferRef) -> cstring ---
    @(link_name = "LLVMGetBufferSize")
    GetBufferSize :: proc(MemBuf: MemoryBufferRef) -> i32 ---
    @(link_name = "LLVMDisposeMemoryBuffer")
    DisposeMemoryBuffer :: proc(MemBuf: MemoryBufferRef) ---

    /** Constructs a new whole-module pass pipeline. This type of pipeline is
	suitable for link-time optimization and whole-module transformations.
	@see llvm::PassManager::PassManager */
    @(link_name = "LLVMCreatePassManager")
    CreatePassManager :: proc() -> PassManagerRef ---

    /** Constructs a new function-by-function pass pipeline over the module
	provider. It does not take ownership of the module provider. This type of
	pipeline is suitable for code generation and JIT compilation tasks.
	@see llvm::FunctionPassManager::FunctionPassManager */
    @(link_name = "LLVMCreateFunctionPassManagerForModule")
    CreateFunctionPassManagerForModule :: proc(M: ModuleRef) -> PassManagerRef ---

    /** Deprecated: Use CreateFunctionPassManagerForModule instead. */
    @(link_name = "LLVMCreateFunctionPassManager")
    CreateFunctionPassManager :: proc(MP: ModuleProviderRef) -> PassManagerRef ---

    /** Initializes, executes on the provided module, and finalizes all of the
	passes scheduled in the pass manager. Returns 1 if any of the passes
	modified the module, 0 otherwise.
	@see llvm::PassManager::run(Module&) */
    @(link_name = "LLVMRunPassManager")
    RunPassManager :: proc(PM: PassManagerRef, M: ModuleRef) -> Bool ---

    /** Initializes all of the function passes scheduled in the function pass
	manager. Returns 1 if any of the passes modified the module, 0 otherwise.
	@see llvm::FunctionPassManager::doInitialization */
    @(link_name = "LLVMInitializeFunctionPassManager")
    InitializeFunctionPassManager :: proc(FPM: PassManagerRef) -> Bool ---

    /** Executes all of the function passes scheduled in the function pass manager
	on the provided function. Returns 1 if any of the passes modified the
	function, false otherwise.
	@see llvm::FunctionPassManager::run(Function&) */
    @(link_name = "LLVMRunFunctionPassManager")
    RunFunctionPassManager :: proc(FPM: PassManagerRef, F: ValueRef) -> Bool ---

    /** Finalizes all of the function passes scheduled in the function pass
	manager. Returns 1 if any of the passes modified the module, 0 otherwise.
	@see llvm::FunctionPassManager::doFinalization */
    @(link_name = "LLVMFinalizeFunctionPassManager")
    FinalizeFunctionPassManager :: proc(FPM: PassManagerRef) -> Bool ---

    /** Frees the memory of a pass pipeline. For function pipelines, does not free
	the module provider.
	@see llvm::PassManagerBase::~PassManagerBase. */
    @(link_name = "LLVMDisposePassManager")
    DisposePassManager :: proc(PM: PassManagerRef) ---

    /** Deprecated: Multi-threading can only be enabled/disabled with the compile
	time define LLVM_ENABLE_THREADS.  This function always returns
	IsMultithreaded(). */
    @(link_name = "LLVMStartMultithreaded")
    StartMultithreaded :: proc() -> Bool ---

    /** Deprecated: Multi-threading can only be enabled/disabled with the compile
	time define LLVM_ENABLE_THREADS. */
    @(link_name = "LLVMStopMultithreaded")
    StopMultithreaded :: proc() ---

    /** Check whether LLVM is executing in thread-safe mode or not.
	@see llvm::llvm_is_multithreaded */
    @(link_name = "LLVMIsMultithreaded")
    IsMultithreaded :: proc() -> Bool ---
}
