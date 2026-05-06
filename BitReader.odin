/*===-- llvm-c/BitReader.h - BitReader Library C Interface ------*- C++ -*-===*\
|*                                                                            *|
|* Part of the LLVM Project, under the Apache License v2.0 with LLVM          *|
|* Exceptions.                                                                *|
|* See https://llvm.org/LICENSE.txt for license information.                  *|
|* SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception                    *|
|*                                                                            *|
|*===----------------------------------------------------------------------===*|
|*                                                                            *|
|* This header declares the C interface to libLLVMBitReader.a, which          *|
|* implements input of the LLVM bitcode format.                               *|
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


@(default_calling_convention = "c")
foreign lib {
    /* Builds a module from the bitcode in the specified memory buffer, returning a
	reference to the module via the OutModule parameter. Returns 0 on success.
	Optionally returns a human-readable error message via OutMessage.
	
	This is deprecated. Use ParseBitcode2. */
    @(link_name = "LLVMParseBitcode")
    ParseBitcode :: proc(MemBuf: MemoryBufferRef, OutModule: ^ModuleRef, OutMessage: ^cstring) -> Bool ---

    /* Builds a module from the bitcode in the specified memory buffer, returning a
	reference to the module via the OutModule parameter. Returns 0 on success. */
    @(link_name = "LLVMParseBitcode2")
    ParseBitcode2 :: proc(MemBuf: MemoryBufferRef, OutModule: ^ModuleRef) -> Bool ---

    /* This is deprecated. Use ParseBitcodeInContext2. */
    @(link_name = "LLVMParseBitcodeInContext")
    ParseBitcodeInContext :: proc(ContextRef: ContextRef, MemBuf: MemoryBufferRef, OutModule: ^ModuleRef, OutMessage: ^cstring) -> Bool ---
    @(link_name = "LLVMParseBitcodeInContext2")
    ParseBitcodeInContext2 :: proc(ContextRef: ContextRef, MemBuf: MemoryBufferRef, OutModule: ^ModuleRef) -> Bool ---

    /** Reads a module from the specified path, returning via the OutMP parameter
	a module provider which performs lazy deserialization. Returns 0 on success.
	Optionally returns a human-readable error message via OutMessage.
	This is deprecated. Use GetBitcodeModuleInContext2. */
    @(link_name = "LLVMGetBitcodeModuleInContext")
    GetBitcodeModuleInContext :: proc(ContextRef: ContextRef, MemBuf: MemoryBufferRef, OutM: ^ModuleRef, OutMessage: ^cstring) -> Bool ---

    /** Reads a module from the given memory buffer, returning via the OutMP
	* parameter a module provider which performs lazy deserialization.
	*
	* Returns 0 on success.
	*
	* Takes ownership of \p MemBuf if (and only if) the module was read
	* successfully. */
    @(link_name = "LLVMGetBitcodeModuleInContext2")
    GetBitcodeModuleInContext2 :: proc(ContextRef: ContextRef, MemBuf: MemoryBufferRef, OutM: ^ModuleRef) -> Bool ---

    /* This is deprecated. Use GetBitcodeModule2. */
    @(link_name = "LLVMGetBitcodeModule")
    GetBitcodeModule :: proc(MemBuf: MemoryBufferRef, OutM: ^ModuleRef, OutMessage: ^cstring) -> Bool ---
    @(link_name = "LLVMGetBitcodeModule2")
    GetBitcodeModule2 :: proc(MemBuf: MemoryBufferRef, OutM: ^ModuleRef) -> Bool ---
}
