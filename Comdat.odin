/*===-- llvm-c/Comdat.h - Module Comdat C Interface -------------*- C++ -*-===*\
|*                                                                            *|
|* Part of the LLVM Project, under the Apache License v2.0 with LLVM          *|
|* Exceptions.                                                                *|
|* See https://llvm.org/LICENSE.txt for license information.                  *|
|* SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception                    *|
|*                                                                            *|
|*===----------------------------------------------------------------------===*|
|*                                                                            *|
|* This file defines the C interface to COMDAT.                               *|
|*                                                                            *|
\*===----------------------------------------------------------------------===*/
package llvm


when ODIN_OS == .Windows {
    foreign import lib {"system:LLVM.lib", "system:LTO.lib"}
} else {
    foreign import lib {"system:LLVM", "system:LTO"}
}


/**
* @defgroup LLVMCCoreComdat Comdats
* @ingroup LLVMCCore
*
* @{
*/
ComdatSelectionKind :: enum u32 {
    AnyComdatSelectionKind           = 0, ///< The linker may choose any COMDAT.
    ExactMatchComdatSelectionKind    = 1, ///< The data referenced by the COMDAT must

    ///< be the same.
    LargestComdatSelectionKind       = 2, ///< The linker will choose the largest

    ///< COMDAT.
    NoDeduplicateComdatSelectionKind = 3, ///< No deduplication is performed.
    SameSizeComdatSelectionKind      = 4, ///< The data referenced by the COMDAT must be
}

@(default_calling_convention = "c")
foreign lib {
    /**
	* Return the Comdat in the module with the specified name. It is created
	* if it didn't already exist.
	*
	* @see llvm::Module::getOrInsertComdat()
	*/
    @(link_name = "LLVMGetOrInsertComdat")
    GetOrInsertComdat :: proc(M: ModuleRef, Name: cstring) -> ComdatRef ---

    /**
	* Get the Comdat assigned to the given global object.
	*
	* @see llvm::GlobalObject::getComdat()
	*/
    @(link_name = "LLVMGetComdat")
    GetComdat :: proc(V: ValueRef) -> ComdatRef ---

    /**
	* Assign the Comdat to the given global object.
	*
	* @see llvm::GlobalObject::setComdat()
	*/
    @(link_name = "LLVMSetComdat")
    SetComdat :: proc(V: ValueRef, C: ComdatRef) ---

    /*
	* Get the conflict resolution selection kind for the Comdat.
	*
	* @see llvm::Comdat::getSelectionKind()
	*/
    @(link_name = "LLVMGetComdatSelectionKind")
    GetComdatSelectionKind :: proc(C: ComdatRef) -> ComdatSelectionKind ---

    /*
	* Set the conflict resolution selection kind for the Comdat.
	*
	* @see llvm::Comdat::setSelectionKind()
	*/
    @(link_name = "LLVMSetComdatSelectionKind")
    SetComdatSelectionKind :: proc(C: ComdatRef, Kind: ComdatSelectionKind) ---
}
