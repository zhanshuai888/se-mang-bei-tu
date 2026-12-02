# -*- coding: utf-8 -*-
"""Generate SeMangBeiTu.xcodeproj/project.pbxproj for the 色弱背图 iOS app.
No code signing; the GitHub Actions workflow builds with CODE_SIGNING_ALLOWED=NO.
"""
import hashlib, os

ROOT = os.path.dirname(os.path.abspath(__file__))
APP_DIR = os.path.join(ROOT, 'SeMangBeiTu')
PROJ_DIR = os.path.join(ROOT, 'SeMangBeiTu.xcodeproj')

def uid(seed):
    """Deterministic 24-char hex ID from a seed string."""
    return hashlib.sha1(seed.encode()).hexdigest()[:24].upper()

swift_files = [
    'SeMangBeiTuApp.swift',
    'ContentView.swift',
    'PlateData.swift',
    'StudyView.swift',
    'QuizView.swift',
    'CheatSheetView.swift',
    'AnimalView.swift',
]
image_files = ['ishihara-38-test-plates-%d.png' % n for n in range(1, 39)]
image_files += ['answer-%d.png' % n for n in range(1, 39)]
image_files += ['animal-%d.png' % n for n in range(1, 11)]
image_files += ['animal-answer-%d.png' % n for n in range(1, 11)]

# --- IDs ---
proj_id = uid('project')
target_id = uid('target:SeMangBeiTu')
product_id = uid('product:SeMangBeiTu.app')
group_main = uid('group:main')
group_app = uid('group:SeMangBeiTu')
group_products = uid('group:Products')
group_assets = uid('group:Assets.xcassets')
build_src = uid('buildphase:sources')
build_res = uid('buildphase:resources')
build_fw = uid('buildphase:frameworks')
cfglist_proj = uid('cfglist:project')
cfglist_target = uid('cfglist:target')
cfg_proj_debug = uid('cfg:project:Debug')
cfg_proj_release = uid('cfg:project:Release')
cfg_tgt_debug = uid('cfg:target:Debug')
cfg_tgt_release = uid('cfg:target:Release')

file_refs = {}   # filename -> (ref id, buildfile id)
for f in swift_files + image_files + ['Assets.xcassets']:
    file_refs[f] = (uid('fileref:' + f), uid('buildfile:' + f))

def fileref_line(fname):
    ref, _ = file_refs[fname]
    if fname.endswith('.swift'):
        ltype = 'sourcecode.swift'
    elif fname.endswith('.png'):
        ltype = 'image.png'
    else:
        ltype = 'folder.assetcatalog'
    return '\t\t%s /* %s */ = {isa = PBXFileReference; lastKnownFileType = %s; path = %s; sourceTree = "<group>"; };' % (ref, fname, ltype, fname)

def buildfile_line(fname):
    ref, bf = file_refs[fname]
    return '\t\t%s /* %s in %s */ = {isa = PBXBuildFile; fileRef = %s /* %s */; };' % (
        bf, fname, 'Sources' if fname.endswith('.swift') else 'Resources', ref, fname)

lines = []
lines.append('// !$*UTF8*$!')
lines.append('{')
lines.append('\tarchiveVersion = 1;')
lines.append('\tclasses = {')
lines.append('\t};')
lines.append('\tobjectVersion = 56;')
lines.append('\tobjects = {')

# PBXBuildFile
lines.append('')
lines.append('/* Begin PBXBuildFile section */')
for f in swift_files + image_files + ['Assets.xcassets']:
    lines.append(buildfile_line(f))
lines.append('/* End PBXBuildFile section */')

# PBXFileReference
lines.append('')
lines.append('/* Begin PBXFileReference section */')
lines.append('\t\t%s /* SeMangBeiTu.app */ = {isa = PBXFileReference; explicitFileType = wrapper.application; includeInIndex = 0; path = SeMangBeiTu.app; sourceTree = BUILT_PRODUCTS_DIR; };' % product_id)
for f in swift_files + image_files + ['Assets.xcassets']:
    lines.append(fileref_line(f))
lines.append('/* End PBXFileReference section */')

