/*===-- llvm-c/ErrorHandling.h - Error Handling C Interface -------*- C -*-===*\
|*                                                                            *|
|* Part of the LLVM Project, under the Apache License v2.0 with LLVM          *|
|* Exceptions.                                                                *|
|* See https://llvm.org/LICENSE.txt for license information.                  *|
|* SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception                    *|
|*                                                                            *|
|*===----------------------------------------------------------------------===*|
|*                                                                            *|
|* This file defines the C interface to LLVM's error handling mechanism.      *|
|*                                                                            *|
\*===----------------------------------------------------------------------===*/
package llvm


when ODIN_OS == .Windows {
    foreign import lib {"system:LLVM.lib", "system:LTO.lib"}
} else {
    foreign import lib {"system:LLVM", "system:LTO"}
}


/**
* @addtogroup LLVMCError
*
* @{
*/
FatalErrorHandler :: proc "c" (Reason: cstring)

@(default_calling_convention = "c")
foreign lib {
    /**
	* Install a fatal error handler. By default, if LLVM detects a fatal error, it
	* will call exit(1). This may not be appropriate in many contexts. For example,
	* doing exit(1) will bypass many crash reporting/tracing system tools. This
	* function allows you to install a callback that will be invoked prior to the
	* call to exit(1).
	*/
    @(link_name = "LLVMInstallFatalErrorHandler")
    InstallFatalErrorHandler :: proc(Handler: FatalErrorHandler) ---

    /**
	* Reset the fatal error handler. This resets LLVM's fatal error handling
	* behavior to the default.
	*/
    @(link_name = "LLVMResetFatalErrorHandler")
    ResetFatalErrorHandler :: proc() ---

    /**
	* Enable LLVM's built-in stack trace code. This intercepts the OS's crash
	* signals and prints which component of LLVM you were in at the time if the
	* crash.
	*/
    @(link_name = "LLVMEnablePrettyStackTrace")
    EnablePrettyStackTrace :: proc() ---
}
