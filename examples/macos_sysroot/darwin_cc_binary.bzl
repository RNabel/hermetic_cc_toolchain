"""Wrapper for cc_binary that handles macOS framework linking with Zig."""

def darwin_cc_binary(name, linkopts = [], **kwargs):
    """cc_binary wrapper that converts -framework flags to .tbd paths for Zig.
    
    This works around Zig's limitation with framework search paths in
    cross-compilation mode.
    
    Args:
        name: Name of the cc_binary target
        linkopts: Linker options (will process -framework flags)
        **kwargs: Other cc_binary arguments
    """
    processed_linkopts = []
    skip_next = False
    
    for i, opt in enumerate(linkopts):
        if skip_next:
            skip_next = False
            continue
            
        if opt == "-framework" and i + 1 < len(linkopts):
            # Convert -framework X to direct .tbd path
            framework_name = linkopts[i + 1]
            tbd_path = "external/+_repo_rules+macos_sdk/System/Library/Frameworks/{}.framework/{}.tbd".format(
                framework_name, framework_name
            )
            processed_linkopts.append(tbd_path)
            skip_next = True  # Skip the framework name
        else:
            processed_linkopts.append(opt)
    
    native.cc_binary(
        name = name,
        linkopts = processed_linkopts,
        **kwargs
    )