# PBXFrameworksBuildPhase
lines.append('')
lines.append('/* Begin PBXFrameworksBuildPhase section */')
lines.append('\t\t%s /* Frameworks */ = {' % build_fw)
lines.append('\t\t\tisa = PBXFrameworksBuildPhase;')
lines.append('\t\t\tbuildActionMask = 2147483647;')
lines.append('\t\t\tfiles = (')
lines.append('\t\t\t);')
lines.append('\t\t\trunOnlyForDeploymentPostprocessing = 0;')
lines.append('\t\t};')
lines.append('/* End PBXFrameworksBuildPhase section */')

# PBXGroup
lines.append('')
lines.append('/* Begin PBXGroup section */')
lines.append('\t\t%s = {' % group_main)
lines.append('\t\t\tisa = PBXGroup;')
lines.append('\t\t\tchildren = (')
lines.append('\t\t\t\t%s /* SeMangBeiTu */,' % group_app)
lines.append('\t\t\t\t%s /* Products */,' % group_products)
lines.append('\t\t\t);')
lines.append('\t\t\tsourceTree = "<group>";')
lines.append('\t\t};')
children_app = []
for f in swift_files + image_files + ['Assets.xcassets']:
    children_app.append('\t\t\t\t%s /* %s */,' % (file_refs[f][0], f))
lines.append('\t\t%s /* SeMangBeiTu */ = {' % group_app)
lines.append('\t\t\tisa = PBXGroup;')
lines.append('\t\t\tchildren = (')
lines.extend(children_app)
lines.append('\t\t\t);')
lines.append('\t\t\tpath = SeMangBeiTu;')
lines.append('\t\t\tsourceTree = "<group>";')
lines.append('\t\t};')
lines.append('\t\t%s /* Products */ = {' % group_products)
lines.append('\t\t\tisa = PBXGroup;')
lines.append('\t\t\tchildren = (')
lines.append('\t\t\t\t%s /* SeMangBeiTu.app */,' % product_id)
lines.append('\t\t\t);')
lines.append('\t\t\tname = Products;')
lines.append('\t\t\tsourceTree = "<group>";')
lines.append('\t\t};')
lines.append('/* End PBXGroup section */')

# PBXNativeTarget
lines.append('')
lines.append('/* Begin PBXNativeTarget section */')
lines.append('\t\t%s /* SeMangBeiTu */ = {' % target_id)
lines.append('\t\t\tisa = PBXNativeTarget;')
lines.append('\t\t\tbuildConfigurationList = %s /* Build configuration list for PBXNativeTarget "SeMangBeiTu" */;' % cfglist_target)
lines.append('\t\t\tbuildPhases = (')
lines.append('\t\t\t\t%s /* Sources */,' % build_src)
lines.append('\t\t\t\t%s /* Frameworks */,' % build_fw)
lines.append('\t\t\t\t%s /* Resources */,' % build_res)
lines.append('\t\t\t);')
lines.append('\t\t\tbuildRules = (')
lines.append('\t\t\t);')
lines.append('\t\t\tdependencies = (')
lines.append('\t\t\t);')
lines.append('\t\t\tname = SeMangBeiTu;')
lines.append('\t\t\tproductName = SeMangBeiTu;')
lines.append('\t\t\tproductReference = %s /* SeMangBeiTu.app */;' % product_id)
lines.append('\t\t\tproductType = "com.apple.product-type.application";')
lines.append('\t\t};')
lines.append('/* End PBXNativeTarget section */')

