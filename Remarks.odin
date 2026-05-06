/*===-- llvm-c/Remarks.h - Remarks Public C Interface -------------*- C -*-===*\
|*                                                                            *|
|* Part of the LLVM Project, under the Apache License v2.0 with LLVM          *|
|* Exceptions.                                                                *|
|* See https://llvm.org/LICENSE.txt for license information.                  *|
|* SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception                    *|
|*                                                                            *|
|*===----------------------------------------------------------------------===*|
|*                                                                            *|
|* This header provides a public interface to a remark diagnostics library.   *|
|* LLVM provides an implementation of this interface.                         *|
|*                                                                            *|
\*===----------------------------------------------------------------------===*/
package llvm


when ODIN_OS == .Windows {
    foreign import lib {"system:LLVM.lib", "system:LTO.lib"}
} else {
    foreign import lib {"system:LLVM", "system:LTO"}
}


/**
* @defgroup LLVMCREMARKS Remarks
* @ingroup LLVMC
*
* @{
*/

// 0 -> 1: Bitstream remarks support.
REMARKS_API_VERSION :: 1

/**
* The type of the emitted remark.
*/
RemarkType :: enum u32 {
    Unknown           = 0,
    Passed            = 1,
    Missed            = 2,
    Analysis          = 3,
    AnalysisFPCommute = 4,
    AnalysisAliasing  = 5,
    Failure           = 6,
}

/**
* String containing a buffer and a length. The buffer is not guaranteed to be
* zero-terminated.
*
* \since REMARKS_API_VERSION=0
*/
RemarkStringRef :: ^RemarkOpaqueString
RemarkOpaqueString :: struct {}

@(default_calling_convention = "c")
foreign lib {
    /**
	* Returns the buffer holding the string.
	*
	* \since REMARKS_API_VERSION=0
	*/
    @(link_name = "LLVMRemarkStringGetData")
    RemarkStringGetData :: proc(String: RemarkStringRef) -> cstring ---

    /**
	* Returns the size of the string.
	*
	* \since REMARKS_API_VERSION=0
	*/
    @(link_name = "LLVMRemarkStringGetLen")
    RemarkStringGetLen :: proc(String: RemarkStringRef) -> u32 ---
}

RemarkOpaqueDebugLoc :: struct {}

/**
* DebugLoc containing File, Line and Column.
*
* \since REMARKS_API_VERSION=0
*/
RemarkDebugLocRef :: ^RemarkOpaqueDebugLoc

@(default_calling_convention = "c")
foreign lib {
    /**
	* Return the path to the source file for a debug location.
	*
	* \since REMARKS_API_VERSION=0
	*/
    @(link_name = "LLVMRemarkDebugLocGetSourceFilePath")
    RemarkDebugLocGetSourceFilePath :: proc(DL: RemarkDebugLocRef) -> RemarkStringRef ---

    /**
	* Return the line in the source file for a debug location.
	*
	* \since REMARKS_API_VERSION=0
	*/
    @(link_name = "LLVMRemarkDebugLocGetSourceLine")
    RemarkDebugLocGetSourceLine :: proc(DL: RemarkDebugLocRef) -> u32 ---

    /**
	* Return the column in the source file for a debug location.
	*
	* \since REMARKS_API_VERSION=0
	*/
    @(link_name = "LLVMRemarkDebugLocGetSourceColumn")
    RemarkDebugLocGetSourceColumn :: proc(DL: RemarkDebugLocRef) -> u32 ---
}

/**
* Element of the "Args" list. The key might give more information about what
* the semantics of the value are, e.g. "Callee" will tell you that the value
* is a symbol that names a function.
*
* \since REMARKS_API_VERSION=0
*/
RemarkArgRef :: ^RemarkOpaqueArg
RemarkOpaqueArg :: struct {}