# PBXProject
lines.append('')
lines.append('/* Begin PBXProject section */')
lines.append('\t\t%s /* Project object */ = {' % proj_id)
lines.append('\t\t\tisa = PBXProject;')
lines.append('\t\t\tattributes = {')
lines.append('\t\t\t\tBuildIndependentTargetsInParallel = 1;')
lines.append('\t\t\t\tLastSwiftUpdateCheck = 1500;')
lines.append('\t\t\t\tLastUpgradeCheck = 1500;')
lines.append('\t\t\t\tTargetAttributes = {')
lines.append('\t\t\t\t\t%s = {' % target_id)
lines.append('\t\t\t\t\t\tCreatedOnToolsVersion = 15.0;')
lines.append('\t\t\t\t\t};')
lines.append('\t\t\t\t};')
lines.append('\t\t\t};')
lines.append('\t\t\tbuildConfigurationList = %s /* Build configuration list for PBXProject "SeMangBeiTu" */;' % cfglist_proj)
lines.append('\t\t\tcompatibilityVersion = "Xcode 14.0";')
lines.append('\t\t\tdevelopmentRegion = en;')
lines.append('\t\t\thasScannedForEncodings = 0;')
lines.append('\t\t\tknownRegions = (')
lines.append('\t\t\t\ten,')
lines.append('\t\t\t\tBase,')
lines.append('\t\t\t);')
lines.append('\t\t\tmainGroup = %s;' % group_main)
lines.append('\t\t\tproductRefGroup = %s /* Products */;' % group_products)
lines.append('\t\t\tprojectDirPath = "";')
lines.append('\t\t\tprojectRoot = "";')
lines.append('\t\t\ttargets = (')
lines.append('\t\t\t\t%s /* SeMangBeiTu */,' % target_id)
lines.append('\t\t\t);')
lines.append('\t\t};')
lines.append('/* End PBXProject section */')

# PBXResourcesBuildPhase
lines.append('')
lines.append('/* Begin PBXResourcesBuildPhase section */')
lines.append('\t\t%s /* Resources */ = {' % build_res)
lines.append('\t\t\tisa = PBXResourcesBuildPhase;')
lines.append('\t\t\tbuildActionMask = 2147483647;')
lines.append('\t\t\tfiles = (')
for f in image_files + ['Assets.xcassets']:
    lines.append('\t\t\t\t%s /* %s in Resources */,' % (file_refs[f][1], f))
lines.append('\t\t\t);')
lines.append('\t\t\trunOnlyForDeploymentPostprocessing = 0;')
lines.append('\t\t};')
lines.append('/* End PBXResourcesBuildPhase section */')

# PBXSourcesBuildPhase
lines.append('')
lines.append('/* Begin PBXSourcesBuildPhase section */')
lines.append('\t\t%s /* Sources */ = {' % build_src)
lines.append('\t\t\tisa = PBXSourcesBuildPhase;')
lines.append('\t\t\tbuildActionMask = 2147483647;')
lines.append('\t\t\tfiles = (')
for f in swift_files:
    lines.append('\t\t\t\t%s /* %s in Sources */,' % (file_refs[f][1], f))
lines.append('\t\t\t);')
lines.append('\t\t\trunOnlyForDeploymentPostprocessing = 0;')
lines.append('\t\t};')
lines.append('/* End PBXSourcesBuildPhase section */')

# XCBuildConfiguration
lines.append('')
lines.append('/* Begin XCBuildConfiguration section */')
def xcconfig(cid, name, settings):
    out = []
    out.append('\t\t%s /* %s */ = {' % (cid, name))
    out.append('\t\t\tisa = XCBuildConfiguration;')
    out.append('\t\t\tbuildSettings = {')
    for k, v in settings.items():
        out.append('\t\t\t\t%s = %s;' % (k, v))
    out.append('\t\t\t};')
    out.append('\t\t\tname = %s;' % name)
    out.append('\t\t};')
    return out

proj_common = {
    'ALWAYS_SEARCH_USER_PATHS': 'NO',
    'CLANG_ANALYZER_NONNULL': 'YES',
    'CLANG_ANALYZER_NUMBER_OBJECT_CONVERSION': 'YES_AGGRESSIVE',
    'CLANG_CXX_LANGUAGE_STANDARD': '"gnu++20"',
    'CLANG_ENABLE_MODULES': 'YES',
    'CLANG_ENABLE_OBJC_ARC': 'YES',
    'CLANG_ENABLE_OBJC_WEAK': 'YES',
    'CLANG_WARN_BLOCK_CAPTURE_AUTORELEASING': 'YES',
    'CLANG_WARN_BOOL_CONVERSION': 'YES',
    'CLANG_WARN_COMMA': 'YES',
    'CLANG_WARN_CONSTANT_CONVERSION': 'YES',
    'CLANG_WARN_DEPRECATED_OBJC_IMPLEMENTATIONS': 'YES',
    'CLANG_WARN_DIRECT_OBJC_ISA_USAGE': 'YES_ERROR',
    'CLANG_WARN_DOCUMENTATION_COMMENTS': 'YES',
    'CLANG_WARN_EMPTY_BODY': 'YES',
    'CLANG_WARN_ENUM_CONVERSION': 'YES',
    'CLANG_WARN_INFINITE_RECURSION': 'YES',
    'CLANG_WARN_INT_CONVERSION': 'YES',
    'CLANG_WARN_NON_LITERAL_NULL_CONVERSION': 'YES',
    'CLANG_WARN_OBJC_IMPLICIT_RETAIN_SELF': 'YES',
    'CLANG_WARN_OBJC_LITERAL_CONVERSION': 'YES',
    'CLANG_WARN_OBJC_ROOT_CLASS': 'YES_ERROR',
    'CLANG_WARN_QUOTED_INCLUDE_IN_FRAMEWORK_HEADER': 'YES',
    'CLANG_WARN_RANGE_LOOP_ANALYSIS': 'YES',
    'CLANG_WARN_STRICT_PROTOTYPES': 'YES',
    'CLANG_WARN_SUSPICIOUS_MOVE': 'YES',
    'CLANG_WARN_UNGUARDED_AVAILABILITY': 'YES_AGGRESSIVE',
    'CLANG_WARN_UNREACHABLE_CODE': 'YES',
    'CLANG_WARN__DUPLICATE_METHOD_MATCH': 'YES',
    'COPY_PHASE_STRIP': 'NO',
    'DEBUG_INFORMATION_FORMAT': 'dwarf-with-dsym',
    'ENABLE_STRICT_OBJC_MSGSEND': 'YES',
    'ENABLE_TESTABILITY': 'YES',
    'GCC_C_LANGUAGE_STANDARD': 'gnu17',
    'GCC_DYNAMIC_NO_PIC': 'NO',
    'GCC_NO_COMMON_BLOCKS': 'YES',
    'GCC_OPTIMIZATION_LEVEL': '0',
    'GCC_PREPROCESSOR_DEFINITIONS': '("DEBUG=1", "$(inherited)")',
    'GCC_WARN_64_TO_32_BIT_CONVERSION': 'YES',
    'GCC_WARN_ABOUT_RETURN_TYPE': 'YES_ERROR',
    'GCC_WARN_UNDECLARED_SELECTOR': 'YES',
    'GCC_WARN_UNINITIALIZED_AUTOS': 'YES_AGGRESSIVE',
    'GCC_WARN_UNUSED_FUNCTION': 'YES',
    'GCC_WARN_UNUSED_VARIABLE': 'YES',
    'IPHONEOS_DEPLOYMENT_TARGET': '16.0',
    'LOCALIZATION_PREFS_TEST': 'en',
    'MTL_ENABLE_DEBUG_INFO': 'INCLUDE_SOURCE',
    'MTL_FAST_MATH': 'YES',
    'ONLY_ACTIVE_ARCH': 'YES',
    'SDKROOT': 'iphoneos',
    'SWIFT_ACTIVE_COMPILATION_CONDITIONS': 'DEBUG',
    'SWIFT_OPTIMIZATION_LEVEL': '"-Onone"',
}
proj_release = dict(proj_common)
proj_release['COPY_PHASE_STRIP'] = 'NO'
proj_release['DEBUG_INFORMATION_FORMAT'] = '"dwarf-with-dsym"'
proj_release['ENABLE_NS_ASSERTIONS'] = 'NO'
proj_release['ENABLE_TESTABILITY'] = 'NO'
proj_release['GCC_OPTIMIZATION_LEVEL'] = 's'
proj_release['MTL_ENABLE_DEBUG_INFO'] = 'NO'
proj_release['MTL_FAST_MATH'] = 'YES'
proj_release['ONLY_ACTIVE_ARCH'] = 'NO'
proj_release['SWIFT_ACTIVE_COMPILATION_CONDITIONS'] = '""'
proj_release['SWIFT_OPTIMIZATION_LEVEL'] = '"-O"'
proj_release.pop('GCC_PREPROCESSOR_DEFINITIONS', None)
proj_release['VALIDATE_PRODUCT'] = 'YES'