@(default_calling_convention = "c")
foreign lib {
    /**
	* Returns the key of an argument. The key defines what the value is, and the
	* same key can appear multiple times in the list of arguments.
	*
	* \since REMARKS_API_VERSION=0
	*/
    @(link_name = "LLVMRemarkArgGetKey")
    RemarkArgGetKey :: proc(Arg: RemarkArgRef) -> RemarkStringRef ---

    /**
	* Returns the value of an argument. This is a string that can contain newlines.
	*
	* \since REMARKS_API_VERSION=0
	*/
    @(link_name = "LLVMRemarkArgGetValue")
    RemarkArgGetValue :: proc(Arg: RemarkArgRef) -> RemarkStringRef ---

    /**
	* Returns the debug location that is attached to the value of this argument.
	*
	* If there is no debug location, the return value will be `NULL`.
	*
	* \since REMARKS_API_VERSION=0
	*/
    @(link_name = "LLVMRemarkArgGetDebugLoc")
    RemarkArgGetDebugLoc :: proc(Arg: RemarkArgRef) -> RemarkDebugLocRef ---
}

RemarkOpaqueEntry :: struct {}

/**
* A remark emitted by the compiler.
*
* \since REMARKS_API_VERSION=0
*/
RemarkEntryRef :: ^RemarkOpaqueEntry

@(default_calling_convention = "c")
foreign lib {
    /**
	* Free the resources used by the remark entry.
	*
	* \since REMARKS_API_VERSION=0
	*/
    @(link_name = "LLVMRemarkEntryDispose")
    RemarkEntryDispose :: proc(Remark: RemarkEntryRef) ---

    /**
	* The type of the remark. For example, it can allow users to only keep the
	* missed optimizations from the compiler.
	*
	* \since REMARKS_API_VERSION=0
	*/
    @(link_name = "LLVMRemarkEntryGetType")
    RemarkEntryGetType :: proc(Remark: RemarkEntryRef) -> RemarkType ---

    /**
	* Get the name of the pass that emitted this remark.
	*
	* \since REMARKS_API_VERSION=0
	*/
    @(link_name = "LLVMRemarkEntryGetPassName")
    RemarkEntryGetPassName :: proc(Remark: RemarkEntryRef) -> RemarkStringRef ---

    /**
	* Get an identifier of the remark.
	*
	* \since REMARKS_API_VERSION=0
	*/
    @(link_name = "LLVMRemarkEntryGetRemarkName")
    RemarkEntryGetRemarkName :: proc(Remark: RemarkEntryRef) -> RemarkStringRef ---

    /**
	* Get the name of the function being processed when the remark was emitted.
	*
	* \since REMARKS_API_VERSION=0
	*/
    @(link_name = "LLVMRemarkEntryGetFunctionName")
    RemarkEntryGetFunctionName :: proc(Remark: RemarkEntryRef) -> RemarkStringRef ---

    /**
	* Returns the debug location that is attached to this remark.
	*
	* If there is no debug location, the return value will be `NULL`.
	*
	* \since REMARKS_API_VERSION=0
	*/
    @(link_name = "LLVMRemarkEntryGetDebugLoc")
    RemarkEntryGetDebugLoc :: proc(Remark: RemarkEntryRef) -> RemarkDebugLocRef ---

    /**
	* Return the hotness of the remark.
	*
	* A hotness of `0` means this value is not set.
	*
	* \since REMARKS_API_VERSION=0
	*/
    @(link_name = "LLVMRemarkEntryGetHotness")
    RemarkEntryGetHotness :: proc(Remark: RemarkEntryRef) -> u64 ---

    /**
	* The number of arguments the remark holds.
	*
	* \since REMARKS_API_VERSION=0
	*/
    @(link_name = "LLVMRemarkEntryGetNumArgs")
    RemarkEntryGetNumArgs :: proc(Remark: RemarkEntryRef) -> u32 ---

    /**
	* Get a new iterator to iterate over a remark's argument.
	*
	* If there are no arguments in \p Remark, the return value will be `NULL`.
	*
	* The lifetime of the returned value is bound to the lifetime of \p Remark.
	*
	* \since REMARKS_API_VERSION=0
	*/
    @(link_name = "LLVMRemarkEntryGetFirstArg")
    RemarkEntryGetFirstArg :: proc(Remark: RemarkEntryRef) -> RemarkArgRef ---

    /**
	* Get the next argument in \p Remark from the position of \p It.
	*
	* Returns `NULL` if there are no more arguments available.
	*
	* The lifetime of the returned value is bound to the lifetime of \p Remark.
	*
	* \since REMARKS_API_VERSION=0
	*/
    @(link_name = "LLVMRemarkEntryGetNextArg")
    RemarkEntryGetNextArg :: proc(It: RemarkArgRef, Remark: RemarkEntryRef) -> RemarkArgRef ---
}