tgt_common = {
    'ASSETCATALOG_COMPILER_APPICON_NAME': 'AppIcon',
    'ASSETCATALOG_COMPILER_GLOBAL_ACCENT_COLOR_NAME': 'AccentColor',
    'CODE_SIGN_STYLE': 'Manual',
    'CODE_SIGN_IDENTITY': '""',
    'CODE_SIGNING_ALLOWED': 'NO',
    'CURRENT_PROJECT_VERSION': '2',
    'GENERATE_INFOPLIST_FILE': 'YES',
    'INFOPLIST_KEY_UIApplicationSceneManifest_Generation': 'YES',
    'INFOPLIST_KEY_UIApplicationSupportsIndirectInputEvents': 'YES',
    'INFOPLIST_KEY_UILaunchStoryboardName': '""',
    'INFOPLIST_KEY_UISupportedInterfaceOrientations_iPad': '("UIInterfaceOrientationPortrait", "UIInterfaceOrientationPortraitUpsideDown", "UIInterfaceOrientationLandscapeLeft", "UIInterfaceOrientationLandscapeRight")',
    'INFOPLIST_KEY_UISupportedInterfaceOrientations_iPhone': '("UIInterfaceOrientationPortrait", "UIInterfaceOrientationLandscapeLeft", "UIInterfaceOrientationLandscapeRight")',
    'IPHONEOS_DEPLOYMENT_TARGET': '16.0',
    'LD_RUNPATH_SEARCH_PATHS': '("$(inherited)", "@executable_path/Frameworks")',
    'MARKETING_VERSION': '1.1',
    'PRODUCT_BUNDLE_IDENTIFIER': 'com.muse.se-mang-bei-tu',
    'PRODUCT_NAME': '"$(TARGET_NAME)"',
    'SWIFT_EMBED_LIBRARIES_WITH_INSTALL': 'YES',
    'SWIFT_VERSION': '5.0',
    'TARGETED_DEVICE_FAMILY': '"1,2"',
}
tgt_debug = dict(tgt_common)
tgt_release = dict(tgt_common)

lines.extend(xcconfig(cfg_proj_debug, 'Debug', proj_common))
lines.extend(xcconfig(cfg_proj_release, 'Release', proj_release))
lines.extend(xcconfig(cfg_tgt_debug, 'Debug', tgt_debug))
lines.extend(xcconfig(cfg_tgt_release, 'Release', tgt_release))
lines.append('/* End XCBuildConfiguration section */')

# XCConfigurationList
lines.append('')
lines.append('/* Begin XCConfigurationList section */')
lines.append('\t\t%s /* Build configuration list for PBXProject "SeMangBeiTu" */ = {' % cfglist_proj)
lines.append('\t\t\tisa = XCConfigurationList;')
lines.append('\t\t\tbuildConfigurations = (')
lines.append('\t\t\t\t%s /* Debug */,' % cfg_proj_debug)
lines.append('\t\t\t\t%s /* Release */,' % cfg_proj_release)
lines.append('\t\t\t);')
lines.append('\t\t\tdefaultConfigurationIsVisible = 0;')
lines.append('\t\t\tdefaultConfigurationName = Release;')
lines.append('\t\t};')
lines.append('\t\t%s /* Build configuration list for PBXNativeTarget "SeMangBeiTu" */ = {' % cfglist_target)
lines.append('\t\t\tisa = XCConfigurationList;')
lines.append('\t\t\tbuildConfigurations = (')
lines.append('\t\t\t\t%s /* Debug */,' % cfg_tgt_debug)
lines.append('\t\t\t\t%s /* Release */,' % cfg_tgt_release)
lines.append('\t\t\t);')
lines.append('\t\t\tdefaultConfigurationIsVisible = 0;')
lines.append('\t\t\tdefaultConfigurationName = Release;')
lines.append('\t\t};')
lines.append('/* End XCConfigurationList section */')

lines.append('\t};')
lines.append('\trootObject = %s /* Project object */;' % proj_id)
lines.append('}')

os.makedirs(PROJ_DIR, exist_ok=True)
with open(os.path.join(PROJ_DIR, 'project.pbxproj'), 'w') as f:
    f.write('\n'.join(lines) + '\n')
print('WROTE project.pbxproj')