RemarkOpaqueParser :: struct {}
RemarkParserRef :: ^RemarkOpaqueParser

@(default_calling_convention = "c")
foreign lib {
    /**
	* Creates a remark parser that can be used to parse the buffer located in \p
	* Buf of size \p Size bytes.
	*
	* \p Buf cannot be `NULL`.
	*
	* This function should be paired with RemarkParserDispose() to avoid
	* leaking resources.
	*
	* \since REMARKS_API_VERSION=0
	*/
    @(link_name = "LLVMRemarkParserCreateYAML")
    RemarkParserCreateYAML :: proc(Buf: rawptr, Size: u64) -> RemarkParserRef ---

    /**
	* Creates a remark parser that can be used to parse the buffer located in \p
	* Buf of size \p Size bytes.
	*
	* \p Buf cannot be `NULL`.
	*
	* This function should be paired with RemarkParserDispose() to avoid
	* leaking resources.
	*
	* \since REMARKS_API_VERSION=1
	*/
    @(link_name = "LLVMRemarkParserCreateBitstream")
    RemarkParserCreateBitstream :: proc(Buf: rawptr, Size: u64) -> RemarkParserRef ---

    /**
	* Returns the next remark in the file.
	*
	* The value pointed to by the return value needs to be disposed using a call to
	* RemarkEntryDispose().
	*
	* All the entries in the returned value that are of RemarkStringRef type
	* will become invalidated once a call to RemarkParserDispose is made.
	*
	* If the parser reaches the end of the buffer, the return value will be `NULL`.
	*
	* In the case of an error, the return value will be `NULL`, and:
	*
	* 1) RemarkParserHasError() will return `1`.
	*
	* 2) RemarkParserGetErrorMessage() will return a descriptive error
	*    message.
	*
	* An error may occur if:
	*
	* 1) An argument is invalid.
	*
	* 2) There is a parsing error. This can occur on things like malformed YAML.
	*
	* 3) There is a Remark semantic error. This can occur on well-formed files with
	*    missing or extra fields.
	*
	* Here is a quick example of the usage:
	*
	* ```
	* RemarkParserRef Parser = RemarkParserCreateYAML(Buf, Size);
	* RemarkEntryRef Remark = NULL;
	* while ((Remark = RemarkParserGetNext(Parser))) {
	*    // use Remark
	*    RemarkEntryDispose(Remark); // Release memory.
	* }
	* bool HasError = RemarkParserHasError(Parser);
	* RemarkParserDispose(Parser);
	* ```
	*
	* \since REMARKS_API_VERSION=0
	*/
    @(link_name = "LLVMRemarkParserGetNext")
    RemarkParserGetNext :: proc(Parser: RemarkParserRef) -> RemarkEntryRef ---

    /**
	* Returns `1` if the parser encountered an error while parsing the buffer.
	*
	* \since REMARKS_API_VERSION=0
	*/
    @(link_name = "LLVMRemarkParserHasError")
    RemarkParserHasError :: proc(Parser: RemarkParserRef) -> Bool ---

    /**
	* Returns a null-terminated string containing an error message.
	*
	* In case of no error, the result is `NULL`.
	*
	* The memory of the string is bound to the lifetime of \p Parser. If
	* RemarkParserDispose() is called, the memory of the string will be
	* released.
	*
	* \since REMARKS_API_VERSION=0
	*/
    @(link_name = "LLVMRemarkParserGetErrorMessage")
    RemarkParserGetErrorMessage :: proc(Parser: RemarkParserRef) -> cstring ---

    /**
	* Releases all the resources used by \p Parser.
	*
	* \since REMARKS_API_VERSION=0
	*/
    @(link_name = "LLVMRemarkParserDispose")
    RemarkParserDispose :: proc(Parser: RemarkParserRef) ---

    /**
	* Returns the version of the remarks library.
	*
	* \since REMARKS_API_VERSION=0
	*/
    @(link_name = "LLVMRemarkVersion")
    RemarkVersion :: proc() -> u32 ---
}
