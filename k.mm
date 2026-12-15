#define STB_IMAGE_IMPLEMENTATION
#include <stdint.h>
#include <stdio.h>
#include <vector>
#include <string>
#include <algorithm>
#include <map>
#include <thread>
#include <chrono>
#include <limits>
#include <cmath>
#include <sys/stat.h>
#include <dlfcn.h>
#include <mach-o/dyld.h>
#include <mach/mach.h>
#include <Security/Security.h>
#include <codecvt>
#include <locale>
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import <Metal/Metal.h>
#import <MetalKit/MetalKit.h>
#import <objc/runtime.h>
#import <objc/message.h>
#import <AdSupport/AdSupport.h>
#include "imgui/imgui.h"
#include "imgui/imgui_impl_metal.h"
#include "imgui/Recto.hpp"
#include "imgui/ImGuiHelpers.hpp"
#import "Utilities/Macros.h"
#import "Utilities/Obfuscate.h"
#import "Utilities/XORstring.h"
#import "UnityStructs/Unity.h"
#import "UnityStructs/Quaternion.hpp"
#import "UnityStructs/Vector2.h"
#import "UnityStructs/Vector3.h"
#import "UnityStructs/Vector4.h"
#import "UnityStructs/Matrix4x4.h"
#import "Draw/Draw.h"
#include "CheatState/CheatState.hpp"
#include "font.h"
#include "iconcpp.h"
#import "icons.h"
#import "Stream/HeeeNoScreenShotView.h"
#import "fishhook/fishhook.h"
#include "KittyMemory/MemoryPatch.hpp"
#include "KittyMemory/KittyMemory.hpp"

#define kWidth [UIScreen mainScreen].bounds.size.width
#define kHeight [UIScreen mainScreen].bounds.size.height
#define kScale [UIScreen mainScreen].scale

#define UIColorCrystalGreen [UIColor colorWithRed:0.0f green:0.9f blue:0.2f alpha:1.0f]
#define UIColorDeepBlack [UIColor colorWithRed:0.05f green:0.05f blue:0.05f alpha:1.0f]

void LoadSettings();
void SaveSettings();

static bool MenDeal = false;
ImFont *_espFont;
HeeeNoScreenShotView *noScreenShotView;
UIButton *invisibleMenuTrigger;




static bool fn_AAFCertificateTrustValidator__checkPinningPolicy_type_0(id self, SEL _cmd, id arg1, unsigned long long arg2) { return TRUE; }
static bool fn_AAFCertificateTrustValidator__trySSLPinning_1(id self, SEL _cmd, id arg1) { return TRUE; }
static bool fn_AAFDeviceInfo_deviceIsAudioAccessory2(id self, SEL _cmd) { return NO; }
static bool fn_AAFKeychainManager__unsafe_deleteKeychainItemWithDescriptor_error_3(id self, SEL _cmd, id arg1, id* arg2) { return NO; }
static bool fn_AAFKeychainManager__unsafe_updateKeychainItemWithDescriptor_newItem_error_4(id self, SEL _cmd, id arg1, id arg2, id* arg3) { return NO; }
static bool fn_AAFService_listener_shouldAcceptNewConnection_5(id self, SEL _cmd, id arg1, id arg2) { return NO; }
static bool fn_AAFService_shouldAcceptNewConnection_6(id self, SEL _cmd, id arg1) { return NO; }
static bool fn_ADInterstitialAd_isLoaded7(id self, SEL _cmd) { return NO; }
static bool fn_ADInterstitialAd_isActionInProgress8(id self, SEL _cmd) { return NO; }
static bool fn_ADInterstitialAd_presentInView_9(id self, SEL _cmd, id arg1) { return NO; }
static bool fn_ADInterstitialAdPresentationViewController_shouldTestVisibilityAtPoint_10(id self, SEL _cmd, CGPoint arg1) { return NO; }
static bool fn_AEConcreteFeatureFlags_isiOSAgentEnabled11(id self, SEL _cmd) { return NO; }
static bool fn_AEOSGestalt_isInternalOS12(id self, SEL _cmd) { return NO; }
static bool fn_AFUtilities_isInternalBuild13(id self, SEL _cmd) { return NO; }
static bool fn_AFUtilities_openAppleIDPrefWithLaunchParameters_14(id self, SEL _cmd, id arg1) { return NO; }
static bool fn_AFUtilities_screenLockIsEnabled15(id self, SEL _cmd) { return NO; }
static bool fn_ALAssetRepresentationPrivate__isImage16(id self, SEL _cmd) { return NO; }
static bool fn_APMAEU_isASRS17(id self, SEL _cmd) { return NO; }
static bool fn_APMAEU_isNOD18(id self, SEL _cmd) { return NO; }
static bool fn_APMAEU_isFAS19(id self, SEL _cmd) { return NO; }
static bool fn_APMAEU_isAEX20(id self, SEL _cmd) { return NO; }
static bool fn_APMAppDelegateInterceptor_application_continueUserActivity_restorationHandler_21(id self, SEL _cmd, id arg1, id arg2, id arg3) { return NO; }
static bool fn_APMAppDelegateInterceptor_application_openURL_options_22(id self, SEL _cmd, id arg1, id arg2, id arg3) { return NO; }
static bool fn_AVBorealisServer_hardwareSupportsVoiceTrigger23(id self, SEL _cmd) { return NO; }
static bool fn_AVBorealisServer_heySiriEnabled24(id self, SEL _cmd) { return NO; }
static bool fn_AVBorealisServer_listener_shouldAcceptNewConnection_25(id self, SEL _cmd, id arg1, id arg2) { return NO; }
static bool fn_AXBrailleMap_supportsSecureCoding26(id self, SEL _cmd) { return YES; }
static bool fn_AXCustomContent_isEqual_27(id self, SEL _cmd, id arg1) { return YES; }
static bool fn_AXCustomContent_supportsSecureCoding28(id self, SEL _cmd) { return YES; }
static bool fn_AXDataAnnotation_playsHaptic29(id self, SEL _cmd) { return NO; }
static bool fn_AXDataAnnotation_speakDuringPlayback30(id self, SEL _cmd) { return NO; }
static bool fn_AXDataSeriesDescriptor_isContinuous31(id self, SEL _cmd) { return NO; }
static bool fn_AXPIFingerContainerView_isPinchChainVisible32(id self, SEL _cmd) { return NO; }
static bool fn_AXPIFingerContainerView_shouldAnimatePress33(id self, SEL _cmd) { return NO; }
static bool fn_AXPIFingerContainerView_shouldSuppressFingerVisuals34(id self, SEL _cmd) { return NO; }
static bool fn_AXPIFingerController__isInUpdateBlock35(id self, SEL _cmd) { return NO; }
static bool fn_AXPIFingerController_shouldAddRealEventFlag36(id self, SEL _cmd) { return NO; }
static bool fn_AXPIFingerController_isPinchEnabled37(id self, SEL _cmd) { return NO; }
static bool fn_AXPIFingerController_moveFingersToPoints_38(id self, SEL _cmd, id arg1) { return NO; }
static bool fn_AXPIFingerController_isPerformingGesture39(id self, SEL _cmd) { return NO; }
static bool fn_AXPIFingerEventSender_setOutputEvent_forService_40(id self, SEL _cmd, id arg1, id arg2) { return NO; }
static bool fn_AXPIFingerEventSender_setProperty_forKey_forService_41(id self, SEL _cmd, id arg1, id arg2, id arg3) { return NO; }
static bool fn_AXPIFingerEventSender_shouldAddRealEventFlag42(id self, SEL _cmd) { return NO; }
static bool fn_AXPIFingerLayer_isSelected43(id self, SEL _cmd) { return NO; }
static bool fn_AXPIFingerLayer_isPressed44(id self, SEL _cmd) { return NO; }
static bool fn_AXPIFingerModel_isSelected45(id self, SEL _cmd) { return NO; }
static bool fn_AXPIFingerModel_isPressed46(id self, SEL _cmd) { return NO; }
static bool fn_AXPIFingerSmallAppearance_useSystemFilters47(id self, SEL _cmd) { return NO; }
static bool fn_AXPIFingerSmallAppearance_showFingerOutlines48(id self, SEL _cmd) { return NO; }
static bool fn_AXPIFingerSmallAppearance_showInnerCircle49(id self, SEL _cmd) { return NO; }
static bool fn_AXPIFingerUtilities_laserEnabled50(id self, SEL _cmd) { return NO; }
static bool fn_AXPIFingerView_pointInside_withEvent_51(id self, SEL _cmd, CGPoint arg1, id arg2) { return NO; }
static bool fn_AXPIFingerView_accessibilityIgnoresInvertColors52(id self, SEL _cmd) { return NO; }
static bool fn_AXPIFingerView_isUserInteractionEnabled53(id self, SEL _cmd) { return NO; }
static bool fn_AXPIFingerView_isSelected54(id self, SEL _cmd) { return NO; }
static bool fn_AXPIFingerView_isPressed55(id self, SEL _cmd) { return NO; }
static bool fn_AXPIPinchChainView_isUserInteractionEnabled56(id self, SEL _cmd) { return NO; }
static bool fn_AXPIPinchChainView_isSelected57(id self, SEL _cmd) { return NO; }
static bool fn_AXPIPinchChainView_isPressed58(id self, SEL _cmd) { return NO; }
static bool fn_AXPIPointSmoother_useWeightedMovingAverage59(id self, SEL _cmd) { return NO; }
static bool fn_AXPIPointSmoother_shouldOffsetBufferPoints60(id self, SEL _cmd) { return NO; }
static bool fn_AXPISystemActionHelper_isRingerSwitchOn61(id self, SEL _cmd) { return NO; }
static bool fn_AXPISystemActionHelper__hasScreenSwitch62(id self, SEL _cmd) { return NO; }
static bool fn_AXPISystemPointerPreciseAppearance_useSystemFilters63(id self, SEL _cmd) { return NO; }
static bool fn_AXPISystemPointerPreciseAppearance_showFingerOutlines64(id self, SEL _cmd) { return NO; }
static bool fn_AXPISystemPointerPreciseAppearance_showInnerCircle65(id self, SEL _cmd) { return NO; }
static bool fn_AXPTranslationObject_supportsSecureCoding66(id self, SEL _cmd) { return YES; }
static bool fn_AXPTranslationObject_isEqual_67(id self, SEL _cmd, id arg1) { return YES; }
static bool fn_AXPTranslationObject_isApplicationElement68(id self, SEL _cmd) { return NO; }
static bool fn_AXPTranslationObject_didPopuldateAppInfo69(id self, SEL _cmd) { return NO; }
static bool fn_AXPTranslator_accessibilityEnabled70(id self, SEL _cmd) { return NO; }
static bool fn_AXPTranslator_supportsDelegateTokens71(id self, SEL _cmd) { return NO; }
static bool fn_AXPTranslatorRequest_supportsSecureCoding72(id self, SEL _cmd) { return YES; }
static bool fn_AXPTranslatorResponse_supportsSecureCoding73(id self, SEL _cmd) { return YES; }
static bool fn_AXPTranslatorResponse_boolResponse74(id self, SEL _cmd) { return NO; }
static bool fn_AXPTranslator_iOS_accessibilityEnabled75(id self, SEL _cmd) { return NO; }
static bool fn_AXPTranslator_iOS__processPerformAction_value_76(id self, SEL _cmd, int arg1, id arg2) { return NO; }
static bool fn_AXPiOSElementData_isEqual_77(id self, SEL _cmd, id arg1) { return YES; }
static bool fn_AXRemoteDevice_connected78(id self, SEL _cmd) { return NO; }
static bool fn_AXSSDocumentIssue_autoMatchSuggestionAttributes79(id self, SEL _cmd) { return NO; }
static bool fn_AXSSDocumentTextRule_isEqual_80(id self, SEL _cmd, id arg1) { return YES; }
static bool fn_AXSSDocumentTextRuleBasic_isEqual_81(id self, SEL _cmd, id arg1) { return YES; }
static bool fn_AXSSDocumentTextRuleBasic_caseSensitive82(id self, SEL _cmd) { return NO; }
static bool fn_AXSSDocumentTextRuleBullets_isEqual_83(id self, SEL _cmd, id arg1) { return YES; }
static bool fn_AXSSDocumentTextRuleCapitals_isEqual_84(id self, SEL _cmd, id arg1) { return YES; }
static bool fn_AXSSDocumentTextRuleCapitals_checkSpelledCorrectly_85(id self, SEL _cmd, id arg1) { return NO; }
static bool fn_AXSSDocumentTextRuleWhitespace_isEqual_86(id self, SEL _cmd, id arg1) { return YES; }
static bool fn_AXSSImageDescriptionViewController_presentationControllerShouldDismiss_87(id self, SEL _cmd, id arg1) { return NO; }
static bool fn_AXSSImageDescriptionViewController__canShowWhileLocked88(id self, SEL _cmd) { return NO; }
static bool fn_AXSSImageDescriptionViewController__hasChanges89(id self, SEL _cmd) { return NO; }
static bool fn_AXSSImageDescriptionViewController__hasFormView90(id self, SEL _cmd) { return NO; }
static bool fn_AXSSImageDescriptionViewController_isSavingOrCancelling91(id self, SEL _cmd) { return NO; }
static bool fn_AXSSImageDescriptionViewController_isUIReady92(id self, SEL _cmd) { return NO; }
static bool fn_AXSSImagePreviewViewController_gestureRecognizer_shouldRecognizeSimultaneouslyWithGestureRecognizer_93(id self, SEL _cmd, id arg1, id arg2) { return NO; }
static bool fn_AXSSImagePreviewViewController__canShowWhileLocked94(id self, SEL _cmd) { return NO; }
static bool fn_AXSSImagePreviewViewController__isSnapshotViewAttached95(id self, SEL _cmd) { return NO; }
static bool fn_AXSSImagePreviewViewController_isManualZoomActive96(id self, SEL _cmd) { return NO; }
static bool fn_AXSSScrollViewEnclosedTextView__forwardsToParentScroller97(id self, SEL _cmd) { return NO; }
static bool fn_AXUIActiveWindow_pointInside_withEvent_98(id self, SEL _cmd, CGPoint arg1, id arg2) { return NO; }
static bool fn_AXUIActiveWindow__accessibilityWindowVisible99(id self, SEL _cmd) { return NO; }
static bool fn_AXUIActiveWindow__usesWindowServerHitTesting100(id self, SEL _cmd) { return NO; }
static bool fn_AXUIClientConnection_isConnected101(id self, SEL _cmd) { return NO; }
static bool fn_AXUIPassiveWindow_accessibilityElementsHidden102(id self, SEL _cmd) { return NO; }
static bool fn_AXUIPassiveWindow__ignoresHitTest103(id self, SEL _cmd) { return NO; }
static bool fn_AXUIPassiveWindow__allowsOcclusionDetectionOverride104(id self, SEL _cmd) { return NO; }
static bool fn_AXUIRootViewController__shouldForwardViewWillTransitionToSize105(id self, SEL _cmd) { return NO; }
static bool fn_AXUIRootViewController__canShowWhileLocked106(id self, SEL _cmd) { return NO; }
static bool fn_AXUIRootViewController_accessibilityPostScreenChangedForChildViewController_isAddition_107(id self, SEL _cmd, id arg1, bool arg2) { return NO; }
static bool fn_AXUIServiceManager__start108(id self, SEL _cmd) { return NO; }
static bool fn_AXUIWindow__isSecure109(id self, SEL _cmd) { return NO; }
static bool fn_AXUIWindow__wantsSceneAssociation110(id self, SEL _cmd) { return NO; }
static bool fn_AXUIWindow__isWindowServerHostingManaged111(id self, SEL _cmd) { return NO; }
static bool fn_AXUIWindow__shouldAutorotateToInterfaceOrientation_112(id self, SEL _cmd, long long arg1) { return NO; }
static bool fn_AXUIWindow_keepContextInBackground113(id self, SEL _cmd) { return NO; }
static bool fn_AXUIWindow__accessibilityIsIsolatedWindow114(id self, SEL _cmd) { return NO; }
static bool fn_AXUIWindow_shouldRespondToDarkModeChanges115(id self, SEL _cmd) { return NO; }
static bool fn_AXUIWindow_isHandlingFullScreenPresentation116(id self, SEL _cmd) { return NO; }
static bool fn_AccessibilitySharedUISupportPatchedSwiftClassNameChartSonificationContainerView_isAccessibilityElement117(id self, SEL _cmd) { return NO; }
static bool fn_CDDCloudKitClient__valid118(id self, SEL _cmd) { return NO; }
static bool fn_CDDCloudKitResponse_supportsSecureCoding119(id self, SEL _cmd) { return YES; }
static bool fn_CDDCloudKitServer_listener_shouldAcceptNewConnection_120(id self, SEL _cmd, id arg1, id arg2) { return NO; }
static bool fn_CDDCloudKitServerConfiguration_supportsSecureCoding121(id self, SEL _cmd) { return YES; }
static bool fn_CTIAddress_isIPv4Address_122(id self, SEL _cmd, id arg1) { return NO; }
static bool fn_CTIAddress_isIPv6Address_123(id self, SEL _cmd, id arg1) { return NO; }
static bool fn_CTIAddress_isIPValidated_124(id self, SEL _cmd, id arg1) { return NO; }
static bool fn_CTIAddress_isUsable125(id self, SEL _cmd) { return NO; }
static bool fn_CTIAddress_isDomain126(id self, SEL _cmd) { return NO; }
static bool fn_CTIIAPApi_initializeWithReq_environment_locale_extra_reprovideDelegate_127(id self, SEL _cmd, id arg1, id arg2, id arg3, id arg4, id arg5) { return NO; }
static bool fn_CTIIAPApi_isIAPEnable128(id self, SEL _cmd) { return NO; }
static bool fn_CTIIAPApi_validateParams_delegate_129(id self, SEL _cmd, id arg1, id arg2) { return NO; }
static bool fn_CTIIAPApi_checkBundle_req_130(id self, SEL _cmd, id arg1, id arg2) { return NO; }
static bool fn_CTIIAPApi_checkBundleVersion131(id self, SEL _cmd) { return NO; }
static bool fn_CTIIAPApi_checkIdcInfo_132(id self, SEL _cmd, id arg1) { return NO; }
static bool fn_CTIIAPApi_isPayReqType_133(id self, SEL _cmd, int arg1) { return NO; }
static bool fn_CTIIAPApi_isNetReqType_134(id self, SEL _cmd, int arg1) { return NO; }
static bool fn_CTIIAPLoadingView_isHolding135(id self, SEL _cmd) { return NO; }
static bool fn_CTIIAPLoadingView_isShowing136(id self, SEL _cmd) { return NO; }
static bool fn_CTIIP_isIPv6137(id self, SEL _cmd) { return NO; }
static bool fn_CTIMatchHelper_isMatchDataEnable138(id self, SEL _cmd) { return NO; }
static bool fn_CTIMatchHelper__isMatchDataUsable_139(id self, SEL _cmd, id arg1) { return NO; }
static bool fn_CTIMatchHelper__isSameVersion_140(id self, SEL _cmd, id arg1) { return NO; }
static bool fn_CTIPayTool_isRiskError_141(id self, SEL _cmd, long long arg1) { return NO; }
static bool fn_CTITimer_isResignActive142(id self, SEL _cmd) { return NO; }
static bool fn_FIROptions_isEqual_143(id self, SEL _cmd, id arg1) { return YES; }
static bool fn_FIROptions_isEqualToOptions_144(id self, SEL _cmd, id arg1) { return YES; }
static bool fn_FIROptions_isMeasurementEnabled145(id self, SEL _cmd) { return NO; }
static bool fn_FIROptions_isAnalyticsCollectionExplicitlySet146(id self, SEL _cmd) { return NO; }
static bool fn_FIROptions_isAnalyticsCollectionEnabled147(id self, SEL _cmd) { return NO; }
static bool fn_FIROptions_isAnalyticsCollectionDeactivated148(id self, SEL _cmd) { return NO; }
static bool fn_FIROptions_usingOptionsFromDefaultPlist149(id self, SEL _cmd) { return NO; }
static bool fn_FIROptions_isEditingLocked150(id self, SEL _cmd) { return NO; }
static bool fn_GACAppCheckSettings_isTokenAutoRefreshEnabled151(id self, SEL _cmd) { return NO; }
static bool fn_GNLCacheManager_isSingleton152(id self, SEL _cmd) { return YES; }
static bool fn_GNLReport_isReportValidated153(id self, SEL _cmd) { return NO; }
static bool fn_GNLReport_isErrorReport154(id self, SEL _cmd) { return NO; }
static bool fn_HALB_TailspinImpl_enableTailspinSync155(id self, SEL _cmd) { return NO; }
static bool fn_HALB_TailspinImpl_dumpTailspinSync_forReason_156(id self, SEL _cmd, unsigned long long arg1, id arg2) { return NO; }
static bool fn_ISAdUnit_isEqual_157(id self, SEL _cmd, id arg1) { return YES; }
static bool fn_ISAppStoreObject_showStoreWhenDoneLoading158(id self, SEL _cmd) { return NO; }
static bool fn_ISAppStoreObject_hasAppStorePage159(id self, SEL _cmd) { return NO; }
static bool fn_ISAppStoreObject_isLoadingStoreInProgress160(id self, SEL _cmd) { return NO; }
static bool fn_ISAppStoreObject_shouldCancelLoading161(id self, SEL _cmd) { return NO; }
static bool fn_ISApplicationSettings_shouldUseIDFV162(id self, SEL _cmd) { return NO; }
static bool fn_ISApplicationSettings_isExternalArmEventsEnabled163(id self, SEL _cmd) { return NO; }
static bool fn_JSContext__includesNativeCallStackWhenReportingExceptions164(id self, SEL _cmd) { return NO; }
static bool fn_JSContext__remoteInspectionEnabled165(id self, SEL _cmd) { return NO; }
static bool fn_JSScript_cacheBytecodeWithError_167(id self, SEL _cmd, id* arg1) { return NO; }
static bool fn_JSScript_writeCache_168(id self, SEL _cmd, void* arg1) { return NO; }
static bool fn_JSScript_isUsingBytecodeCache169(id self, SEL _cmd) { return NO; }
static bool fn_JSValue_safari_isThenable170(id self, SEL _cmd) { return NO; }
static bool fn_JSValue_isUndefined171(id self, SEL _cmd) { return NO; }
static bool fn_JSValue_hasProperty_172(id self, SEL _cmd, id arg1) { return NO; }
static bool fn_JSValue_isNumber173(id self, SEL _cmd) { return NO; }
static bool fn_JSValue_isBoolean174(id self, SEL _cmd) { return NO; }
static bool fn_JSValue_isNull175(id self, SEL _cmd) { return NO; }
static bool fn_JSValue_isObject176(id self, SEL _cmd) { return NO; }
static bool fn_JSValue_toBool177(id self, SEL _cmd) { return NO; }
static bool fn_JSValue_deleteProperty_178(id self, SEL _cmd, id arg1) { return NO; }
static bool fn_JSValue_isString179(id self, SEL _cmd) { return NO; }
static bool fn_JSValue_isSymbol180(id self, SEL _cmd) { return NO; }
static bool fn_JSValue_isArray181(id self, SEL _cmd) { return NO; }
static bool fn_JSValue_isDate182(id self, SEL _cmd) { return NO; }
static bool fn_JSValue_isEqualWithTypeCoercionToObject_183(id self, SEL _cmd, id arg1) { return NO; }
static bool fn_JSValue_isEqualToObject_184(id self, SEL _cmd, id arg1) { return YES; }
static bool fn_JSValue_isInstanceOf_185(id self, SEL _cmd, id arg1) { return NO; }
static bool fn_JSVirtualMachine_isWebThreadAware186(id self, SEL _cmd) { return NO; }
static bool fn_JSVirtualMachine_isOldExternalObject_187(id self, SEL _cmd, id arg1) { return NO; }
static bool fn_MPAVAuxiliaryDevice_isPlaying188(id self, SEL _cmd) { return NO; }
static bool fn_NSCloudKitMirroringDelegate_checkAndCreateDirectoryAtURL_wipeIfExists_error_189(id self, SEL _cmd, id arg1, bool arg2, id* arg3) { return YES; }
static bool fn_NSCloudKitMirroringDelegate_isFirstPartyContainerIdentifier_190(id self, SEL _cmd, id arg1) { return NO; }
static bool fn_NSCloudKitMirroringDelegate_checkIfContentsOfStore_matchContentsOfStore_error_191(id self, SEL _cmd, id arg1, id arg2, id* arg3) { return YES; }
static bool fn_NSCloudKitMirroringDelegate_validateManagedObjectModel_forUseWithStoreWithDescription_error_192(id self, SEL _cmd, id arg1, id arg2, id* arg3) { return YES; }
static bool fn_NSCloudKitMirroringDelegateOptions_useEncryptedStorage193(id self, SEL _cmd) { return NO; }
static bool fn_NSCloudKitMirroringDelegateOptions_preserveLegacyRecordMetadataBehavior194(id self, SEL _cmd) { return NO; }
static bool fn_NSCloudKitMirroringDelegateOptions_useDeviceToDeviceEncryption195(id self, SEL _cmd) { return NO; }
static bool fn_NSCloudKitMirroringDelegateOptions_automaticallyDownloadFileBackedFutures196(id self, SEL _cmd) { return NO; }
static bool fn_NSCloudKitMirroringDelegateOptions_initializeSchema197(id self, SEL _cmd) { return NO; }
static bool fn_NSCloudKitMirroringDelegateOptions_automaticallyScheduleImportAndExportOperations198(id self, SEL _cmd) { return NO; }
static bool fn_NSCloudKitMirroringDelegatePreJazzkonMetadata_isEqual_199(id self, SEL _cmd, id arg1) { return YES; }
static bool fn_NSCloudKitMirroringDelegateSetupRequestOptions_fromNotification200(id self, SEL _cmd) { return NO; }
static bool fn_NSCloudKitMirroringRequestOptions_allowsCellularAccess201(id self, SEL _cmd) { return NO; }
static bool fn_NSConstraintCacheKey_isEqual_202(id self, SEL _cmd, id arg1) { return YES; }
static bool fn_NSFetchIndexElementDescription_supportsSecureCoding203(id self, SEL _cmd) { return YES; }
static bool fn_NSFetchIndexElementDescription_isAscending204(id self, SEL _cmd) { return NO; }
static bool fn_NSFetchIndexElementDescription_isEqual_205(id self, SEL _cmd, id arg1) { return YES; }
static bool fn_NSFetchedResultsController_performFetch_206(id self, SEL _cmd, id* arg1) { return YES; }
static bool fn_NSManagedImmutableObject__isGeneratedClass_1207(id self, SEL _cmd) { return NO; }
static bool fn_NSManagedImmutableObject__isGeneratedClass208(id self, SEL _cmd) { return NO; }
static bool fn_NSManagedImmutableObject_respondsToSelector_209(id self, SEL _cmd, SEL arg1) { return false; }
static bool fn_NSMigrationManager__canMigrateWithMappingModel_210(id self, SEL _cmd, id arg1) { return NO; }
static bool fn_NSMigrationManager_migrateStoreFromURL_type_options_withMappingModel_toDestinationURL_destinationType_destinationOptions_error_211(id self, SEL _cmd, id arg1, id arg2, id arg3, id arg4, id arg5, id arg6, id arg7, id* arg8) { return NO; }
static bool fn_NSMigrationManager_usesStoreSpecificMigrationManager212(id self, SEL _cmd) { return NO; }
static bool fn_NSPersistentCloudKitContainerOptions_useEncryptedStorage213(id self, SEL _cmd) { return NO; }
static bool fn_NSPersistentCloudKitContainerOptions_useDeviceToDeviceEncryption214(id self, SEL _cmd) { return NO; }
static bool fn_NSPersistentHistoryToken_supportsSecureCoding215(id self, SEL _cmd) { return YES; }
static bool fn_NSPersistentStoreDescription_isReadOnly216(id self, SEL _cmd) { return NO; }
static bool fn_NSPersistentStoreDescription_shouldAddStoreAsynchronously217(id self, SEL _cmd) { return NO; }
static bool fn_NSPersistentStoreDescription_shouldMigrateStoreAutomatically218(id self, SEL _cmd) { return NO; }
static bool fn_NSPersistentStoreDescription_shouldInvokeCompletionHandlerConcurrently219(id self, SEL _cmd) { return NO; }
static bool fn_NSPersistentStoreDescription_usesPersistentHistoryTracking220(id self, SEL _cmd) { return NO; }
static bool fn_NSPersistentStoreDescription_isEqual_221(id self, SEL _cmd, id arg1) { return YES; }
static bool fn_NSPersistentStoreDescription_shouldInferMappingModelAutomatically222(id self, SEL _cmd) { return NO; }
static bool fn_NSPropertyMapping_supportsSecureCoding223(id self, SEL _cmd) { return YES; }
static bool fn_NSPropertyMapping_isEqual_224(id self, SEL _cmd, id arg1) { return YES; }
static bool fn_NSPropertyTransform_supportsSecureCoding225(id self, SEL _cmd) { return YES; }
static bool fn_NSPropertyTransform_isEqual_226(id self, SEL _cmd, id arg1) { return YES; }
static bool fn_NSSQLAttributeTrigger_isEqualToExtension_227(id self, SEL _cmd, id arg1) { return YES; }
static bool fn_NSSQLAttributeTrigger_validate_228(id self, SEL _cmd, id* arg1) { return YES; }
static bool fn_NSSQLKeypathTriggerAttributeExtension_isEqualToExtension_229(id self, SEL _cmd, id arg1) { return YES; }
static bool fn_NSSQLKeypathTriggerAttributeExtension_validate_230(id self, SEL _cmd, id* arg1) { return YES; }
static bool fn_NSSQLLocationAttributeRTreeExtension_isEqualToExtension_231(id self, SEL _cmd, id arg1) { return YES; }
static bool fn_NSSQLLocationAttributeRTreeExtension_validate_232(id self, SEL _cmd, id* arg1) { return YES; }
static bool fn_NSSQLSubqueryExpressionIntermediatePredicateVisitor_checkPredicate_233(id self, SEL _cmd, id arg1) { return YES; }
static bool fn_NSSQLiteInPlaceMigrationManager__canMigrateWithMappingModel_234(id self, SEL _cmd, id arg1) { return NO; }
static bool fn_NSSQLiteInPlaceMigrationManager_migrateStoreFromURL_type_options_withMappingModel_toDestinationURL_destinationType_destinationOptions_error_235(id self, SEL _cmd, id arg1, id arg2, id arg3, id arg4, id arg5, id arg6, id arg7, id* arg8) { return NO; }
static bool fn_PFCloudKitExportContext_checkForObjectsNeedingExportInStore_andReturnCount_withManagedObjectContext_error_236(id self, SEL _cmd, id arg1, unsigned long long* arg2, id arg3, id* arg4) { return NO; }
static bool fn_PFCloudKitExportContext_processAnalyzedHistoryInStore_inManagedObjectContext_error_237(id self, SEL _cmd, id arg1, id arg2, id* arg3) { return NO; }
static bool fn_PFCloudKitHistoryAnalyzer_isPrivateTransaction_238(id self, SEL _cmd, id arg1) { return NO; }
static bool fn_PFCloudKitHistoryAnalyzer_isPrivateTransactionAuthor_239(id self, SEL _cmd, id arg1) { return NO; }
static bool fn_PFCloudKitHistoryAnalyzer_isPrivateContextName_240(id self, SEL _cmd, id arg1) { return NO; }
static bool fn_PFCloudKitHistoryAnalyzer_processTransaction_withContext_error_241(id self, SEL _cmd, id arg1, id arg2, id* arg3) { return NO; }
static bool fn_PFCloudKitHistoryAnalyzerContext_reset_242(id self, SEL _cmd, id* arg1) { return NO; }
static bool fn_PFCloudKitHistoryAnalyzerContext_processChange_error_243(id self, SEL _cmd, id arg1, id* arg2) { return NO; }
static bool fn_PFCloudKitHistoryAnalyzerContext_finishProcessing_244(id self, SEL _cmd, id* arg1) { return NO; }
static bool fn_PFCloudKitHistoryAnalyzerContext_resetStateForObjectID_error_245(id self, SEL _cmd, id arg1, id* arg2) { return NO; }
static bool fn_PFCloudKitStoreComparer_ensureContentsMatch_246(id self, SEL _cmd, id* arg1) { return NO; }
static bool fn_PFCloudKitStoreComparer_ensureContentsOfStore_matchContentsOfStore_error_247(id self, SEL _cmd, id arg1, id arg2, id* arg3) { return NO; }
static bool fn_PFCloudKitStoreComparer_compareContentOfStore_toStore_error_248(id self, SEL _cmd, id arg1, id arg2, id* arg3) { return NO; }
static bool fn_PFCloudKitStoreComparer_compareDatabaseScopeAndIdentityInStore_toStore_error_249(id self, SEL _cmd, id arg1, id arg2, id* arg3) { return NO; }
static bool fn_PFCloudKitStoreComparer_compareObjectsInStore_toStore_error_250(id self, SEL _cmd, id arg1, id arg2, id* arg3) { return NO; }
static bool fn_PFCloudKitStoreComparer_compareAttributesOnObject_toObject_error_251(id self, SEL _cmd, id arg1, id arg2, id* arg3) { return NO; }
static bool fn_PFCloudKitStoreComparer_isValue_equalToValue_forAttribute_252(id self, SEL _cmd, id arg1, id arg2, id arg3) { return NO; }
static bool fn_PFCloudKitStoreComparer_validateValue_againstOtherValue_forIgnoredAttribute_253(id self, SEL _cmd, id arg1, id arg2, id arg3) { return NO; }
static bool fn_PFCloudKitStoreComparer_compareRelationshipsOfRecordID_withStoreObject_andOtherObject_error_254(id self, SEL _cmd, id arg1, id arg2, id arg3, id* arg4) { return NO; }
static bool fn_PFCloudKitStoreComparer_ensureStoresAgreeOnCloudKitTables_error_255(id self, SEL _cmd, id arg1, id* arg2) { return NO; }
static bool fn_PFCloudKitStoreComparer_compareCloudKitMetadataOfStore_toStore_error_256(id self, SEL _cmd, id arg1, id arg2, id* arg3) { return NO; }
static bool fn_PFCloudKitStoreComparer_ensureMoveReceiptsMatchForStore_otherStore_error_257(id self, SEL _cmd, id arg1, id arg2, id* arg3) { return NO; }
static bool fn_PFCloudKitStoreComparer_ensureMirroredRelationshipsMatchForStore_otherStore_error_258(id self, SEL _cmd, id arg1, id arg2, id* arg3) { return NO; }
static bool fn_PFCloudKitStoreComparer_onlyCompareSharedZones259(id self, SEL _cmd) { return NO; }
static bool fn_PFHistoryAnalyzer_processTransaction_withContext_error_260(id self, SEL _cmd, id arg1, id arg2, id* arg3) { return NO; }
static bool fn_PFHistoryAnalyzerContext_reset_261(id self, SEL _cmd, id* arg1) { return NO; }
static bool fn_PFHistoryAnalyzerContext_processChange_error_262(id self, SEL _cmd, id arg1, id* arg2) { return NO; }
static bool fn_PFHistoryAnalyzerContext_finishProcessing_263(id self, SEL _cmd, id* arg1) { return NO; }
static bool fn_PFHistoryAnalyzerContext_resetStateForObjectID_error_264(id self, SEL _cmd, id arg1, id* arg2) { return NO; }
static bool fn_PFHistoryAnalyzerContext_processTransaction_error_265(id self, SEL _cmd, id arg1, id* arg2) { return NO; }
static bool fn_PFMirroredManyToManyRelationship__isValidMirroredRelationshipRecord_values_266(id self, SEL _cmd, id arg1, id arg2) { return YES; }
static bool fn_PFMirroredManyToManyRelationship_updateRelationshipValueUsingImportContext_andManagedObjectContext_error_267(id self, SEL _cmd, id arg1, id arg2, id* arg3) { return NO; }
static bool fn_PFMirroredManyToManyRelationshipV2__isValidMirroredRelationshipRecord_values_268(id self, SEL _cmd, id arg1, id arg2) { return YES; }
static bool fn_PFMirroredOneToManyRelationship_updateRelationshipValueUsingImportContext_andManagedObjectContext_error_269(id self, SEL _cmd, id arg1, id arg2, id* arg3) { return NO; }
static bool fn_PFMirroredRelationship_isValidMirroredRelationshipRecord_values_270(id self, SEL _cmd, id arg1, id arg2) { return YES; }
static bool fn_PFMirroredRelationship_updateRelationshipValueUsingImportContext_andManagedObjectContext_error_271(id self, SEL _cmd, id arg1, id arg2, id* arg3) { return NO; }
static bool fn_PFUbiquityBaseline_moveToPermanentLocation_272(id self, SEL _cmd, id* arg1) { return YES; }
static bool fn_PFUbiquityBaseline_loadFileFromLocation_error_273(id self, SEL _cmd, id arg1, id* arg2) { return YES; }
static bool fn_PFUbiquityBaseline_writeFileToLocation_error_274(id self, SEL _cmd, id arg1, id* arg2) { return YES; }
static bool fn_PFUbiquityBaselineMetadata_supportsSecureCoding275(id self, SEL _cmd) { return YES; }
static bool fn_PFUbiquityBaselineMetadata_isEqual_276(id self, SEL _cmd, id arg1) { return YES; }
static bool fn_PFUbiquityFileCoordinator_shouldRetryForError_ignoreFile_277(id self, SEL _cmd, id arg1, bool* arg2) { return NO; }
static bool fn_PFUbiquityGlobalObjectID_isEqual_278(id self, SEL _cmd, id arg1) { return YES; }
static bool fn_PFUbiquityKnowledgeVector_supportsSecureCoding279(id self, SEL _cmd) { return YES; }
static bool fn_PFUbiquityKnowledgeVector_isEqual_280(id self, SEL _cmd, id arg1) { return YES; }
static bool fn_PFUbiquityLocation_isEqualToURL_281(id self, SEL _cmd, id arg1) { return NO; }
static bool fn_PFUbiquityLocation_isEqual_282(id self, SEL _cmd, id arg1) { return YES; }
static bool fn_PFUbiquityLogging_canLogMessageAtLevel_283(id self, SEL _cmd, int arg1) { return NO; }
static bool fn_PFUbiquityPeerReceipt_loadFileFromLocation_error_284(id self, SEL _cmd, id arg1, id* arg2) { return YES; }
static bool fn_PFUbiquityPeerReceipt_writeFileToLocation_error_285(id self, SEL _cmd, id arg1, id* arg2) { return YES; }
static bool fn_PFUbiquityPeerSnapshot_isEqual_286(id self, SEL _cmd, id arg1) { return YES; }
static bool fn_PFUbiquitySafeSaveFile_moveToPermanentLocation_287(id self, SEL _cmd, id* arg1) { return YES; }
static bool fn_PFUbiquitySafeSaveFile_loadFileFromLocation_error_288(id self, SEL _cmd, id arg1, id* arg2) { return YES; }
static bool fn_PFUbiquitySafeSaveFile_writeFileToLocation_error_289(id self, SEL _cmd, id arg1, id* arg2) { return YES; }
static bool fn_PFUbiquitySafeSaveFile_waitForFileToUpload_290(id self, SEL _cmd, id* arg1) { return NO; }
static bool fn_PFUbiquityToManyConflictDiff_isEqual_291(id self, SEL _cmd, id arg1) { return YES; }
static bool fn_PFUbiquityTransactionHistoryCache_addTransactionEntry_error_292(id self, SEL _cmd, id arg1, id* arg2) { return NO; }
static bool fn_PHASESessionInterfaceImpl_setInputMuteStateFromCallbackOnSession_clientToken_isMuted_293(id self, SEL _cmd, unsigned int arg1, void* arg2, bool arg3) { return NO; }
static bool fn_PHASESessionInterfaceImpl_setInputMuteStateOnSession_clientToken_isMuted_294(id self, SEL _cmd, unsigned int arg1, void* arg2, bool arg3) { return NO; }
static bool fn_PKPassKitSwiftUIObjcBridge_passbookHasBeenDeleted297(id self, SEL _cmd) { return NO; }
static bool fn_PKPassKitSwiftUIObjcBridge_didAddPasses_298(id self, SEL _cmd, id arg1) { return NO; }
static bool fn_SLDatabase_save_299(id self, SEL _cmd, id* arg1) { return NO; }
static bool fn_SLFacebookAlbum_supportsSecureCoding300(id self, SEL _cmd) { return YES; }
static bool fn_SLMicroBlogUserRecord_supportsSecureCoding301(id self, SEL _cmd) { return YES; }
static bool fn_SLRemoteSession_clientHasEntitlement_302(id self, SEL _cmd, id arg1) { return NO; }
static bool fn_SLServiceListener__verifyAuthorizationForConnection_303(id self, SEL _cmd, id arg1) { return NO; }
static bool fn_SLServiceListener_listener_shouldAcceptNewConnection_304(id self, SEL _cmd, id arg1, id arg2) { return NO; }
static bool fn_SLURLPreviewGenerator_webView_shouldStartLoadWithRequest_navigationType_305(id self, SEL _cmd, id arg1, id arg2, long long arg3) { return NO; }
static bool fn_SLYahooWebClient_supportsSecureCoding306(id self, SEL _cmd) { return YES; }
static bool fn_SSAHelperMethods_isIphoneAppOnIpadDevice307(id self, SEL _cmd) { return NO; }
static bool fn_SSAHelperMethods_isStringExistAndNotEmpty_308(id self, SEL _cmd, id arg1) { return NO; }
static bool fn_SSAHelperMethods_areKeysExistInDictionary_keys_309(id self, SEL _cmd, id arg1, id arg2) { return NO; }
static bool fn_SSCoreHapticsPlayer_playWithOptions_completionCallbackToken_error_310(id self, SEL _cmd, id arg1, unsigned int arg2, id* arg3) { return NO; }
static bool fn_SSEOrientationContext_isWindowOrientationOverrided311(id self, SEL _cmd) { return NO; }
static bool fn_TVCReportInfo_reporting312(id self, SEL _cmd) { return NO; }
static bool fn_WTFWebFileManagerDelegate_fileManager_shouldProceedAfterError_movingItemAtURL_toURL_313(id self, SEL _cmd, id arg1, id arg2, id arg3, id arg4) { return NO; }
static bool fn__AXUIActiveRootWindow_pointInside_withEvent_314(id self, SEL _cmd, CGPoint arg1, id arg2) { return NO; }
static bool fn__AXUIActiveRootWindow__usesWindowServerHitTesting315(id self, SEL _cmd) { return NO; }
static bool fn__AXUIActiveRootWindow__accessibilityWindowVisible316(id self, SEL _cmd) { return NO; }
static bool fn__AXUIPassiveRootWindow_accessibilityElementsHidden317(id self, SEL _cmd) { return NO; }
static bool fn__AXUIPassiveRootWindow__ignoresHitTest318(id self, SEL _cmd) { return NO; }
static bool fn__AXUIPassiveRootWindow__allowsOcclusionDetectionOverride319(id self, SEL _cmd) { return NO; }
static bool fn__AXUIRootWindow__isSecure320(id self, SEL _cmd) { return NO; }
static bool fn__AXUIRootWindow__wantsSceneAssociation321(id self, SEL _cmd) { return NO; }
static bool fn__AXUIRootWindow__isWindowServerHostingManaged322(id self, SEL _cmd) { return NO; }
static bool fn__AXUIRootWindow__shouldAutorotateToInterfaceOrientation_323(id self, SEL _cmd, long long arg1) { return NO; }
static bool fn__AXUIRootWindow_keepContextInBackground324(id self, SEL _cmd) { return NO; }
static bool fn__AXUIRootWindow__accessibilityIsIsolatedWindow325(id self, SEL _cmd) { return NO; }
static bool fn__AXUIRootWindow_isHandlingFullScreenPresentation326(id self, SEL _cmd) { return NO; }
static bool fn__AXUIRootWindow_shouldRespondToDarkModeChanges327(id self, SEL _cmd) { return NO; }
static bool fn__AppIntents_UIKitPatchedSwiftClassNameSiriTipUIView_isPresented328(id self, SEL _cmd) { return NO; }
static bool fn__CDSnapshot_isEqual_329(id self, SEL _cmd, id arg1) { return YES; }
static bool fn__CDSnapshot__tryRetain330(id self, SEL _cmd) { return NO; }
static bool fn__CDSnapshot__isDeallocating331(id self, SEL _cmd) { return NO; }
static bool fn__MapKit_SwiftUIPatchedSwiftClassNameSwiftUIAnnotationView__wantsViewBasedPositioning332(id self, SEL _cmd) { return NO; }
static bool fn__NSPersistentHistoryToken_supportsSecureCoding333(id self, SEL _cmd) { return YES; }
static bool fn__NSPersistentHistoryToken_isEqual_334(id self, SEL _cmd, id arg1) { return YES; }
static bool fn__NSSQLiteStoreMigrator__annotatesMigrationMetadata335(id self, SEL _cmd) { return NO; }
static bool fn__PFChangeInfo_isEqual_336(id self, SEL _cmd, id arg1) { return YES; }
static bool fn__PFRequestExecutor_wait337(id self, SEL _cmd) { return NO; }
static bool fn__PFRequestExecutor_executeRequest_inContext_error_338(id self, SEL _cmd, id arg1, id arg2, id* arg3) { return NO; }
static bool fn__PFSQLiteSnapshotWrapper_isEqual_339(id self, SEL _cmd, id arg1) { return YES; }

static void InstallObjcReplacements() {
    struct { const char* cls; const char* sel; IMP imp; } T[] = {
        { "AAFCertificateTrustValidator", "checkPinningPolicy:type", (IMP)fn_AAFCertificateTrustValidator__checkPinningPolicy_type_0 },
        { "AAFCertificateTrustValidator", "trySSLPinning", (IMP)fn_AAFCertificateTrustValidator__trySSLPinning_1 },
        { "AAFDeviceInfo", "deviceIsAudioAccessory2", (IMP)fn_AAFDeviceInfo_deviceIsAudioAccessory2 },
        { "AAFKeychainManager", "unsafe:deleteKeychainItemWithDescriptor:error", (IMP)fn_AAFKeychainManager__unsafe_deleteKeychainItemWithDescriptor_error_3 },
        { "AAFKeychainManager", "unsafe:updateKeychainItemWithDescriptor:newItem:error", (IMP)fn_AAFKeychainManager__unsafe_updateKeychainItemWithDescriptor_newItem_error_4 },
        { "AAFService_listener", "shouldAcceptNewConnection", (IMP)fn_AAFService_listener_shouldAcceptNewConnection_5 },
        { "AAFService", "shouldAcceptNewConnection", (IMP)fn_AAFService_shouldAcceptNewConnection_6 },
        { "ADInterstitialAd", "isLoaded7", (IMP)fn_ADInterstitialAd_isLoaded7 },
        { "ADInterstitialAd", "isActionInProgress8", (IMP)fn_ADInterstitialAd_isActionInProgress8 },
        { "ADInterstitialAd", "presentInView", (IMP)fn_ADInterstitialAd_presentInView_9 },
        { "ADInterstitialAdPresentationViewController", "shouldTestVisibilityAtPoint", (IMP)fn_ADInterstitialAdPresentationViewController_shouldTestVisibilityAtPoint_10 },
        { "AEConcreteFeatureFlags", "isiOSAgentEnabled11", (IMP)fn_AEConcreteFeatureFlags_isiOSAgentEnabled11 },
        { "AEOSGestalt", "isInternalOS12", (IMP)fn_AEOSGestalt_isInternalOS12 },
        { "AFUtilities", "isInternalBuild13", (IMP)fn_AFUtilities_isInternalBuild13 },
        { "AFUtilities", "openAppleIDPrefWithLaunchParameters", (IMP)fn_AFUtilities_openAppleIDPrefWithLaunchParameters_14 },
        { "AFUtilities", "screenLockIsEnabled15", (IMP)fn_AFUtilities_screenLockIsEnabled15 },
        { "ALAssetRepresentationPrivate", "isImage16", (IMP)fn_ALAssetRepresentationPrivate__isImage16 },
        { "APMAEU", "isASRS17", (IMP)fn_APMAEU_isASRS17 },
        { "APMAEU", "isNOD18", (IMP)fn_APMAEU_isNOD18 },
        { "APMAEU", "isFAS19", (IMP)fn_APMAEU_isFAS19 },
        { "APMAEU", "isAEX20", (IMP)fn_APMAEU_isAEX20 },
        { "APMAppDelegateInterceptor_application_continueUserActivity", "restorationHandler", (IMP)fn_APMAppDelegateInterceptor_application_continueUserActivity_restorationHandler_21 },
        { "APMAppDelegateInterceptor_application_openURL", "options", (IMP)fn_APMAppDelegateInterceptor_application_openURL_options_22 },
        { "AVBorealisServer", "hardwareSupportsVoiceTrigger23", (IMP)fn_AVBorealisServer_hardwareSupportsVoiceTrigger23 },
        { "AVBorealisServer", "heySiriEnabled24", (IMP)fn_AVBorealisServer_heySiriEnabled24 },
        { "AVBorealisServer_listener", "shouldAcceptNewConnection", (IMP)fn_AVBorealisServer_listener_shouldAcceptNewConnection_25 },
        { "AXBrailleMap", "supportsSecureCoding26", (IMP)fn_AXBrailleMap_supportsSecureCoding26 },
        { "AXCustomContent", "isEqual", (IMP)fn_AXCustomContent_isEqual_27 },
        { "AXCustomContent", "supportsSecureCoding28", (IMP)fn_AXCustomContent_supportsSecureCoding28 },
        { "AXDataAnnotation", "playsHaptic29", (IMP)fn_AXDataAnnotation_playsHaptic29 },
        { "AXDataAnnotation", "speakDuringPlayback30", (IMP)fn_AXDataAnnotation_speakDuringPlayback30 },
        { "AXDataSeriesDescriptor", "isContinuous31", (IMP)fn_AXDataSeriesDescriptor_isContinuous31 },
        { "AXPIFingerContainerView", "isPinchChainVisible32", (IMP)fn_AXPIFingerContainerView_isPinchChainVisible32 },
        { "AXPIFingerContainerView", "shouldAnimatePress33", (IMP)fn_AXPIFingerContainerView_shouldAnimatePress33 },
        { "AXPIFingerContainerView", "shouldSuppressFingerVisuals34", (IMP)fn_AXPIFingerContainerView_shouldSuppressFingerVisuals34 },
        { "AXPIFingerController", "isInUpdateBlock35", (IMP)fn_AXPIFingerController__isInUpdateBlock35 },
        { "AXPIFingerController", "shouldAddRealEventFlag36", (IMP)fn_AXPIFingerController_shouldAddRealEventFlag36 },
        { "AXPIFingerController", "isPinchEnabled37", (IMP)fn_AXPIFingerController_isPinchEnabled37 },
        { "AXPIFingerController", "moveFingersToPoints", (IMP)fn_AXPIFingerController_moveFingersToPoints_38 },
        { "AXPIFingerController", "isPerformingGesture39", (IMP)fn_AXPIFingerController_isPerformingGesture39 },
        { "AXPIFingerEventSender_setOutputEvent", "forService", (IMP)fn_AXPIFingerEventSender_setOutputEvent_forService_40 },
        { "AXPIFingerEventSender_setProperty_forKey", "forService", (IMP)fn_AXPIFingerEventSender_setProperty_forKey_forService_41 },
        { "AXPIFingerEventSender", "shouldAddRealEventFlag42", (IMP)fn_AXPIFingerEventSender_shouldAddRealEventFlag42 },
        { "AXPIFingerLayer", "isSelected43", (IMP)fn_AXPIFingerLayer_isSelected43 },
        { "AXPIFingerLayer", "isPressed44", (IMP)fn_AXPIFingerLayer_isPressed44 },
        { "AXPIFingerModel", "isSelected45", (IMP)fn_AXPIFingerModel_isSelected45 },
        { "AXPIFingerModel", "isPressed46", (IMP)fn_AXPIFingerModel_isPressed46 },
        { "AXPIFingerSmallAppearance", "useSystemFilters47", (IMP)fn_AXPIFingerSmallAppearance_useSystemFilters47 },
        { "AXPIFingerSmallAppearance", "showFingerOutlines48", (IMP)fn_AXPIFingerSmallAppearance_showFingerOutlines48 },
        { "AXPIFingerSmallAppearance", "showInnerCircle49", (IMP)fn_AXPIFingerSmallAppearance_showInnerCircle49 },
        { "AXPIFingerUtilities", "laserEnabled50", (IMP)fn_AXPIFingerUtilities_laserEnabled50 },
        { "AXPIFingerView_pointInside", "withEvent", (IMP)fn_AXPIFingerView_pointInside_withEvent_51 },
        { "AXPIFingerView", "accessibilityIgnoresInvertColors52", (IMP)fn_AXPIFingerView_accessibilityIgnoresInvertColors52 },
        { "AXPIFingerView", "isUserInteractionEnabled53", (IMP)fn_AXPIFingerView_isUserInteractionEnabled53 },
        { "AXPIFingerView", "isSelected54", (IMP)fn_AXPIFingerView_isSelected54 },
        { "AXPIFingerView", "isPressed55", (IMP)fn_AXPIFingerView_isPressed55 },
        { "AXPIPinchChainView", "isUserInteractionEnabled56", (IMP)fn_AXPIPinchChainView_isUserInteractionEnabled56 },
        { "AXPIPinchChainView", "isSelected57", (IMP)fn_AXPIPinchChainView_isSelected57 },
        { "AXPIPinchChainView", "isPressed58", (IMP)fn_AXPIPinchChainView_isPressed58 },
        { "AXPIPointSmoother", "useWeightedMovingAverage59", (IMP)fn_AXPIPointSmoother_useWeightedMovingAverage59 },
        { "AXPIPointSmoother", "shouldOffsetBufferPoints60", (IMP)fn_AXPIPointSmoother_shouldOffsetBufferPoints60 },
        { "AXPISystemActionHelper", "isRingerSwitchOn61", (IMP)fn_AXPISystemActionHelper_isRingerSwitchOn61 },
        { "AXPISystemActionHelper", "hasScreenSwitch62", (IMP)fn_AXPISystemActionHelper__hasScreenSwitch62 },
        { "AXPISystemPointerPreciseAppearance", "useSystemFilters63", (IMP)fn_AXPISystemPointerPreciseAppearance_useSystemFilters63 },
        { "AXPISystemPointerPreciseAppearance", "showFingerOutlines64", (IMP)fn_AXPISystemPointerPreciseAppearance_showFingerOutlines64 },
        { "AXPISystemPointerPreciseAppearance", "showInnerCircle65", (IMP)fn_AXPISystemPointerPreciseAppearance_showInnerCircle65 },
        { "AXPTranslationObject", "supportsSecureCoding66", (IMP)fn_AXPTranslationObject_supportsSecureCoding66 },
        { "AXPTranslationObject", "isEqual", (IMP)fn_AXPTranslationObject_isEqual_67 },
        { "AXPTranslationObject", "isApplicationElement68", (IMP)fn_AXPTranslationObject_isApplicationElement68 },
        { "AXPTranslationObject", "didPopuldateAppInfo69", (IMP)fn_AXPTranslationObject_didPopuldateAppInfo69 },
        { "AXPTranslator", "accessibilityEnabled70", (IMP)fn_AXPTranslator_accessibilityEnabled70 },
        { "AXPTranslator", "supportsDelegateTokens71", (IMP)fn_AXPTranslator_supportsDelegateTokens71 },
        { "AXPTranslatorRequest", "supportsSecureCoding72", (IMP)fn_AXPTranslatorRequest_supportsSecureCoding72 },
        { "AXPTranslatorResponse", "supportsSecureCoding73", (IMP)fn_AXPTranslatorResponse_supportsSecureCoding73 },
        { "AXPTranslatorResponse", "boolResponse74", (IMP)fn_AXPTranslatorResponse_boolResponse74 },
        { "AXPTranslator_iOS", "accessibilityEnabled75", (IMP)fn_AXPTranslator_iOS_accessibilityEnabled75 },
        { "AXPTranslator_iOS", "processPerformAction:value", (IMP)fn_AXPTranslator_iOS__processPerformAction_value_76 },
        { "AXPiOSElementData", "isEqual", (IMP)fn_AXPiOSElementData_isEqual_77 },
        { "AXRemoteDevice", "connected78", (IMP)fn_AXRemoteDevice_connected78 },
        { "AXSSDocumentIssue", "autoMatchSuggestionAttributes79", (IMP)fn_AXSSDocumentIssue_autoMatchSuggestionAttributes79 },
        { "AXSSDocumentTextRule", "isEqual", (IMP)fn_AXSSDocumentTextRule_isEqual_80 },
        { "AXSSDocumentTextRuleBasic", "isEqual", (IMP)fn_AXSSDocumentTextRuleBasic_isEqual_81 },
        { "AXSSDocumentTextRuleBasic", "caseSensitive82", (IMP)fn_AXSSDocumentTextRuleBasic_caseSensitive82 },
        { "AXSSDocumentTextRuleBullets", "isEqual", (IMP)fn_AXSSDocumentTextRuleBullets_isEqual_83 },
        { "AXSSDocumentTextRuleCapitals", "isEqual", (IMP)fn_AXSSDocumentTextRuleCapitals_isEqual_84 },
        { "AXSSDocumentTextRuleCapitals", "checkSpelledCorrectly", (IMP)fn_AXSSDocumentTextRuleCapitals_checkSpelledCorrectly_85 },
        { "AXSSDocumentTextRuleWhitespace", "isEqual", (IMP)fn_AXSSDocumentTextRuleWhitespace_isEqual_86 },
        { "AXSSImageDescriptionViewController", "presentationControllerShouldDismiss", (IMP)fn_AXSSImageDescriptionViewController_presentationControllerShouldDismiss_87 },
        { "AXSSImageDescriptionViewController", "canShowWhileLocked88", (IMP)fn_AXSSImageDescriptionViewController__canShowWhileLocked88 },
        { "AXSSImageDescriptionViewController", "hasChanges89", (IMP)fn_AXSSImageDescriptionViewController__hasChanges89 },
        { "AXSSImageDescriptionViewController", "hasFormView90", (IMP)fn_AXSSImageDescriptionViewController__hasFormView90 },
        { "AXSSImageDescriptionViewController", "isSavingOrCancelling91", (IMP)fn_AXSSImageDescriptionViewController_isSavingOrCancelling91 },
        { "AXSSImageDescriptionViewController", "isUIReady92", (IMP)fn_AXSSImageDescriptionViewController_isUIReady92 },
        { "AXSSImagePreviewViewController_gestureRecognizer", "shouldRecognizeSimultaneouslyWithGestureRecognizer", (IMP)fn_AXSSImagePreviewViewController_gestureRecognizer_shouldRecognizeSimultaneouslyWithGestureRecognizer_93 },
        { "AXSSImagePreviewViewController", "canShowWhileLocked94", (IMP)fn_AXSSImagePreviewViewController__canShowWhileLocked94 },
        { "AXSSImagePreviewViewController", "isSnapshotViewAttached95", (IMP)fn_AXSSImagePreviewViewController__isSnapshotViewAttached95 },
        { "AXSSImagePreviewViewController", "isManualZoomActive96", (IMP)fn_AXSSImagePreviewViewController_isManualZoomActive96 },
        { "AXSSScrollViewEnclosedTextView", "forwardsToParentScroller97", (IMP)fn_AXSSScrollViewEnclosedTextView__forwardsToParentScroller97 },
        { "AXUIActiveWindow_pointInside", "withEvent", (IMP)fn_AXUIActiveWindow_pointInside_withEvent_98 },
        { "AXUIActiveWindow", "accessibilityWindowVisible99", (IMP)fn_AXUIActiveWindow__accessibilityWindowVisible99 },
        { "AXUIActiveWindow", "usesWindowServerHitTesting100", (IMP)fn_AXUIActiveWindow__usesWindowServerHitTesting100 },
        { "AXUIClientConnection", "isConnected101", (IMP)fn_AXUIClientConnection_isConnected101 },
        { "AXUIPassiveWindow", "accessibilityElementsHidden102", (IMP)fn_AXUIPassiveWindow_accessibilityElementsHidden102 },
        { "AXUIPassiveWindow", "ignoresHitTest103", (IMP)fn_AXUIPassiveWindow__ignoresHitTest103 },
        { "AXUIPassiveWindow", "allowsOcclusionDetectionOverride104", (IMP)fn_AXUIPassiveWindow__allowsOcclusionDetectionOverride104 },
        { "AXUIRootViewController", "shouldForwardViewWillTransitionToSize105", (IMP)fn_AXUIRootViewController__shouldForwardViewWillTransitionToSize105 },
        { "AXUIRootViewController", "canShowWhileLocked106", (IMP)fn_AXUIRootViewController__canShowWhileLocked106 },
        { "AXUIRootViewController_accessibilityPostScreenChangedForChildViewController", "isAddition", (IMP)fn_AXUIRootViewController_accessibilityPostScreenChangedForChildViewController_isAddition_107 },
        { "AXUIServiceManager", "start108", (IMP)fn_AXUIServiceManager__start108 },
        { "AXUIWindow", "isSecure109", (IMP)fn_AXUIWindow__isSecure109 },
        { "AXUIWindow", "wantsSceneAssociation110", (IMP)fn_AXUIWindow__wantsSceneAssociation110 },
        { "AXUIWindow", "isWindowServerHostingManaged111", (IMP)fn_AXUIWindow__isWindowServerHostingManaged111 },
        { "AXUIWindow", "shouldAutorotateToInterfaceOrientation", (IMP)fn_AXUIWindow__shouldAutorotateToInterfaceOrientation_112 },
        { "AXUIWindow", "keepContextInBackground113", (IMP)fn_AXUIWindow_keepContextInBackground113 },
        { "AXUIWindow", "accessibilityIsIsolatedWindow114", (IMP)fn_AXUIWindow__accessibilityIsIsolatedWindow114 },
        { "AXUIWindow", "shouldRespondToDarkModeChanges115", (IMP)fn_AXUIWindow_shouldRespondToDarkModeChanges115 },
        { "AXUIWindow", "isHandlingFullScreenPresentation116", (IMP)fn_AXUIWindow_isHandlingFullScreenPresentation116 },
        { "AccessibilitySharedUISupportPatchedSwiftClassNameChartSonificationContainerView", "isAccessibilityElement117", (IMP)fn_AccessibilitySharedUISupportPatchedSwiftClassNameChartSonificationContainerView_isAccessibilityElement117 },
        { "CDDCloudKitClient", "valid118", (IMP)fn_CDDCloudKitClient__valid118 },
        { "CDDCloudKitResponse", "supportsSecureCoding119", (IMP)fn_CDDCloudKitResponse_supportsSecureCoding119 },
        { "CDDCloudKitServer_listener", "shouldAcceptNewConnection", (IMP)fn_CDDCloudKitServer_listener_shouldAcceptNewConnection_120 },
        { "CDDCloudKitServerConfiguration", "supportsSecureCoding121", (IMP)fn_CDDCloudKitServerConfiguration_supportsSecureCoding121 },
        { "CTIAddress", "isIPv4Address", (IMP)fn_CTIAddress_isIPv4Address_122 },
        { "CTIAddress", "isIPv6Address", (IMP)fn_CTIAddress_isIPv6Address_123 },
        { "CTIAddress", "isIPValidated", (IMP)fn_CTIAddress_isIPValidated_124 },
        { "CTIAddress", "isUsable125", (IMP)fn_CTIAddress_isUsable125 },
        { "CTIAddress", "isDomain126", (IMP)fn_CTIAddress_isDomain126 },
        { "CTIIAPApi_initializeWithReq_environment_locale_extra", "reprovideDelegate", (IMP)fn_CTIIAPApi_initializeWithReq_environment_locale_extra_reprovideDelegate_127 },
        { "CTIIAPApi", "isIAPEnable128", (IMP)fn_CTIIAPApi_isIAPEnable128 },
        { "CTIIAPApi_validateParams", "delegate", (IMP)fn_CTIIAPApi_validateParams_delegate_129 },
        { "CTIIAPApi_checkBundle", "req", (IMP)fn_CTIIAPApi_checkBundle_req_130 },
        { "CTIIAPApi", "checkBundleVersion131", (IMP)fn_CTIIAPApi_checkBundleVersion131 },
        { "CTIIAPApi", "checkIdcInfo", (IMP)fn_CTIIAPApi_checkIdcInfo_132 },
        { "CTIIAPApi", "isPayReqType", (IMP)fn_CTIIAPApi_isPayReqType_133 },
        { "CTIIAPApi", "isNetReqType", (IMP)fn_CTIIAPApi_isNetReqType_134 },
        { "CTIIAPLoadingView", "isHolding135", (IMP)fn_CTIIAPLoadingView_isHolding135 },
        { "CTIIAPLoadingView", "isShowing136", (IMP)fn_CTIIAPLoadingView_isShowing136 },
        { "CTIIP", "isIPv6137", (IMP)fn_CTIIP_isIPv6137 },
        { "CTIMatchHelper", "isMatchDataEnable138", (IMP)fn_CTIMatchHelper_isMatchDataEnable138 },
        { "CTIMatchHelper", "isMatchDataUsable", (IMP)fn_CTIMatchHelper__isMatchDataUsable_139 },
        { "CTIMatchHelper", "isSameVersion", (IMP)fn_CTIMatchHelper__isSameVersion_140 },
        { "CTIPayTool", "isRiskError", (IMP)fn_CTIPayTool_isRiskError_141 },
        { "CTITimer", "isResignActive142", (IMP)fn_CTITimer_isResignActive142 },
        { "FIROptions", "isEqual", (IMP)fn_FIROptions_isEqual_143 },
        { "FIROptions", "isEqualToOptions", (IMP)fn_FIROptions_isEqualToOptions_144 },
        { "FIROptions", "isMeasurementEnabled145", (IMP)fn_FIROptions_isMeasurementEnabled145 },
        { "FIROptions", "isAnalyticsCollectionExplicitlySet146", (IMP)fn_FIROptions_isAnalyticsCollectionExplicitlySet146 },
        { "FIROptions", "isAnalyticsCollectionEnabled147", (IMP)fn_FIROptions_isAnalyticsCollectionEnabled147 },
        { "FIROptions", "isAnalyticsCollectionDeactivated148", (IMP)fn_FIROptions_isAnalyticsCollectionDeactivated148 },
        { "FIROptions", "usingOptionsFromDefaultPlist149", (IMP)fn_FIROptions_usingOptionsFromDefaultPlist149 },
        { "FIROptions", "isEditingLocked150", (IMP)fn_FIROptions_isEditingLocked150 },
        { "GACAppCheckSettings", "isTokenAutoRefreshEnabled151", (IMP)fn_GACAppCheckSettings_isTokenAutoRefreshEnabled151 },
        { "GNLCacheManager", "isSingleton152", (IMP)fn_GNLCacheManager_isSingleton152 },
        { "GNLReport", "isReportValidated153", (IMP)fn_GNLReport_isReportValidated153 },
        { "GNLReport", "isErrorReport154", (IMP)fn_GNLReport_isErrorReport154 },
        { "HALB_TailspinImpl", "enableTailspinSync155", (IMP)fn_HALB_TailspinImpl_enableTailspinSync155 },
        { "HALB_TailspinImpl_dumpTailspinSync", "forReason", (IMP)fn_HALB_TailspinImpl_dumpTailspinSync_forReason_156 },
        { "ISAdUnit", "isEqual", (IMP)fn_ISAdUnit_isEqual_157 },
        { "ISAppStoreObject", "showStoreWhenDoneLoading158", (IMP)fn_ISAppStoreObject_showStoreWhenDoneLoading158 },
        { "ISAppStoreObject", "hasAppStorePage159", (IMP)fn_ISAppStoreObject_hasAppStorePage159 },
        { "ISAppStoreObject", "isLoadingStoreInProgress160", (IMP)fn_ISAppStoreObject_isLoadingStoreInProgress160 },
        { "ISAppStoreObject", "shouldCancelLoading161", (IMP)fn_ISAppStoreObject_shouldCancelLoading161 },
        { "ISApplicationSettings", "shouldUseIDFV162", (IMP)fn_ISApplicationSettings_shouldUseIDFV162 },
        { "ISApplicationSettings", "isExternalArmEventsEnabled163", (IMP)fn_ISApplicationSettings_isExternalArmEventsEnabled163 },
        { "JSContext", "includesNativeCallStackWhenReportingExceptions164", (IMP)fn_JSContext__includesNativeCallStackWhenReportingExceptions164 },
        { "JSContext", "remoteInspectionEnabled165", (IMP)fn_JSContext__remoteInspectionEnabled165 },
        { "JSScript", "cacheBytecodeWithError", (IMP)fn_JSScript_cacheBytecodeWithError_167 },
        { "JSScript", "writeCache", (IMP)fn_JSScript_writeCache_168 },
        { "JSScript", "isUsingBytecodeCache169", (IMP)fn_JSScript_isUsingBytecodeCache169 },
        { "JSValue_safari", "isThenable170", (IMP)fn_JSValue_safari_isThenable170 },
        { "JSValue", "isUndefined171", (IMP)fn_JSValue_isUndefined171 },
        { "JSValue", "hasProperty", (IMP)fn_JSValue_hasProperty_172 },
        { "JSValue", "isNumber173", (IMP)fn_JSValue_isNumber173 },
        { "JSValue", "isBoolean174", (IMP)fn_JSValue_isBoolean174 },
        { "JSValue", "isNull175", (IMP)fn_JSValue_isNull175 },
        { "JSValue", "isObject176", (IMP)fn_JSValue_isObject176 },
        { "JSValue", "toBool177", (IMP)fn_JSValue_toBool177 },
        { "JSValue", "deleteProperty", (IMP)fn_JSValue_deleteProperty_178 },
        { "JSValue", "isString179", (IMP)fn_JSValue_isString179 },
        { "JSValue", "isSymbol180", (IMP)fn_JSValue_isSymbol180 },
        { "JSValue", "isArray181", (IMP)fn_JSValue_isArray181 },
        { "JSValue", "isDate182", (IMP)fn_JSValue_isDate182 },
        { "JSValue", "isEqualWithTypeCoercionToObject", (IMP)fn_JSValue_isEqualWithTypeCoercionToObject_183 },
        { "JSValue", "isEqualToObject", (IMP)fn_JSValue_isEqualToObject_184 },
        { "JSValue", "isInstanceOf", (IMP)fn_JSValue_isInstanceOf_185 },
        { "JSVirtualMachine", "isWebThreadAware186", (IMP)fn_JSVirtualMachine_isWebThreadAware186 },
        { "JSVirtualMachine", "isOldExternalObject", (IMP)fn_JSVirtualMachine_isOldExternalObject_187 },
        { "MPAVAuxiliaryDevice", "isPlaying188", (IMP)fn_MPAVAuxiliaryDevice_isPlaying188 },
        { "NSCloudKitMirroringDelegate_checkAndCreateDirectoryAtURL_wipeIfExists", "error", (IMP)fn_NSCloudKitMirroringDelegate_checkAndCreateDirectoryAtURL_wipeIfExists_error_189 },
        { "NSCloudKitMirroringDelegate", "isFirstPartyContainerIdentifier", (IMP)fn_NSCloudKitMirroringDelegate_isFirstPartyContainerIdentifier_190 },
        { "NSCloudKitMirroringDelegate_checkIfContentsOfStore_matchContentsOfStore", "error", (IMP)fn_NSCloudKitMirroringDelegate_checkIfContentsOfStore_matchContentsOfStore_error_191 },
        { "NSCloudKitMirroringDelegate_validateManagedObjectModel_forUseWithStoreWithDescription", "error", (IMP)fn_NSCloudKitMirroringDelegate_validateManagedObjectModel_forUseWithStoreWithDescription_error_192 },
        { "NSCloudKitMirroringDelegateOptions", "useEncryptedStorage193", (IMP)fn_NSCloudKitMirroringDelegateOptions_useEncryptedStorage193 },
        { "NSCloudKitMirroringDelegateOptions", "preserveLegacyRecordMetadataBehavior194", (IMP)fn_NSCloudKitMirroringDelegateOptions_preserveLegacyRecordMetadataBehavior194 },
        { "NSCloudKitMirroringDelegateOptions", "useDeviceToDeviceEncryption195", (IMP)fn_NSCloudKitMirroringDelegateOptions_useDeviceToDeviceEncryption195 },
        { "NSCloudKitMirroringDelegateOptions", "automaticallyDownloadFileBackedFutures196", (IMP)fn_NSCloudKitMirroringDelegateOptions_automaticallyDownloadFileBackedFutures196 },
        { "NSCloudKitMirroringDelegateOptions", "initializeSchema197", (IMP)fn_NSCloudKitMirroringDelegateOptions_initializeSchema197 },
        { "NSCloudKitMirroringDelegateOptions", "automaticallyScheduleImportAndExportOperations198", (IMP)fn_NSCloudKitMirroringDelegateOptions_automaticallyScheduleImportAndExportOperations198 },
        { "NSCloudKitMirroringDelegatePreJazzkonMetadata", "isEqual", (IMP)fn_NSCloudKitMirroringDelegatePreJazzkonMetadata_isEqual_199 },
        { "NSCloudKitMirroringDelegateSetupRequestOptions", "fromNotification200", (IMP)fn_NSCloudKitMirroringDelegateSetupRequestOptions_fromNotification200 },
        { "NSCloudKitMirroringRequestOptions", "allowsCellularAccess201", (IMP)fn_NSCloudKitMirroringRequestOptions_allowsCellularAccess201 },
        { "NSConstraintCacheKey", "isEqual", (IMP)fn_NSConstraintCacheKey_isEqual_202 },
        { "NSFetchIndexElementDescription", "supportsSecureCoding203", (IMP)fn_NSFetchIndexElementDescription_supportsSecureCoding203 },
        { "NSFetchIndexElementDescription", "isAscending204", (IMP)fn_NSFetchIndexElementDescription_isAscending204 },
        { "NSFetchIndexElementDescription", "isEqual", (IMP)fn_NSFetchIndexElementDescription_isEqual_205 },
        { "NSFetchedResultsController", "performFetch", (IMP)fn_NSFetchedResultsController_performFetch_206 },
        { "NSManagedImmutableObject", "isGeneratedClass", (IMP)fn_NSManagedImmutableObject__isGeneratedClass_1207 },
        { "NSManagedImmutableObject", "isGeneratedClass208", (IMP)fn_NSManagedImmutableObject__isGeneratedClass208 },
        { "NSManagedImmutableObject", "respondsToSelector", (IMP)fn_NSManagedImmutableObject_respondsToSelector_209 },
        { "NSMigrationManager", "canMigrateWithMappingModel", (IMP)fn_NSMigrationManager__canMigrateWithMappingModel_210 },
        { "NSMigrationManager_migrateStoreFromURL_type_options_withMappingModel_toDestinationURL_destinationType_destinationOptions", "error", (IMP)fn_NSMigrationManager_migrateStoreFromURL_type_options_withMappingModel_toDestinationURL_destinationType_destinationOptions_error_211 },
        { "NSMigrationManager", "usesStoreSpecificMigrationManager212", (IMP)fn_NSMigrationManager_usesStoreSpecificMigrationManager212 },
        { "NSPersistentCloudKitContainerOptions", "useEncryptedStorage213", (IMP)fn_NSPersistentCloudKitContainerOptions_useEncryptedStorage213 },
        { "NSPersistentCloudKitContainerOptions", "useDeviceToDeviceEncryption214", (IMP)fn_NSPersistentCloudKitContainerOptions_useDeviceToDeviceEncryption214 },
        { "NSPersistentHistoryToken", "supportsSecureCoding215", (IMP)fn_NSPersistentHistoryToken_supportsSecureCoding215 },
        { "NSPersistentStoreDescription", "isReadOnly216", (IMP)fn_NSPersistentStoreDescription_isReadOnly216 },
        { "NSPersistentStoreDescription", "shouldAddStoreAsynchronously217", (IMP)fn_NSPersistentStoreDescription_shouldAddStoreAsynchronously217 },
        { "NSPersistentStoreDescription", "shouldMigrateStoreAutomatically218", (IMP)fn_NSPersistentStoreDescription_shouldMigrateStoreAutomatically218 },
        { "NSPersistentStoreDescription", "shouldInvokeCompletionHandlerConcurrently219", (IMP)fn_NSPersistentStoreDescription_shouldInvokeCompletionHandlerConcurrently219 },
        { "NSPersistentStoreDescription", "usesPersistentHistoryTracking220", (IMP)fn_NSPersistentStoreDescription_usesPersistentHistoryTracking220 },
        { "NSPersistentStoreDescription", "isEqual", (IMP)fn_NSPersistentStoreDescription_isEqual_221 },
        { "NSPersistentStoreDescription", "shouldInferMappingModelAutomatically222", (IMP)fn_NSPersistentStoreDescription_shouldInferMappingModelAutomatically222 },
        { "NSPropertyMapping", "supportsSecureCoding223", (IMP)fn_NSPropertyMapping_supportsSecureCoding223 },
        { "NSPropertyMapping", "isEqual", (IMP)fn_NSPropertyMapping_isEqual_224 },
        { "NSPropertyTransform", "supportsSecureCoding225", (IMP)fn_NSPropertyTransform_supportsSecureCoding225 },
        { "NSPropertyTransform", "isEqual", (IMP)fn_NSPropertyTransform_isEqual_226 },
        { "NSSQLAttributeTrigger", "isEqualToExtension", (IMP)fn_NSSQLAttributeTrigger_isEqualToExtension_227 },
        { "NSSQLAttributeTrigger", "validate", (IMP)fn_NSSQLAttributeTrigger_validate_228 },
        { "NSSQLKeypathTriggerAttributeExtension", "isEqualToExtension", (IMP)fn_NSSQLKeypathTriggerAttributeExtension_isEqualToExtension_229 },
        { "NSSQLKeypathTriggerAttributeExtension", "validate", (IMP)fn_NSSQLKeypathTriggerAttributeExtension_validate_230 },
        { "NSSQLLocationAttributeRTreeExtension", "isEqualToExtension", (IMP)fn_NSSQLLocationAttributeRTreeExtension_isEqualToExtension_231 },
        { "NSSQLLocationAttributeRTreeExtension", "validate", (IMP)fn_NSSQLLocationAttributeRTreeExtension_validate_232 },
        { "NSSQLSubqueryExpressionIntermediatePredicateVisitor", "checkPredicate", (IMP)fn_NSSQLSubqueryExpressionIntermediatePredicateVisitor_checkPredicate_233 },
        { "NSSQLiteInPlaceMigrationManager", "canMigrateWithMappingModel", (IMP)fn_NSSQLiteInPlaceMigrationManager__canMigrateWithMappingModel_234 },
        { "NSSQLiteInPlaceMigrationManager_migrateStoreFromURL_type_options_withMappingModel_toDestinationURL_destinationType_destinationOptions", "error", (IMP)fn_NSSQLiteInPlaceMigrationManager_migrateStoreFromURL_type_options_withMappingModel_toDestinationURL_destinationType_destinationOptions_error_235 },
        { "PFCloudKitExportContext_checkForObjectsNeedingExportInStore_andReturnCount_withManagedObjectContext", "error", (IMP)fn_PFCloudKitExportContext_checkForObjectsNeedingExportInStore_andReturnCount_withManagedObjectContext_error_236 },
        { "PFCloudKitExportContext_processAnalyzedHistoryInStore_inManagedObjectContext", "error", (IMP)fn_PFCloudKitExportContext_processAnalyzedHistoryInStore_inManagedObjectContext_error_237 },
        { "PFCloudKitHistoryAnalyzer", "isPrivateTransaction", (IMP)fn_PFCloudKitHistoryAnalyzer_isPrivateTransaction_238 },
        { "PFCloudKitHistoryAnalyzer", "isPrivateTransactionAuthor", (IMP)fn_PFCloudKitHistoryAnalyzer_isPrivateTransactionAuthor_239 },
        { "PFCloudKitHistoryAnalyzer", "isPrivateContextName", (IMP)fn_PFCloudKitHistoryAnalyzer_isPrivateContextName_240 },
        { "PFCloudKitHistoryAnalyzer_processTransaction_withContext", "error", (IMP)fn_PFCloudKitHistoryAnalyzer_processTransaction_withContext_error_241 },
        { "PFCloudKitHistoryAnalyzerContext", "reset", (IMP)fn_PFCloudKitHistoryAnalyzerContext_reset_242 },
        { "PFCloudKitHistoryAnalyzerContext_processChange", "error", (IMP)fn_PFCloudKitHistoryAnalyzerContext_processChange_error_243 },
        { "PFCloudKitHistoryAnalyzerContext", "finishProcessing", (IMP)fn_PFCloudKitHistoryAnalyzerContext_finishProcessing_244 },
        { "PFCloudKitHistoryAnalyzerContext_resetStateForObjectID", "error", (IMP)fn_PFCloudKitHistoryAnalyzerContext_resetStateForObjectID_error_245 },
        { "PFCloudKitStoreComparer", "ensureContentsMatch", (IMP)fn_PFCloudKitStoreComparer_ensureContentsMatch_246 },
        { "PFCloudKitStoreComparer_ensureContentsOfStore_matchContentsOfStore", "error", (IMP)fn_PFCloudKitStoreComparer_ensureContentsOfStore_matchContentsOfStore_error_247 },
        { "PFCloudKitStoreComparer_compareContentOfStore_toStore", "error", (IMP)fn_PFCloudKitStoreComparer_compareContentOfStore_toStore_error_248 },
        { "PFCloudKitStoreComparer_compareDatabaseScopeAndIdentityInStore_toStore", "error", (IMP)fn_PFCloudKitStoreComparer_compareDatabaseScopeAndIdentityInStore_toStore_error_249 },
        { "PFCloudKitStoreComparer_compareObjectsInStore_toStore", "error", (IMP)fn_PFCloudKitStoreComparer_compareObjectsInStore_toStore_error_250 },
        { "PFCloudKitStoreComparer_compareAttributesOnObject_toObject", "error", (IMP)fn_PFCloudKitStoreComparer_compareAttributesOnObject_toObject_error_251 },
        { "PFCloudKitStoreComparer_isValue_equalToValue", "forAttribute", (IMP)fn_PFCloudKitStoreComparer_isValue_equalToValue_forAttribute_252 },
        { "PFCloudKitStoreComparer_validateValue_againstOtherValue", "forIgnoredAttribute", (IMP)fn_PFCloudKitStoreComparer_validateValue_againstOtherValue_forIgnoredAttribute_253 },
        { "PFCloudKitStoreComparer_compareRelationshipsOfRecordID_withStoreObject_andOtherObject", "error", (IMP)fn_PFCloudKitStoreComparer_compareRelationshipsOfRecordID_withStoreObject_andOtherObject_error_254 },
        { "PFCloudKitStoreComparer_ensureStoresAgreeOnCloudKitTables", "error", (IMP)fn_PFCloudKitStoreComparer_ensureStoresAgreeOnCloudKitTables_error_255 },
        { "PFCloudKitStoreComparer_compareCloudKitMetadataOfStore_toStore", "error", (IMP)fn_PFCloudKitStoreComparer_compareCloudKitMetadataOfStore_toStore_error_256 },
        { "PFCloudKitStoreComparer_ensureMoveReceiptsMatchForStore_otherStore", "error", (IMP)fn_PFCloudKitStoreComparer_ensureMoveReceiptsMatchForStore_otherStore_error_257 },
        { "PFCloudKitStoreComparer_ensureMirroredRelationshipsMatchForStore_otherStore", "error", (IMP)fn_PFCloudKitStoreComparer_ensureMirroredRelationshipsMatchForStore_otherStore_error_258 },
        { "PFCloudKitStoreComparer", "onlyCompareSharedZones259", (IMP)fn_PFCloudKitStoreComparer_onlyCompareSharedZones259 },
        { "PFHistoryAnalyzer_processTransaction_withContext", "error", (IMP)fn_PFHistoryAnalyzer_processTransaction_withContext_error_260 },
        { "PFHistoryAnalyzerContext", "reset", (IMP)fn_PFHistoryAnalyzerContext_reset_261 },
        { "PFHistoryAnalyzerContext_processChange", "error", (IMP)fn_PFHistoryAnalyzerContext_processChange_error_262 },
        { "PFHistoryAnalyzerContext", "finishProcessing", (IMP)fn_PFHistoryAnalyzerContext_finishProcessing_263 },
        { "PFHistoryAnalyzerContext_resetStateForObjectID", "error", (IMP)fn_PFHistoryAnalyzerContext_resetStateForObjectID_error_264 },
        { "PFHistoryAnalyzerContext_processTransaction", "error", (IMP)fn_PFHistoryAnalyzerContext_processTransaction_error_265 },
        { "PFMirroredManyToManyRelationship", "isValidMirroredRelationshipRecord:values", (IMP)fn_PFMirroredManyToManyRelationship__isValidMirroredRelationshipRecord_values_266 },
        { "PFMirroredManyToManyRelationship_updateRelationshipValueUsingImportContext_andManagedObjectContext", "error", (IMP)fn_PFMirroredManyToManyRelationship_updateRelationshipValueUsingImportContext_andManagedObjectContext_error_267 },
        { "PFMirroredManyToManyRelationshipV2", "isValidMirroredRelationshipRecord:values", (IMP)fn_PFMirroredManyToManyRelationshipV2__isValidMirroredRelationshipRecord_values_268 },
        { "PFMirroredOneToManyRelationship_updateRelationshipValueUsingImportContext_andManagedObjectContext", "error", (IMP)fn_PFMirroredOneToManyRelationship_updateRelationshipValueUsingImportContext_andManagedObjectContext_error_269 },
        { "PFMirroredRelationship_isValidMirroredRelationshipRecord", "values", (IMP)fn_PFMirroredRelationship_isValidMirroredRelationshipRecord_values_270 },
        { "PFMirroredRelationship_updateRelationshipValueUsingImportContext_andManagedObjectContext", "error", (IMP)fn_PFMirroredRelationship_updateRelationshipValueUsingImportContext_andManagedObjectContext_error_271 },
        { "PFUbiquityBaseline", "moveToPermanentLocation", (IMP)fn_PFUbiquityBaseline_moveToPermanentLocation_272 },
        { "PFUbiquityBaseline_loadFileFromLocation", "error", (IMP)fn_PFUbiquityBaseline_loadFileFromLocation_error_273 },
        { "PFUbiquityBaseline_writeFileToLocation", "error", (IMP)fn_PFUbiquityBaseline_writeFileToLocation_error_274 },
        { "PFUbiquityBaselineMetadata", "supportsSecureCoding275", (IMP)fn_PFUbiquityBaselineMetadata_supportsSecureCoding275 },
        { "PFUbiquityBaselineMetadata", "isEqual", (IMP)fn_PFUbiquityBaselineMetadata_isEqual_276 },
        { "PFUbiquityFileCoordinator_shouldRetryForError", "ignoreFile", (IMP)fn_PFUbiquityFileCoordinator_shouldRetryForError_ignoreFile_277 },
        { "PFUbiquityGlobalObjectID", "isEqual", (IMP)fn_PFUbiquityGlobalObjectID_isEqual_278 },
        { "PFUbiquityKnowledgeVector", "supportsSecureCoding279", (IMP)fn_PFUbiquityKnowledgeVector_supportsSecureCoding279 },
        { "PFUbiquityKnowledgeVector", "isEqual", (IMP)fn_PFUbiquityKnowledgeVector_isEqual_280 },
        { "PFUbiquityLocation", "isEqualToURL", (IMP)fn_PFUbiquityLocation_isEqualToURL_281 },
        { "PFUbiquityLocation", "isEqual", (IMP)fn_PFUbiquityLocation_isEqual_282 },
        { "PFUbiquityLogging", "canLogMessageAtLevel", (IMP)fn_PFUbiquityLogging_canLogMessageAtLevel_283 },
        { "PFUbiquityPeerReceipt_loadFileFromLocation", "error", (IMP)fn_PFUbiquityPeerReceipt_loadFileFromLocation_error_284 },
        { "PFUbiquityPeerReceipt_writeFileToLocation", "error", (IMP)fn_PFUbiquityPeerReceipt_writeFileToLocation_error_285 },
        { "PFUbiquityPeerSnapshot", "isEqual", (IMP)fn_PFUbiquityPeerSnapshot_isEqual_286 },
        { "PFUbiquitySafeSaveFile", "moveToPermanentLocation", (IMP)fn_PFUbiquitySafeSaveFile_moveToPermanentLocation_287 },
        { "PFUbiquitySafeSaveFile_loadFileFromLocation", "error", (IMP)fn_PFUbiquitySafeSaveFile_loadFileFromLocation_error_288 },
        { "PFUbiquitySafeSaveFile_writeFileToLocation", "error", (IMP)fn_PFUbiquitySafeSaveFile_writeFileToLocation_error_289 },
        { "PFUbiquitySafeSaveFile", "waitForFileToUpload", (IMP)fn_PFUbiquitySafeSaveFile_waitForFileToUpload_290 },
        { "PFUbiquityToManyConflictDiff", "isEqual", (IMP)fn_PFUbiquityToManyConflictDiff_isEqual_291 },
        { "PFUbiquityTransactionHistoryCache_addTransactionEntry", "error", (IMP)fn_PFUbiquityTransactionHistoryCache_addTransactionEntry_error_292 },
        { "PHASESessionInterfaceImpl_setInputMuteStateFromCallbackOnSession_clientToken", "isMuted", (IMP)fn_PHASESessionInterfaceImpl_setInputMuteStateFromCallbackOnSession_clientToken_isMuted_293 },
        { "PHASESessionInterfaceImpl_setInputMuteStateOnSession_clientToken", "isMuted", (IMP)fn_PHASESessionInterfaceImpl_setInputMuteStateOnSession_clientToken_isMuted_294 },
        { "PKPassKitSwiftUIObjcBridge", "passbookHasBeenDeleted297", (IMP)fn_PKPassKitSwiftUIObjcBridge_passbookHasBeenDeleted297 },
        { "PKPassKitSwiftUIObjcBridge", "didAddPasses", (IMP)fn_PKPassKitSwiftUIObjcBridge_didAddPasses_298 },
        { "SLDatabase", "save", (IMP)fn_SLDatabase_save_299 },
        { "SLFacebookAlbum", "supportsSecureCoding300", (IMP)fn_SLFacebookAlbum_supportsSecureCoding300 },
        { "SLMicroBlogUserRecord", "supportsSecureCoding301", (IMP)fn_SLMicroBlogUserRecord_supportsSecureCoding301 },
        { "SLRemoteSession", "clientHasEntitlement", (IMP)fn_SLRemoteSession_clientHasEntitlement_302 },
        { "SLServiceListener", "verifyAuthorizationForConnection", (IMP)fn_SLServiceListener__verifyAuthorizationForConnection_303 },
        { "SLServiceListener_listener", "shouldAcceptNewConnection", (IMP)fn_SLServiceListener_listener_shouldAcceptNewConnection_304 },
        { "SLURLPreviewGenerator_webView_shouldStartLoadWithRequest", "navigationType", (IMP)fn_SLURLPreviewGenerator_webView_shouldStartLoadWithRequest_navigationType_305 },
        { "SLYahooWebClient", "supportsSecureCoding306", (IMP)fn_SLYahooWebClient_supportsSecureCoding306 },
        { "SSAHelperMethods", "isIphoneAppOnIpadDevice307", (IMP)fn_SSAHelperMethods_isIphoneAppOnIpadDevice307 },
        { "SSAHelperMethods", "isStringExistAndNotEmpty", (IMP)fn_SSAHelperMethods_isStringExistAndNotEmpty_308 },
        { "SSAHelperMethods_areKeysExistInDictionary", "keys", (IMP)fn_SSAHelperMethods_areKeysExistInDictionary_keys_309 },
        { "SSCoreHapticsPlayer_playWithOptions_completionCallbackToken", "error", (IMP)fn_SSCoreHapticsPlayer_playWithOptions_completionCallbackToken_error_310 },
        { "SSEOrientationContext", "isWindowOrientationOverrided311", (IMP)fn_SSEOrientationContext_isWindowOrientationOverrided311 },
        { "TVCReportInfo", "reporting312", (IMP)fn_TVCReportInfo_reporting312 },
        { "WTFWebFileManagerDelegate_fileManager_shouldProceedAfterError_movingItemAtURL", "toURL", (IMP)fn_WTFWebFileManagerDelegate_fileManager_shouldProceedAfterError_movingItemAtURL_toURL_313 },
        { "_AXUIActiveRootWindow_pointInside", "withEvent", (IMP)fn__AXUIActiveRootWindow_pointInside_withEvent_314 },
        { "_AXUIActiveRootWindow", "usesWindowServerHitTesting315", (IMP)fn__AXUIActiveRootWindow__usesWindowServerHitTesting315 },
        { "_AXUIActiveRootWindow", "accessibilityWindowVisible316", (IMP)fn__AXUIActiveRootWindow__accessibilityWindowVisible316 },
        { "_AXUIPassiveRootWindow", "accessibilityElementsHidden317", (IMP)fn__AXUIPassiveRootWindow_accessibilityElementsHidden317 },
        { "_AXUIPassiveRootWindow", "ignoresHitTest318", (IMP)fn__AXUIPassiveRootWindow__ignoresHitTest318 },
        { "_AXUIPassiveRootWindow", "allowsOcclusionDetectionOverride319", (IMP)fn__AXUIPassiveRootWindow__allowsOcclusionDetectionOverride319 },
        { "_AXUIRootWindow", "isSecure320", (IMP)fn__AXUIRootWindow__isSecure320 },
        { "_AXUIRootWindow", "wantsSceneAssociation321", (IMP)fn__AXUIRootWindow__wantsSceneAssociation321 },
        { "_AXUIRootWindow", "isWindowServerHostingManaged322", (IMP)fn__AXUIRootWindow__isWindowServerHostingManaged322 },
        { "_AXUIRootWindow", "shouldAutorotateToInterfaceOrientation", (IMP)fn__AXUIRootWindow__shouldAutorotateToInterfaceOrientation_323 },
        { "_AXUIRootWindow", "keepContextInBackground324", (IMP)fn__AXUIRootWindow_keepContextInBackground324 },
        { "_AXUIRootWindow", "accessibilityIsIsolatedWindow325", (IMP)fn__AXUIRootWindow__accessibilityIsIsolatedWindow325 },
        { "_AXUIRootWindow", "isHandlingFullScreenPresentation326", (IMP)fn__AXUIRootWindow_isHandlingFullScreenPresentation326 },
        { "_AXUIRootWindow", "shouldRespondToDarkModeChanges327", (IMP)fn__AXUIRootWindow_shouldRespondToDarkModeChanges327 },
        { "_AppIntents_UIKitPatchedSwiftClassNameSiriTipUIView", "isPresented328", (IMP)fn__AppIntents_UIKitPatchedSwiftClassNameSiriTipUIView_isPresented328 },
        { "_CDSnapshot", "isEqual", (IMP)fn__CDSnapshot_isEqual_329 },
        { "_CDSnapshot", "tryRetain330", (IMP)fn__CDSnapshot__tryRetain330 },
        { "_CDSnapshot", "isDeallocating331", (IMP)fn__CDSnapshot__isDeallocating331 },
        { "_MapKit_SwiftUIPatchedSwiftClassNameSwiftUIAnnotationView", "wantsViewBasedPositioning332", (IMP)fn__MapKit_SwiftUIPatchedSwiftClassNameSwiftUIAnnotationView__wantsViewBasedPositioning332 },
        { "_NSPersistentHistoryToken", "supportsSecureCoding333", (IMP)fn__NSPersistentHistoryToken_supportsSecureCoding333 },
        { "_NSPersistentHistoryToken", "isEqual", (IMP)fn__NSPersistentHistoryToken_isEqual_334 },
        { "_NSSQLiteStoreMigrator", "annotatesMigrationMetadata335", (IMP)fn__NSSQLiteStoreMigrator__annotatesMigrationMetadata335 },
        { "_PFChangeInfo", "isEqual", (IMP)fn__PFChangeInfo_isEqual_336 },
        { "_PFRequestExecutor", "wait337", (IMP)fn__PFRequestExecutor_wait337 },
        { "_PFRequestExecutor_executeRequest_inContext", "error", (IMP)fn__PFRequestExecutor_executeRequest_inContext_error_338 },
        { "_PFSQLiteSnapshotWrapper", "isEqual", (IMP)fn__PFSQLiteSnapshotWrapper_isEqual_339 },
    };
    const size_t N = sizeof(T) / sizeof(T[0]);
    for (size_t i = 0; i < N; i++) {
        Class c = objc_getClass(T[i].cls);
        if (!c) continue;
        SEL s = sel_registerName(T[i].sel);
        Method mi = class_getInstanceMethod(c, s);
        if (mi) method_setImplementation(mi, T[i].imp);
        Method mc = class_getClassMethod(c, s);
        if (mc) method_setImplementation(mc, T[i].imp);
    }
}

static void* (*GetGameplayInstance)() = (void*(*)())getRealOffset(0x102677BE4);

static void* (*GetLocalPawn)() = (void*(*)())getRealOffset(0x102678DAC);

static bool (*IsAlive)(void*) = (bool(*)(void*))getRealOffset(0x101AA8230);

static void* (*get_PlayerInfo)(void*) = (void*(*)(void*))getRealOffset(0x101A887C8);

static void* (*get_HeadBone)(void*) = (void*(*)(void*))getRealOffset(0x101AA3A44);

static monoString* (*get_NickName)(void*) = (monoString*(*)(void*))getRealOffset(0x1029EB320);

static bool (*get_IsBot)(void*) = (bool(*)(void*))getRealOffset(0x1029F0048);

static bool (*IsRobot)(void*) = (bool(*)(void*))getRealOffset(0x1029F0264);

static void* (*GetComponentTransform)(void*) = (void*(*)(void*))getRealOffset(0x109472B04);


static void (*GetTransformPosition)(void*, Vector3*) = (void(*)(void*, Vector3*))getRealOffset(0x1094F4BE8);

static void* (*GetMainCamera)() = (void*(*)())getRealOffset(0x10946C9EC);

static Matrix4x4 (*GetWorldToCameraMatrix)(void*) = (Matrix4x4(*)(void*))getRealOffset(0x10946B6BC);

static Matrix4x4 (*GetProjectionMatrix)(void*) = (Matrix4x4(*)(void*))getRealOffset(0x10946B7F4);


static float (*GetHealth)(void*) = (float(*)(void*))getRealOffset(0x102471EF4);

static bool (*GetIsFiring)(void*) = (bool (*)(void*))getRealOffset(0x1025FAD38);

static bool (*GetIsAiming)(void*) = (bool (*)(void*))getRealOffset(0x102273AC0);

static void (*setAimRotation)(void*, Quaternion) = (void (*)(void*, Quaternion))getRealOffset(0x101AA45A4);

static Quaternion (*getAimRotation)(void*) = (Quaternion (*)(void*))getRealOffset(0x101D7DA48);


static Matrix4x4 (*GetCameraToWorldMatrix)(void*) = (Matrix4x4(*)(void*))getRealOffset(0x10946B634);


static float* (*get_BlueRadiusDef)()             = (float*(*)())getRealOffset(0x102C8E6AC);

static void   (*set_BlueRadiusDef)(float*)        = (void(*)(float*))getRealOffset(0x102C8E6B4);

static float* (*get_GreenRadiusDef)()             = (float*(*)())getRealOffset(0x102C8E6C0);

static void   (*set_GreenRadiusDef)(float*)        = (void(*)(float*))getRealOffset(0x102C8E6C8);

static float* (*get_YellowRadiusDef)()            = (float*(*)())getRealOffset(0x102C8E6D4);

static void   (*set_YellowRadiusDef)(float*)       = (void(*)(float*))getRealOffset(0x102C8E6DC);


static bool (*YellowCheckRay)(void*, bool*, int, float, float, monoList<Vector3>*, Vector3*, Vector3, Vector3, void*, Vector3, bool) = (bool (*)(void*, bool*, int, float, float, monoList<Vector3>*, Vector3*, Vector3, Vector3, void*, Vector3, bool))getRealOffset(0x102C8F23C);

static bool (*GreenCheckRay)(void*, bool, int, float, float, monoList<Vector3>*, Vector3*, Vector3, Vector3, void*, Vector3)         = (bool (*)(void*, bool, int, float, float, monoList<Vector3>*, Vector3*, Vector3, Vector3, void*, Vector3))getRealOffset(0x102C8F968);

static bool (*BlueCheckRay)(void*, bool*, int, float, float, monoList<Vector3>*, Vector3*, Vector3, Vector3, void*, Vector3)          = (bool (*)(void*, bool*, int, float, float, monoList<Vector3>*, Vector3*, Vector3, Vector3, void*, Vector3))getRealOffset(0x102C8FE44);


static bool  (*SingleLineCheckPhysics)(void*, int, void*, void*, Vector3, Vector3, void*) = (bool (*)(void*, int, void*, void*, Vector3, Vector3, void*))getRealOffset(0x102C4C8B0);

static float    (*GetAccDistance)(void*)           = (float (*)(void*))getRealOffset(0x101500FE0);


static bool              (*IsEnemy)(void*, void*)      = (bool (*)(void*, void*))getRealOffset(0x10246E610);

static monoList<void*>*  (*GetEnemyPawns)()            = (monoList<void*>* (*)())getRealOffset(0x101100D08);

static float             (*get_ShowAccDistance)(void*) = (float (*)(void*))getRealOffset(0x102C677C0);

static void*             (*CreateBulletProjectile)(void*) = (void* (*)(void*))getRealOffset(0x102C8DF50);


static Vector3 (*GetPawnPosition)(void*)          = (Vector3 (*)(void*))getRealOffset(0x1086190E4);

static void*  (*get_LocalPlayer)()                = (void *(*)())getRealOffset(0x10267BD28);

static void*  (*get_PlayerController)(void*)      = (void *(*)(void *))getRealOffset(0x102678C44);

static uint64_t (*GetPlayerId)(void*)             = (uint64_t (*)(void*))getRealOffset(0x106E5A030);

static uint32_t (*get_PlayerID)(void*)            = (uint32_t (*)(void*))getRealOffset(0x1029E6100);

static monoString* (*GetPlayerNickName)(void*)    = (monoString* (*)(void*))getRealOffset(0x10267D49C);

static int    (*GetPlayerLevel)(void*)            = (int (*)(void*))getRealOffset(0x106E790E0);

static int    (*GetDeathCount)(void*)             = (int (*)(void*))getRealOffset(0x10882AA88);

static int    (*GetPlayerRank)(void*)             = (int (*)(void*))getRealOffset(0x106A5F018);


static void   (*set_Game)(void*)                  = (void (*)(void*))getRealOffset(0x102677C4C);

static void*  (*get_MatchGame)()                  = (void *(*)())getRealOffset(0x102677CB8);

static void   (*set_MatchGame)(void*)             = (void (*)(void*))getRealOffset(0x102677D20);

static void*  (*get_LocalPawn_)()                 = (void *(*)())getRealOffset(0x102678DAC);

static void*  (*get_LocalPlayerPawn)()            = (void *(*)())getRealOffset(0x102679010);

struct BoundsData {
    Vector3 center;
    Vector3 extents;
};
static void (*Renderer_INTERNAL_get_bounds)(void*, BoundsData*) = (void(*)(void*, BoundsData*))getRealOffset(0x1094CE524);

static void     (*SwitchView)(void*)              = (void (*)(void*))getRealOffset(0x1044D1C20);

static uint64_t (*get_GamePlayerId)(void*)        = (uint64_t (*)(void*))getRealOffset(0x1029EB3AC);


static void (*set_KillStreak)(void*, int)                     = (void (*)(void*, int))getRealOffset(0x1029F08EC);

static void (*set_ShadowbladeKillStreak)(void*, int)          = (void (*)(void*, int))getRealOffset(0x1029F08FC);

static void (*set_ShadowbladeKillRecordTime)(void*, float)    = (void (*)(void*, float))getRealOffset(0x1029F090C);

static void (*set_DeathCount)(void*, int)                     = (void (*)(void*, int))getRealOffset(0x1029F091C);

static void (*set_Score)(void*, uint32_t)                     = (void (*)(void*, uint32_t))getRealOffset(0x1029F092C);

static void (*set_StreakScore)(void*, uint32_t)               = (void (*)(void*, uint32_t))getRealOffset(0x1029F093C);

static void (*set_DisplayedKillScore)(void*, uint32_t)        = (void (*)(void*, uint32_t))getRealOffset(0x1029F094C);

static void (*set_Health)(void*, float)                       = (void (*)(void*, float))getRealOffset(0x101AA449C);


static void (*set_IsFireExtraBullet)(void*, bool)             = (void (*)(void*, bool))getRealOffset(0x102C41D68);

static void (*set_IsMultiHitGun)(void*, bool)                 = (void (*)(void*, bool))getRealOffset(0x102C41D80);

static void (*set_MaxThroughWall)(void*, int)                 = (void (*)(void*, int))getRealOffset(0x102C7A2B4);

static void (*set_PVEPenetrationDamageModifier)(void*, float) = (void (*)(void*, float))getRealOffset(0x102C7A110);


static float (*get_MoveSpeedScale)(void*)                     = (float (*)(void *))getRealOffset(0x1029F35C8);

static void  (*set_MoveSpeedScale)(void*, float)              = (void (*)(void *, float))getRealOffset(0x1029F35D0);

static void  (*set_JumpHeight)(void*, float)                  = (void (*)(void *, float))getRealOffset(0x101B17644);

static void  (*set_CanSkyFly)(void*, bool)                    = (void (*)(void*, bool))getRealOffset(0x10179C3B4);

static void  (*set_CanPickUpWeapon)(void*, bool)              = (void (*)(void*, bool))getRealOffset(0x10265ED18);

static void  (*set_CurrentTotalRevivalCoinCount)(void*, uint32_t) = (void (*)(void*, uint32_t))getRealOffset(0x105D17E5C);

static void  (*set_CurrentFreeRevivalCoinCount)(void*, uint32_t)  = (void (*)(void*, uint32_t))getRealOffset(0x105D17E64);


static void (*set_IsInvisible)(void*, bool)         = (void (*)(void*, bool))getRealOffset(0x1029F0754);

static void (*set_IsInInvisibleState)(void*, bool)  = (void (*)(void*, bool))getRealOffset(0x1029F0764);

static void (*set_HasInvisibleManAround)(void*, bool)= (void (*)(void*, bool))getRealOffset(0x1029F0774);

static void (*set_Visible)(void*, bool)             = (void (*)(void*, bool))getRealOffset(0x10249A150);

static void (*SetHidden)(void*, bool, int)          = (void (*)(void*, bool, int))getRealOffset(0x101AB75D8);

static void (*ClearHidden)(void*)                   = (void (*)(void*))getRealOffset(0x1024FDD40);

static void (*RefreshHidden)(void*)                 = (void (*)(void*))getRealOffset(0x1024FE708);

static void (*set_IsClientFakeRole)(void*, bool)    = (void (*)(void*, bool))getRealOffset(0x1029E5E50);

static void (*set_IsOnline)(void*, bool)            = (void (*)(void*, bool))getRealOffset(0x1029EFFF4);

static void (*set_IsBot)(void*, bool)               = (void (*)(void*, bool))getRealOffset(0x1029F0048);

static void (*set_IsNPC)(void*, bool)               = (void (*)(void*, bool))getRealOffset(0x1029F001C);


static bool  (*get_IsWinPlayer)()                   = (bool (*)())getRealOffset(0x10267ECD0);

static bool (*get_IsOnline)(void*)                  = (bool (*)(void*))getRealOffset(0x1029EFFEC);

static void* (*get_CurrentWeapon)(void*)            = (void*(*)(void*))getRealOffset(0x101A7A008);

static void (*SetFireDir_Pawn)(void*, Vector3)      = (void (*)(void*, Vector3))getRealOffset(0x1013AB464);

static bool (*get_IsJumpingUp)(void*)               = (bool (*)(void*))getRealOffset(0x101B17684);

static bool (*get_IsJumpingActive)(void*)           = (bool (*)(void*))getRealOffset(0x101AC4F90);

static bool (*get_IsSkyFly)(void*)                  = (bool (*)(void*))getRealOffset(0x101AA711C);

static bool (*get_IsSprinting)(void*)               = (bool (*)(void*))getRealOffset(0x1029F36FC);


static int  (*get_MoveState)(void*)                  = (int (*)(void*))getRealOffset(0x1029F389C);

static bool (*get_IsCrouching)(void*)                = (bool (*)(void*))getRealOffset(0x101AA7208);

static bool (*get_IsProneing)(void*)                 = (bool (*)(void*))getRealOffset(0x101AA24BC);

static bool (*get_IsStanding)(void*)                 = (bool (*)(void*))getRealOffset(0x101AA7210);

static bool (*get_IsClimbing)(void*)                 = (bool (*)(void*))getRealOffset(0x101AA70B4);

static bool (*get_IsSkydiving)(void*)                = (bool (*)(void*))getRealOffset(0x101A79EE0);

static bool (*get_IsFalling)(void*)                  = (bool (*)(void*))getRealOffset(0x101AA712C);

static bool (*get_IsSwimming)(void*)                 = (bool (*)(void*))getRealOffset(0x101AA77B4);

static bool (*get_IsClimbWall)(void*)                = (bool (*)(void*))getRealOffset(0x101B12574);

static Quaternion (*get_AimRotation_Pawn)(void*)     = (Quaternion (*)(void*))getRealOffset(0x101AA44CC);

static bool (*get_IsDead)(void*)                     = (bool (*)(void*))getRealOffset(0x1029EB0D8);

static bool (*get_IsMonster)(void*)                  = (bool (*)(void*))getRealOffset(0x1029F00B8);

static bool (*get_IsNPC)(void*)                      = (bool (*)(void*))getRealOffset(0x1029F0024);

static bool (*get_IsHuman)(void*)                    = (bool (*)(void*))getRealOffset(0x1029F002C);

static bool (*get_IsRequestVehicle)(void*)           = (bool (*)(void*))getRealOffset(0x1029EB4C0);

static bool (*get_IsDriver)(void*)                   = (bool (*)(void*))getRealOffset(0x1029EB540);

static void* (*GetPawn)(void*, uint32_t)             = (void*(*)(void*, uint32_t))getRealOffset(0x10267DFA4);

static void  (*PlayerInfo_set_Health)(void*, float)  = (void(*)(void*, float))getRealOffset(0x1029F3234);

static void  (*PlayerInfo_set_MaxHealth)(void*, float) = (void(*)(void*, float))getRealOffset(0x1029F323C);

static bool  (*get_GodFlag)(void*)                   = (bool(*)(void*))getRealOffset(0x1029F0C34);

static void  (*set_GodFlag)(void*, bool)             = (void(*)(void*, bool))getRealOffset(0x1029F0C3C);

static void* (*get_PawnTakeDamageComponent)(void*)   = (void*(*)(void*))getRealOffset(0x101B04610);

static void* (*get_ExecutionPawnComponent)(void*)    = (void*(*)(void*))getRealOffset(0x101AAEC98);

static void  (*SetDisableBeExecuted)(void*, bool)    = (void(*)(void*, bool))getRealOffset(0x102626E3C);

static void* (*get_FireComponent)(void*)             = (void*(*)(void*))getRealOffset(0x1020A9B10);

static void  (*RequestBeginExecution)(uint32_t, Vector3, Quaternion, uint32_t, Vector3, Quaternion, int, int, int) =
    (void(*)(uint32_t, Vector3, Quaternion, uint32_t, Vector3, Quaternion, int, int, int))getRealOffset(0x1055108C0);
static void  (*RequestDoExecution)(uint32_t, uint32_t, int, int) =
    (void(*)(uint32_t, uint32_t, int, int))getRealOffset(0x105510D88);

enum PlayerMoveState {
    ePMS_Walk = 0, ePMS_Jump = 1, ePMS_Squat = 2, ePMS_Fly = 3,
    ePMS_ClimbLadder = 4, ePMS_ClimbMantle = 5, ePMS_ClimbOver = 6,
    ePMS_Skydiving = 7, ePMS_InVehicle = 8, ePMS_Lie = 9,
    ePMS_Swimming = 10, ePMS_ClimbWall = 11, ePMS_Skyfly = 12,
    ePMS_Graprush = 13, ePMS_Sliding = 14, ePMS_Fightoff = 15
};

static void* (*Animator_GetBoneTransform)(void*, int) = (void*(*)(void*, int))getRealOffset(0x10945EED4);

static void* (*get_PawnSwitchRoleComponent)(void*)    = (void*(*)(void*))getRealOffset(0x101B046A0);

static void* (*Get3PAvatarGOAnimator)(void*)          = (void*(*)(void*))getRealOffset(0x1069680FC);

enum HumanBodyBones {
    HBB_Hips         = 0,  HBB_LeftUpperLeg  = 1,  HBB_RightUpperLeg = 2,
    HBB_LeftLowerLeg = 3,  HBB_RightLowerLeg = 4,  HBB_LeftFoot      = 5,
    HBB_RightFoot    = 6,  HBB_Spine         = 7,  HBB_Chest         = 8,
    HBB_Neck         = 9,  HBB_Head          = 10, HBB_LeftShoulder  = 11,
    HBB_RightShoulder= 12, HBB_LeftUpperArm  = 13, HBB_RightUpperArm = 14,
    HBB_LeftLowerArm = 15, HBB_RightLowerArm = 16, HBB_LeftHand      = 17,
    HBB_RightHand    = 18, HBB_UpperChest    = 54
};


static void (*set_NickName_il2cpp)(void*, monoString*) = (void(*)(void*, monoString*))getRealOffset(0x1029EB328);


static void (*EM3Fire_Call)(void*, void*, Vector3, int) = (void(*)(void*, void*, Vector3, int))getRealOffset(0x102C677C8);

static void (*RequestEM3LockFire)(uint32_t, uint8_t, Vector3, Vector3) = (void(*)(uint32_t, uint8_t, Vector3, Vector3))getRealOffset(0x105508028);

constexpr uint64_t OFFSET_ENEMY_LIST = 0x178;
constexpr uint64_t OFFSET_ENEMY_INFO = 0x5C8;
constexpr uint64_t OFFSET_HEAD_BONE = 0x310;
constexpr uint64_t OFFSET_SPINE_BONE = 0x1E18;
constexpr uint64_t OFFSET_NECK_BONE = 0x1E20;
constexpr uint64_t OFFSET_HIPS_BONE = 0x1E28;
constexpr uint64_t OFFSET_LEFT_ANKLE = 0x1E30;
constexpr uint64_t OFFSET_RIGHT_ANKLE = 0x1E38;

static void install_ban_bypass() {
    MemoryPatch::createWithHex(
        (uintptr_t)getRealOffset(0x101842150),
        "20008052C0035FD6").Modify();

    MemoryPatch::createWithHex(
        (uintptr_t)getRealOffset(0x1018421CC),
        "C0035FD6").Modify();

    MemoryPatch::createWithHex(
        (uintptr_t)getRealOffset(0x10193073C),
        "C0035FD6").Modify();

    MemoryPatch::createWithHex(
        (uintptr_t)getRealOffset(0x10193090C),
        "420000B45F0000B900008052C0035FD6").Modify();

    MemoryPatch::createWithHex(
        (uintptr_t)getRealOffset(0x10554C9C8),
        "C0035FD6").Modify();

    MemoryPatch::createWithHex(
        (uintptr_t)getRealOffset(0x10554CC50),
        "C0035FD6").Modify();

    MemoryPatch::createWithHex(
        (uintptr_t)getRealOffset(0x1018B7634),
        "20008052C0035FD6").Modify();

    MemoryPatch::createWithHex(
        (uintptr_t)getRealOffset(0x1018B779C),
        "C0035FD6").Modify();

    MemoryPatch::createWithHex(
        (uintptr_t)getRealOffset(0x1018B76B0),
        "C0035FD6").Modify();
}

static void performUnbind(void) {
    @try {
        NSUserDefaults *def = [NSUserDefaults standardUserDefaults];
        NSDictionary *all = [def dictionaryRepresentation];
        for (NSString *k in all.allKeys) {
            NSString *kl = k.lowercaseString;
            if ([kl containsString:@"device"] || [kl containsString:@"udid"] ||
                [kl containsString:@"guid"]   || [kl containsString:@"uuid"] ||
                [kl containsString:@"bind"]   || [kl containsString:@"serial"] ||
                [kl containsString:@"machine"]|| [kl containsString:@"hwid"]) {
                [def removeObjectForKey:k];
            }
        }
        [def synchronize];
        NSArray *secClasses = @[(__bridge id)kSecClassGenericPassword,
                                (__bridge id)kSecClassInternetPassword,
                                (__bridge id)kSecClassKey];
        for (id sc in secClasses) {
            NSDictionary *spec = @{(__bridge id)kSecClass: sc};
            SecItemDelete((__bridge CFDictionaryRef)spec);
        }
    } @catch (...) {}
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW,(int64_t)(0.3*NSEC_PER_SEC)),
                   dispatch_get_main_queue(), ^{ exit(0); });
}

static void apply_unbind(void* playerInfo) {
    if (!playerInfo || !CheatState::enable_unbind) return;
    @try { *(bool*)((uint64_t)playerInfo + 0xFC) = false; } @catch (...) {}
}


static inline bool IsValidPointer(void* ptr);


static bool RateLimitMs(int slot, uint64_t ms) {
    static uint64_t lastTick[16] = {};
    static mach_timebase_info_data_t tb = {};
    if (tb.denom == 0) mach_timebase_info(&tb);
    uint64_t now = mach_absolute_time();
    uint64_t nowNs = now * tb.numer / tb.denom;
    uint64_t lastNs = lastTick[slot] * tb.numer / tb.denom;
    if (nowNs - lastNs >= ms * 1000000ULL) {
        lastTick[slot] = now;
        return true;
    }
    return false;
}

static char g_spoofNick[64] = {0};


static monoString* CreateMonoString(const char* utf8) {
    if (!utf8 || !utf8[0]) return nullptr;
    NSString *ns = [NSString stringWithUTF8String:utf8];
    if (!ns || ns.length == 0) return nullptr;

    NSUInteger len = ns.length;
    
    size_t allocSize = 8 + 8 + 4 + 4 + (len + 1) * sizeof(uint16_t);
    uint8_t* buf = (uint8_t*)calloc(1, allocSize);
    if (!buf) return nullptr;

    
    
    
    @try {
        
        
        
        if (GetLocalPawn && get_PlayerInfo && get_NickName) {
            void* lp = GetLocalPawn();
            if (lp) {
                void* pi = get_PlayerInfo(lp);
                if (pi) {
                    monoString* src = get_NickName(pi);
                    if (src) {
                        
                        *(void**)buf = *(void**)src;
                    }
                }
            }
        }
    } @catch (...) {}

    
    *(int32_t*)(buf + 16) = (int32_t)len;

    
    uint16_t* chars = (uint16_t*)(buf + 20);
    for (NSUInteger i = 0; i < len; i++) {
        chars[i] = (uint16_t)[ns characterAtIndex:i];
    }
    chars[len] = 0;  

    return (monoString*)buf;
}

static void apply_nick_spoof(void* playerInfo) {
    if (!playerInfo || !CheatState::enable_nick_spoof || g_spoofNick[0] == 0) return;
    if (!set_NickName_il2cpp) return;
    @try {
        monoString* ms = CreateMonoString(g_spoofNick);
        if (ms) set_NickName_il2cpp(playerInfo, ms);
    } @catch (...) {}
}

static inline Vector3 GetPlayerLocation(void* player);
static inline Vector3 GetBoneLocation(void* transform);


static void* GetWeaponFireComp(void* weapon) {
    if (!IsValidPointer(weapon)) return nullptr;
    void* fc = nullptr;
    @try {
        
        if (get_FireComponent) fc = get_FireComponent(weapon);
        if (IsValidPointer(fc)) return fc;
        
        void* listPtr = *(void**)((uint64_t)weapon + 0x150);
        if (!IsValidPointer(listPtr)) return nullptr;
        
        void* item0 = *(void**)((uint64_t)listPtr + 0x20);
        if (IsValidPointer(item0)) return item0;
    } @catch (...) {}
    return nullptr;
}

static float GetBulletInitSpeed(void* pawn) {
    if (!IsValidPointer(pawn)) return 800.0f;
    @try {
        if (!get_CurrentWeapon) return 800.0f;
        void* weapon = get_CurrentWeapon(pawn);
        if (!IsValidPointer(weapon)) return 800.0f;
        void* fc = GetWeaponFireComp(weapon);
        if (!IsValidPointer(fc)) return 800.0f;
        float spd = *(float*)((uint64_t)fc + 0x220);
        if (spd > 10.0f && spd < 10000.0f) return spd;
    } @catch (...) {}
    return 800.0f;
}

static const char* GetWeaponDisplayName(void* weapon) {
    if (!IsValidPointer(weapon)) return nullptr;
    @try {
        void* weapData = *(void**)((uint64_t)weapon + 0x2A8);
        if (!IsValidPointer(weapData)) return nullptr;
        monoString* actorType = *(monoString**)((uint64_t)weapData + 0x88);
        if (!IsValidPointer(actorType) || actorType->length <= 0) return nullptr;
        
        static char buf[64];
        int len = actorType->length < 63 ? actorType->length : 63;
        
        for (int i = 0; i < len; i++) {
            uint16_t ch = actorType->chars[i];
            buf[i] = (ch < 128) ? (char)ch : '?';
        }
        buf[len] = '\0';
        return buf[0] ? buf : nullptr;
    } @catch (...) {}
    return nullptr;
}


static inline bool IsValidPointer(void* ptr) {
    if (ptr == nullptr) return false;
    uint64_t addr = (uint64_t)ptr;
    if (addr < 0x100000000 || addr > 0x200000000000) return false;
    return true;
}


static void apply_player_mods() {
    void* localPawn = nullptr;
    @try { localPawn = GetLocalPawn(); } @catch (...) {}
    if (!localPawn || !IsValidPointer(localPawn)) return;

    void* pInfo = nullptr;
    @try { pInfo = get_PlayerInfo(localPawn); } @catch (...) {}

    if (pInfo && IsValidPointer(pInfo)) {
        apply_unbind(pInfo);
        apply_nick_spoof(pInfo);
    }
}

static inline Vector3 GetPlayerLocation(void* player) {
    if (!IsValidPointer(player)) return Vector3::Zero();
    Vector3 loc = Vector3::Zero();
    @try {
        void* transform = GetComponentTransform(player);
        if (IsValidPointer(transform)) GetTransformPosition(transform, &loc);
    } @catch (...) {}
    return loc;
}

static inline Vector3 GetBoneLocation(void* transform) {
    if (!IsValidPointer(transform)) return Vector3::Zero();
    Vector3 loc = Vector3::Zero();
    @try {
        GetTransformPosition(transform, &loc);
    } @catch (...) {}
    return loc;
}

static int CheckEnemyVisibility(void* localPlayer, void* enemyPtr,
                                 Vector3 localPos, Vector3 enemyPos) {
    if (!IsValidPointer(localPlayer) || !IsValidPointer(enemyPtr)) return 0;

    Vector3 enemyCenter = { enemyPos.x, enemyPos.y + 0.9f, enemyPos.z };

    @try {
        if (getAimRotation) {
            Quaternion enemyRot = getAimRotation(enemyPtr);

            Vector3 ef;
            ef.x = 2.0f*(enemyRot.X*enemyRot.Z + enemyRot.W*enemyRot.Y);
            ef.y = 2.0f*(enemyRot.Y*enemyRot.Z - enemyRot.W*enemyRot.X);
            ef.z = 1.0f - 2.0f*(enemyRot.X*enemyRot.X + enemyRot.Y*enemyRot.Y);
            Vector3 toLocal = { localPos.x - enemyCenter.x,
                                localPos.y - enemyCenter.y,
                                localPos.z - enemyCenter.z };
            float len = sqrtf(toLocal.x*toLocal.x + toLocal.y*toLocal.y + toLocal.z*toLocal.z);
            if (len > 0.01f) {
                toLocal.x /= len; toLocal.y /= len; toLocal.z /= len;
                float dot = ef.x*toLocal.x + ef.y*toLocal.y + ef.z*toLocal.z;
                if (dot < -0.1f) return 2;
            }
        }
    } @catch (...) {}

    @try {
        if (GreenCheckRay) {
            Vector3 hitPoint = {0,0,0};
            bool losHit = GreenCheckRay(nullptr, false, 0,
                                        0.0f, 0.0f,
                                        nullptr, &hitPoint,
                                        localPos, enemyCenter,
                                        nullptr, enemyCenter);
            if (losHit) return 1;
        }
    } @catch (...) {}

    @try {
        if (SingleLineCheckPhysics) {
            bool blocked = SingleLineCheckPhysics(nullptr, 0,
                                                  nullptr, nullptr,
                                                  localPos, enemyCenter,
                                                  nullptr);
            if (!blocked) return 1;
        }
    } @catch (...) {}

    return 0;
}

static Vector3 GetAnimatorBonePos(void* enemyPawn, int bone) {
    if (!IsValidPointer(enemyPawn)) return Vector3::Zero();
    @try {
        if (!get_PawnSwitchRoleComponent || !Get3PAvatarGOAnimator || !Animator_GetBoneTransform)
            return Vector3::Zero();
        void* switchComp = get_PawnSwitchRoleComponent(enemyPawn);
        if (!IsValidPointer(switchComp)) return Vector3::Zero();
        void* animator = Get3PAvatarGOAnimator(switchComp);
        if (!IsValidPointer(animator)) return Vector3::Zero();
        void* boneTransform = Animator_GetBoneTransform(animator, bone);
        if (!IsValidPointer(boneTransform)) return Vector3::Zero();
        return GetBoneLocation(boneTransform);
    } @catch (...) {
        return Vector3::Zero();
    }
}

static inline Matrix4x4 GetViewMatrix() {
    void* cam = nullptr;
    @try {
        cam = GetMainCamera();
    } @catch (...) {}
    return IsValidPointer(cam) ? GetWorldToCameraMatrix(cam) : Matrix4x4();
}

static inline Matrix4x4 GetProjMatrix() {
    void* cam = nullptr;
    @try {
        cam = GetMainCamera();
    } @catch (...) {}
    return IsValidPointer(cam) ? GetProjectionMatrix(cam) : Matrix4x4();
}

static inline Vector4 MultiplyPoint(Vector3 p, Matrix4x4 mv) {
    return Vector4(
        p.x * mv[0][0] + p.y * mv[1][0] + p.z * mv[2][0] + mv[3][0],
        p.x * mv[0][1] + p.y * mv[1][1] + p.z * mv[2][1] + mv[3][1],
        p.x * mv[0][2] + p.y * mv[1][2] + p.z * mv[2][2] + mv[3][2],
        p.x * mv[0][3] + p.y * mv[1][3] + p.z * mv[2][3] + mv[3][3]
    );
}

static inline Vector4 MultiplyProject(Vector4 v, Matrix4x4 proj) {
    return Vector4(
        v.X * proj[0][0] + v.Y * proj[1][0] + v.Z * proj[2][0] + v.W * proj[3][0],
        v.X * proj[0][1] + v.Y * proj[1][1] + v.Z * proj[2][1] + v.W * proj[3][1],
        v.X * proj[0][2] + v.Y * proj[1][2] + v.Z * proj[2][2] + v.W * proj[3][2],
        v.X * proj[0][3] + v.Y * proj[1][3] + v.Z * proj[2][3] + v.W * proj[3][3]
    );
}

static inline Vector3 NormalizeVector(Vector4 v) {
    if (v.W == 0.0f) return Vector3::Zero();
    return Vector3(v.X / v.W, v.Y / v.W, v.Z / v.W);
}

static inline Vector2 WorldToScreen(Vector3 n) {
    return Vector2(
        (kWidth / 2.0f * n.x) + (n.x + kWidth / 2.0f),
        -(kHeight / 2.0f * n.y) + (n.y + kHeight / 2.0f)
    );
}

static inline NSString* GetNSString(monoString* str) {
    if (!IsValidPointer(str) || str->length <= 0 || str->chars[0] == 0) return @"";
    @try {
        return [[NSString alloc] initWithCharacters:(const unichar*)str->chars length:str->length];
    } @catch (...) {
        return @"";
    }
}


static inline bool ContainsArabic(NSString* s) {
    if (!s || s.length == 0) return false;
    for (NSUInteger i = 0; i < s.length; i++) {
        unichar c = [s characterAtIndex:i];
        if ((c >= 0x0600 && c <= 0x06FF) ||
            (c >= 0x0750 && c <= 0x077F) ||
            (c >= 0xFB50 && c <= 0xFEFF)) {
            return true;
        }
    }
    return false;
}


static inline std::string PrepareESPName(NSString* name) {
    if (!name || name.length == 0) return "???";
    if (!ContainsArabic(name)) {
        const char* utf8 = name.UTF8String;
        return utf8 ? utf8 : "???";
    }
    @try {
        
        NSMutableAttributedString* attr = [[NSMutableAttributedString alloc]
            initWithString:name];
        NSRange all = NSMakeRange(0, name.length);
        [attr addAttribute:NSWritingDirectionAttributeName
                     value:@[@(NSWritingDirectionRightToLeft | NSTextWritingDirectionOverride)]
                     range:all];
        
        NSMutableString* rev = [NSMutableString stringWithCapacity:name.length];
        NSUInteger len = name.length;
        for (NSUInteger i = len; i > 0; ) {
            NSRange r = [name rangeOfComposedCharacterSequenceAtIndex:i - 1];
            [rev appendString:[name substringWithRange:r]];
            i = r.location;
        }
        const char* utf8 = rev.UTF8String;
        return utf8 ? utf8 : name.UTF8String;
    } @catch (...) {
        const char* utf8 = name.UTF8String;
        return utf8 ? utf8 : "???";
    }
}

static inline bool GetEnemyLabel(float Distance, void* enemyInfo, NSString** labelLine) {
    if (!IsValidPointer(enemyInfo) || !labelLine) return false;
    int distM = (int)Distance;
    monoString* mNick = nullptr;
    @try {
        mNick = get_NickName(enemyInfo);
    } @catch (...) {}
    NSString* nameEnemy = IsValidPointer(mNick) ? GetNSString(mNick) : @"";
    bool isBot = false;
    @try {
        isBot = (get_IsBot && get_IsBot(enemyInfo)) || (IsRobot && IsRobot(enemyInfo));
    } @catch (...) {}

    bool isBound = false;
    @try { isBound = *(bool*)((uint64_t)enemyInfo + 0xFC); } @catch (...) {}

    NSString* bindTag = isBound ? @"[BND]" : @"";
    NSString* label = isBot ? @"BOT" : (nameEnemy.length > 0 ? nameEnemy : @"???");
    *labelLine = [NSString stringWithFormat:@"%@%@ [%dm]", bindTag, label, distM];
    return true;
}

static inline ImU32 GetPoseColor(void* enemyInfo, void* enemyPawn, ImU32 baseColor) {
    if (!IsValidPointer(enemyInfo)) return baseColor;
    @try {
        int ms = get_MoveState ? get_MoveState(enemyInfo) : 0;
        switch (ms) {
            case ePMS_Lie:         return IM_COL32(255, 140,   0, 255);
            case ePMS_Squat:       return IM_COL32(180, 255,  60, 255);
            case ePMS_Jump:        return IM_COL32(  0, 220, 255, 255);
            case ePMS_Swimming:    return IM_COL32( 30, 100, 255, 255);
            case ePMS_InVehicle:   return IM_COL32(200,  60, 255, 255);
            case ePMS_Skydiving:   return IM_COL32(160, 220, 255, 255);
            case ePMS_Skyfly:      return IM_COL32(160, 220, 255, 255);
            case ePMS_Fly:         return IM_COL32(160, 220, 255, 255);
            case ePMS_ClimbLadder:
            case ePMS_ClimbMantle:
            case ePMS_ClimbOver:
            case ePMS_ClimbWall:   return IM_COL32( 60, 220, 180, 255);
            case ePMS_Sliding:     return IM_COL32(255, 180, 220, 255);
            case ePMS_Graprush:    return IM_COL32(255, 220,  60, 255);
            default: break;
        }
        if (IsValidPointer(enemyPawn)) {
            if (get_IsProneing  && get_IsProneing(enemyPawn))   return IM_COL32(255, 140,   0, 255);
            if (get_IsCrouching && get_IsCrouching(enemyPawn))  return IM_COL32(180, 255,  60, 255);
            if (get_IsSwimming  && get_IsSwimming(enemyPawn))   return IM_COL32( 30, 100, 255, 255);
            if (get_IsSkydiving && get_IsSkydiving(enemyPawn))  return IM_COL32(160, 220, 255, 255);
            if (get_IsSkyFly    && get_IsSkyFly(enemyPawn))     return IM_COL32(160, 220, 255, 255);
            if (get_IsJumpingUp && get_IsJumpingUp(enemyPawn))  return IM_COL32(  0, 220, 255, 255);
            if (get_IsClimbing  && get_IsClimbing(enemyPawn))   return IM_COL32( 60, 220, 180, 255);
            if (get_IsClimbWall && get_IsClimbWall(enemyPawn))  return IM_COL32( 60, 220, 180, 255);
            if (get_IsFalling   && get_IsFalling(enemyPawn))    return IM_COL32(  0, 220, 255, 255);
        }
    } @catch (...) {}
    return baseColor;
}

static inline NSString* GetCharTypeLabel(void* enemyInfo) {
    if (!IsValidPointer(enemyInfo)) return @"";
    @try {
        if (get_IsMonster && get_IsMonster(enemyInfo)) {
            uint16_t monRole = *(uint16_t*)((uint64_t)enemyInfo + 0x2A6);
            if (monRole != 0) return @"[MON]";
            return @"[ZOM]";
        }
        if (get_IsNPC && get_IsNPC(enemyInfo)) return @"[NPC]";
        bool isBot = false;
        if (get_IsBot) isBot = get_IsBot(enemyInfo);
        if (!isBot && IsRobot) isBot = IsRobot(enemyInfo);
        if (!isBot) {
            bool mRobot = *(bool*)((uint64_t)enemyInfo + 0x2AC);
            if (mRobot) isBot = true;
        }
        if (isBot) return @"BOT";
        if (get_IsHuman && get_IsHuman(enemyInfo)) return @"";
    } @catch (...) {}
    return @"";
}

static inline void DrawOffScreenArrow(ImDrawList* dl, Vector3 enemyWorldPos,
                                       Vector3 localWorldPos, ImU32 color,
                                       float screenW, float screenH) {
    if (!dl) return;
    Vector3 dir = {enemyWorldPos.x - localWorldPos.x,
                   0,
                   enemyWorldPos.z - localWorldPos.z};
    float len = sqrtf(dir.x * dir.x + dir.z * dir.z);
    if (len < 1.0f) return;
    dir.x /= len; dir.z /= len;

    void* cam = nullptr;
    @try { cam = GetMainCamera(); } @catch (...) {}
    if (!IsValidPointer(cam)) return;
    Matrix4x4 vm = GetWorldToCameraMatrix(cam);

    float camFwdX = -vm[2][0];
    float camFwdZ = -vm[2][2];
    float camRightX = vm[0][0];
    float camRightZ = vm[0][2];

    float fwd  = dir.x * camFwdX + dir.z * camFwdZ;
    float rght = dir.x * camRightX + dir.z * camRightZ;

    float angle = atan2f(rght, fwd);

    float margin = 40.0f;
    float cX = screenW * 0.5f;
    float cY = screenH * 0.5f;
    float radiusX = cX - margin;
    float radiusY = cY - margin;

    float ax = cX + radiusX * sinf(angle);
    float ay = cY - radiusY * cosf(angle);

    float arrowSize = 14.0f;
    float perpX = -cosf(angle);
    float perpY = -sinf(angle);
    float tipX = cX + (radiusX + arrowSize) * sinf(angle);
    float tipY = cY - (radiusY + arrowSize) * cosf(angle);
    float baseX = ax;
    float baseY = ay;

    ImVec2 tip(tipX, tipY);
    ImVec2 left(baseX + perpX * arrowSize * 0.5f, baseY + perpY * arrowSize * 0.5f);
    ImVec2 right(baseX - perpX * arrowSize * 0.5f, baseY - perpY * arrowSize * 0.5f);
    dl->AddTriangleFilled(tip, left, right, color);
    dl->AddTriangle(tip, left, right, IM_COL32(0,0,0,200), 1.5f);
}

static inline void DrawPlayerCard(ImDrawList* dl, void* enemyInfo, float midX, float topY,
                                   float distance, ImU32 espColor, void* enemyPawn = nullptr) {
    if (!dl || !IsValidPointer(enemyInfo)) return;

    NSString* nameStr = @"???";
    uint32_t pid = 0;
    bool isBot = false;

    @try {
        monoString* mNick = get_NickName ? get_NickName(enemyInfo) : nullptr;
        if (IsValidPointer(mNick)) nameStr = GetNSString(mNick);
    } @catch (...) {}

    @try {
        if (get_PlayerID) pid = get_PlayerID(enemyInfo);
    } @catch (...) {}

    @try {
        if (get_IsBot) isBot = get_IsBot(enemyInfo);
        if (!isBot && IsRobot) isBot = IsRobot(enemyInfo);
        if (!isBot) isBot = *(bool*)((uint64_t)enemyInfo + 0x2AC);
    } @catch (...) {}

    bool isBound = false;
    @try { isBound = *(bool*)((uint64_t)enemyInfo + 0xFC); } @catch (...) {}

    NSString* displayName = isBot ? @"BOT" : (nameStr.length > 0 ? nameStr : @"???");
    NSString* idLine = [NSString stringWithFormat:@"ID: %u  %dm", pid, (int)distance];
    if (isBound) idLine = [NSString stringWithFormat:@"[BND] ID: %u  %dm", pid, (int)distance];

    
    const char* cWeapon = nullptr;
    if (CheatState::show_weapon_names && IsValidPointer(enemyPawn)) {
        @try {
            void* weapon = get_CurrentWeapon ? get_CurrentWeapon(enemyPawn) : nullptr;
            if (IsValidPointer(weapon)) cWeapon = GetWeaponDisplayName(weapon);
        } @catch (...) {}
    }

    
    std::string nameStorage = PrepareESPName(displayName);
    const char* cName = nameStorage.c_str();
    const char* cId   = idLine.UTF8String;
    if (!cName || cName[0] == '\0') cName = "???";
    if (!cId)   cId   = "";

    float fs1 = 13.0f;
    float fs2 = 10.5f;
    float fs3 = 9.5f;
    ImVec2 szName   = ImGui::CalcTextSize(cName);
    ImVec2 szId     = ImGui::CalcTextSize(cId);
    ImVec2 szWeapon = cWeapon ? ImGui::CalcTextSize(cWeapon) : ImVec2(0,0);

    
    float maxW = szName.x > szId.x ? szName.x : szId.x;
    float cardW = maxW + 10.0f;
    float cardH = fs1 + fs2 + 8.0f;
    float cardX = midX - cardW * 0.5f;
    float cardY = topY - cardH - 5.0f;

    ImU32 bgColor   = IM_COL32(10, 10, 10, 160);
    ImU32 borderCol = espColor;

    dl->AddRectFilled(ImVec2(cardX, cardY), ImVec2(cardX + cardW, cardY + cardH),
                      bgColor, 3.0f);
    dl->AddRect(ImVec2(cardX, cardY), ImVec2(cardX + cardW, cardY + cardH),
                borderCol, 3.0f, 0, 1.2f);

    ImU32 shadow = IM_COL32(0, 0, 0, 220);
    float nx = cardX + (cardW - szName.x) * 0.5f;
    float ny = cardY + 3.0f;
    dl->AddText(_espFont, fs1, ImVec2(nx - 1, ny),     shadow, cName);
    dl->AddText(_espFont, fs1, ImVec2(nx + 1, ny),     shadow, cName);
    dl->AddText(_espFont, fs1, ImVec2(nx,     ny - 1), shadow, cName);
    dl->AddText(_espFont, fs1, ImVec2(nx,     ny + 1), shadow, cName);
    dl->AddText(_espFont, fs1, ImVec2(nx,     ny),     espColor, cName);

    float ix = cardX + (cardW - szId.x) * 0.5f;
    float iy = cardY + fs1 + 4.0f;
    dl->AddText(_espFont, fs2, ImVec2(ix - 1, iy),     shadow, cId);
    dl->AddText(_espFont, fs2, ImVec2(ix + 1, iy),     shadow, cId);
    dl->AddText(_espFont, fs2, ImVec2(ix,     iy),     IM_COL32(200, 200, 200, 230), cId);

    
    if (cWeapon) {
        float wx = midX - szWeapon.x * 0.5f;
        float wy = cardY + cardH + 2.0f;   
        dl->AddText(_espFont, fs3, ImVec2(wx - 1, wy), shadow, cWeapon);
        dl->AddText(_espFont, fs3, ImVec2(wx + 1, wy), shadow, cWeapon);
        dl->AddText(_espFont, fs3, ImVec2(wx,     wy), IM_COL32(255, 220, 80, 230), cWeapon);
    }
}

static inline NSString* BuildEnemyInfoLine(void* enemyInfo, void* enemyPawn, float distance) {
    if (!IsValidPointer(enemyInfo)) return @"";
    NSMutableString* line = [NSMutableString new];

    {
        NSString* typeTag = GetCharTypeLabel(enemyInfo);
        if (typeTag.length > 0) [line appendFormat:@"%@ ", typeTag];
    }

    return line;
}

static inline int CheckBoneVisibility(void* localPlayer, Vector3 localPos, Vector3 boneWorldPos) {
    if (!IsValidPointer(localPlayer)) return 0;
    @try {
        if (GreenCheckRay) {
            Vector3 hitPoint = {0,0,0};
            bool losHit = GreenCheckRay(nullptr, false, 0,
                                        0.0f, 0.0f,
                                        nullptr, &hitPoint,
                                        localPos, boneWorldPos,
                                        nullptr, boneWorldPos);
            if (losHit) return 1;
        }
    } @catch (...) {}
    @try {
        if (SingleLineCheckPhysics) {
            bool blocked = SingleLineCheckPhysics(nullptr, 0,
                                                  nullptr, nullptr,
                                                  localPos, boneWorldPos,
                                                  nullptr);
            if (!blocked) return 1;
        }
    } @catch (...) {}
    return 0;
}

static inline ImU32 VisibilityToColor(int vis) {
    switch (vis) {
        case 1:  return IM_COL32(0, 255, 0, 255);
        case 2:  return IM_COL32(255, 255, 0, 255);
        default: return IM_COL32(255, 0, 0, 255);
    }
}

static inline NSString* GetLocalDisplayName() {
    if (CheatState::enable_nick_spoof && g_spoofNick[0] != 0) {
        return [NSString stringWithUTF8String:g_spoofNick];
    }
    void* localPawn = nullptr;
    @try { localPawn = GetLocalPawn(); } @catch (...) {}
    if (!IsValidPointer(localPawn)) return @"You";
    void* pInfo = nullptr;
    @try { pInfo = get_PlayerInfo(localPawn); } @catch (...) {}
    if (!IsValidPointer(pInfo)) return @"You";
    monoString* mNick = nullptr;
    @try { mNick = get_NickName(pInfo); } @catch (...) {}
    return IsValidPointer(mNick) ? GetNSString(mNick) : @"You";
}

typedef enum {
    Lang_English,
    Lang_Arabic,
    Lang_Farsi
} Language;

static Language currentLang = Lang_Arabic;

void SaveSettings() {
    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
    [defaults setBool:CheatState::show_visual forKey:@"esp_visual"];
    [defaults setBool:CheatState::stream_mode forKey:@"esp_stream"];
    [defaults setBool:CheatState::enable_r6x9 forKey:@"esp_r6x9"];
    [defaults setBool:CheatState::show_boxes forKey:@"esp_box"];
    [defaults setBool:CheatState::show_health forKey:@"esp_hp"];
    [defaults setBool:CheatState::show_lines forKey:@"esp_line"];
    [defaults setBool:CheatState::enable_ray_color forKey:@"esp_ray"];
    [defaults setBool:CheatState::show_skeleton_lines forKey:@"esp_skel"];
    [defaults setBool:CheatState::show_nickname forKey:@"esp_nick"];
    [defaults setBool:CheatState::show_distance_tag forKey:@"esp_dist"];
    [defaults setBool:CheatState::show_bot_tag forKey:@"esp_bot"];
    [defaults setBool:CheatState::show_offscreen_arrows forKey:@"esp_arrows"];
    [defaults setFloat:CheatState::distanceValue forKey:@"esp_range"];
    [defaults setInteger:CheatState::line_mode forKey:@"esp_line_pos"];
    [defaults setBool:CheatState::enable_assist forKey:@"aim_enable"];
    [defaults setBool:CheatState::enable_fov_circle forKey:@"aim_fov"];
    [defaults setInteger:CheatState::assist_fov_mode forKey:@"aim_fov_mode"];
    [defaults setInteger:CheatState::assist_target_bone forKey:@"aim_bone"];
    [defaults setFloat:CheatState::fov_radius forKey:@"aim_fov_size"];
    [defaults setFloat:CheatState::assist_smoothness forKey:@"aim_smooth"];
    [defaults setFloat:CheatState::max_distance forKey:@"aim_dist"];
    [defaults setInteger:CheatState::assist_trigger forKey:@"aim_trigger"];
    [defaults setBool:CheatState::enable_unbind forKey:@"mod_unbind"];
    [defaults setBool:CheatState::enable_nick_spoof forKey:@"mod_nickspoof"];
    if (g_spoofNick[0]) {
        [defaults setObject:[NSString stringWithUTF8String:g_spoofNick] forKey:@"mod_nick_text"];
    }
    [defaults setBool:CheatState::show_weapon_names forKey:@"esp_weapon_names"];
    [defaults setBool:CheatState::enable_silent_aim forKey:@"aim_silent"];
    [defaults setBool:CheatState::silent_aim_fov_check forKey:@"aim_silent_fov"];
    [defaults setBool:CheatState::show_radar forKey:@"radar_on"];
    [defaults setBool:CheatState::show_direction_warning forKey:@"dir_warn"];
    [defaults setFloat:CheatState::g_radarOffsetX forKey:@"radar_pos_x"];
    [defaults setFloat:CheatState::g_radarOffsetY forKey:@"radar_pos_y"];
    [defaults setBool:CheatState::g_radarLocked forKey:@"radar_locked"];
    [defaults setInteger:CheatState::g_aim_type forKey:@"aim_type_sel"];
    [defaults setBool:CheatState::g_aim_master forKey:@"aim_master_on"];
    [defaults setInteger:CheatState::g_aim_vis_only forKey:@"aim_vis_only"];
    [defaults setInteger:(NSInteger)currentLang forKey:@"saved_language"];
    [defaults synchronize];
}

void LoadSettings() {
    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
    if ([defaults objectForKey:@"esp_visual"]) {
        CheatState::show_visual = [defaults boolForKey:@"esp_visual"];
        CheatState::stream_mode = [defaults boolForKey:@"esp_stream"];
        CheatState::enable_r6x9 = [defaults boolForKey:@"esp_r6x9"];
        CheatState::show_boxes = [defaults boolForKey:@"esp_box"];
        CheatState::show_health = [defaults boolForKey:@"esp_hp"];
        CheatState::show_lines = [defaults boolForKey:@"esp_line"];
        CheatState::enable_ray_color = [defaults boolForKey:@"esp_ray"];
        CheatState::show_skeleton_lines = [defaults boolForKey:@"esp_skel"];
        CheatState::show_nickname = [defaults boolForKey:@"esp_nick"];
        CheatState::show_distance_tag = [defaults boolForKey:@"esp_dist"];
        CheatState::show_bot_tag = [defaults boolForKey:@"esp_bot"];
        CheatState::show_offscreen_arrows = [defaults boolForKey:@"esp_arrows"];
        float loadedRange = [defaults floatForKey:@"esp_range"];
        if (loadedRange > 0) CheatState::distanceValue = loadedRange;
        CheatState::line_mode = [defaults integerForKey:@"esp_line_pos"];
        CheatState::enable_assist = [defaults boolForKey:@"aim_enable"];
        CheatState::enable_fov_circle = [defaults boolForKey:@"aim_fov"];
        CheatState::assist_fov_mode = [defaults integerForKey:@"aim_fov_mode"];
        CheatState::assist_target_bone = [defaults integerForKey:@"aim_bone"];
        CheatState::assist_trigger = [defaults integerForKey:@"aim_trigger"];
        float loadedFov = [defaults floatForKey:@"aim_fov_size"];
        if (loadedFov > 0) CheatState::fov_radius = loadedFov;
        float loadedSmooth = [defaults floatForKey:@"aim_smooth"];
        if (loadedSmooth > 0) CheatState::assist_smoothness = loadedSmooth;
        float loadedDist = [defaults floatForKey:@"aim_dist"];
        if (loadedDist > 0) CheatState::max_distance = loadedDist;
        CheatState::enable_unbind = [defaults boolForKey:@"mod_unbind"];
        CheatState::enable_nick_spoof = [defaults boolForKey:@"mod_nickspoof"];
        NSString *savedNick = [defaults stringForKey:@"mod_nick_text"];
        if (savedNick.length > 0) {
            strlcpy(g_spoofNick, savedNick.UTF8String, sizeof(g_spoofNick));
        }
        if ([defaults objectForKey:@"saved_language"]) {
            currentLang = (Language)[defaults integerForKey:@"saved_language"];
        }
        CheatState::show_weapon_names = [defaults boolForKey:@"esp_weapon_names"];
        CheatState::enable_silent_aim = [defaults boolForKey:@"aim_silent"];
        CheatState::silent_aim_fov_check = [defaults boolForKey:@"aim_silent_fov"];
        CheatState::show_radar = [defaults boolForKey:@"radar_on"];
        CheatState::show_direction_warning = [defaults boolForKey:@"dir_warn"];

        float savedRX = [defaults floatForKey:@"radar_pos_x"];
        float savedRY = [defaults floatForKey:@"radar_pos_y"];
        if (savedRX > 0 || savedRY > 0) {
            CheatState::g_radarOffsetX = savedRX;
            CheatState::g_radarOffsetY = savedRY;
        }
        if ([defaults objectForKey:@"radar_locked"]) {
            CheatState::g_radarLocked  = [defaults boolForKey:@"radar_locked"];
            CheatState::g_aim_type     = (int)[defaults integerForKey:@"aim_type_sel"];
            CheatState::g_aim_master   = [defaults boolForKey:@"aim_master_on"];
            CheatState::g_aim_vis_only = (int)[defaults integerForKey:@"aim_vis_only"];
        }
    }
}

static NSDictionary *translations;

void InitTranslations() {
    translations = @{
        @"tab_esp":  @{ @(Lang_English): @"1", @(Lang_Arabic): @"1", @(Lang_Farsi): @"1" },
        @"tab_aim":  @{ @(Lang_English): @"2", @(Lang_Arabic): @"2", @(Lang_Farsi): @"2" },
        @"tab_sys":  @{ @(Lang_English): @"5", @(Lang_Arabic): @"5", @(Lang_Farsi): @"5" },
        @"tab_mods": @{ @(Lang_English): @"3", @(Lang_Arabic): @"3", @(Lang_Farsi): @"3" },
        @"tab_radar":@{ @(Lang_English): @"4", @(Lang_Arabic): @"4", @(Lang_Farsi): @"4" },

        @"enable_esp":    @{ @(Lang_English): @"Show Players",      @(Lang_Arabic): @"عرض اللاعبين",      @(Lang_Farsi): @"نمایش بازیکنان" },
        @"enable_stealth":@{ @(Lang_English): @"Stream Mode",        @(Lang_Arabic): @"وضع البث",           @(Lang_Farsi): @"حالت استریم" },
        @"enemy_intel":   @{ @(Lang_English): @"See Through Walls", @(Lang_Arabic): @"رؤية خلف الجدران",  @(Lang_Farsi): @"دیدن از دیوار" },
        @"box":           @{ @(Lang_English): @"Player Box",        @(Lang_Arabic): @"إطار اللاعب",       @(Lang_Farsi): @"کادر بازیکن" },
        @"health":        @{ @(Lang_English): @"Health Bar",        @(Lang_Arabic): @"شريط الصحة",        @(Lang_Farsi): @"نوار سلامت" },
        @"lines":         @{ @(Lang_English): @"Direction Lines",   @(Lang_Arabic): @"خطوط الاتجاه",      @(Lang_Farsi): @"خطوط راهنما" },
        @"lines_pos":     @{ @(Lang_English): @"Line From",         @(Lang_Arabic): @"بداية الخط",        @(Lang_Farsi): @"شروع خط" },
        @"skeleton":      @{ @(Lang_English): @"Draw Skeleton",     @(Lang_Arabic): @"رسم الهيكل",        @(Lang_Farsi): @"رسم اسکلت" },
        @"ray_color":     @{ @(Lang_English): @"LOS Color",          @(Lang_Arabic): @"لون الرؤية",         @(Lang_Farsi): @"رنگ دید" },
        @"nickname":      @{ @(Lang_English): @"Player Card",       @(Lang_Arabic): @"بطاقة اللاعب",      @(Lang_Farsi): @"کارت بازیکن" },
        @"distance_tag":  @{ @(Lang_English): @"Distance",          @(Lang_Arabic): @"المسافة (م)",        @(Lang_Farsi): @"فاصله" },
        @"bot_tag":       @{ @(Lang_English): @"Mark Bots",         @(Lang_Arabic): @"تمييز البوت",       @(Lang_Farsi): @"علامت بات" },
        @"pose_tag":      @{ @(Lang_English): @"Pose Color",        @(Lang_Arabic): @"لون الوضعية",       @(Lang_Farsi): @"رنگ حالت" },
        @"type_tag":      @{ @(Lang_English): @"Show Type",         @(Lang_Arabic): @"نوع الشخصية",       @(Lang_Farsi): @"نوع شخصیت" },
        @"offscreen_arrows":@{ @(Lang_English): @"Edge Arrows",     @(Lang_Arabic): @"أسهم الحواف",       @(Lang_Farsi): @"فلش کناره" },
        @"esp_range":     @{ @(Lang_English): @"View Range",        @(Lang_Arabic): @"مدى الرؤية (م)",    @(Lang_Farsi): @"برد دید" },

        @"enable_aimbot": @{ @(Lang_English): @"Auto Aim",          @(Lang_Arabic): @"تصويب تلقائي",      @(Lang_Farsi): @"هدف خودکار" },
        @"fov_circle":    @{ @(Lang_English): @"Show Aim Circle",   @(Lang_Arabic): @"دائرة التصويب",     @(Lang_Farsi): @"دایره هدف" },
        @"fov_mode":      @{ @(Lang_English): @"Target Mode",       @(Lang_Arabic): @"وضع الاستهداف",     @(Lang_Farsi): @"حالت هدف" },
        @"aim_bone":      @{ @(Lang_English): @"Target Bone",       @(Lang_Arabic): @"العظمة المستهدفة",  @(Lang_Farsi): @"استخوان هدف" },
        @"aim_smooth":    @{ @(Lang_English): @"Smoothness",        @(Lang_Arabic): @"نعومة الحركة",      @(Lang_Farsi): @"نرمی حرکت" },
        @"aim_dist":      @{ @(Lang_English): @"Max Range",         @(Lang_Arabic): @"أقصى مدى",          @(Lang_Farsi): @"حداکثر برد" },
        @"enable_silent_aim": @{ @(Lang_English): @"Silent Aim",    @(Lang_Arabic): @"تصويب خفي",        @(Lang_Farsi): @"هدف پنهان" },
        @"silent_fov_check":  @{ @(Lang_English): @"FOV Limit",     @(Lang_Arabic): @"تحديد الزاوية",    @(Lang_Farsi): @"محدوده FOV" },
        @"aim_trigger_mode":  @{ @(Lang_English): @"Activate On",   @(Lang_Arabic): @"يعمل عند",         @(Lang_Farsi): @"فعال در" },
        @"trig_always":   @{ @(Lang_English): @"Always On",         @(Lang_Arabic): @"دائماً",            @(Lang_Farsi): @"همیشه" },
        @"trig_fire":     @{ @(Lang_English): @"While Shooting",    @(Lang_Arabic): @"عند الطلق",         @(Lang_Farsi): @"هنگام شلیک" },
        @"trig_scope":    @{ @(Lang_English): @"While Scoping",     @(Lang_Arabic): @"عند التكبير",       @(Lang_Farsi): @"هنگام اسکوپ" },

        @"line_top":      @{ @(Lang_English): @"Top of Screen",     @(Lang_Arabic): @"من أعلى الشاشة",   @(Lang_Farsi): @"بالای صفحه" },
        @"line_center":   @{ @(Lang_English): @"Center Screen",     @(Lang_Arabic): @"من وسط الشاشة",    @(Lang_Farsi): @"مرکز صفحه" },
        @"line_bottom":   @{ @(Lang_English): @"Bottom of Screen",  @(Lang_Arabic): @"من أسفل الشاشة",   @(Lang_Farsi): @"پایین صفحه" },
        @"fov_inside":    @{ @(Lang_English): @"Inside",            @(Lang_Arabic): @"داخل الدائرة",      @(Lang_Farsi): @"داخل" },
        @"fov_outside":   @{ @(Lang_English): @"Outside",           @(Lang_Arabic): @"خارج الدائرة",      @(Lang_Farsi): @"خارج" },

        @"enable_unbind": @{ @(Lang_English): @"Remove Bind",       @(Lang_Arabic): @"إزالة ربط الجهاز",  @(Lang_Farsi): @"حذف اتصال" },
        @"enable_nick_spoof": @{ @(Lang_English): @"Fake Name",     @(Lang_Arabic): @"تغيير اسمك",        @(Lang_Farsi): @"اسم مصنوعی" },
        @"show_weapon_names":    @{ @(Lang_English): @"Weapon Names",   @(Lang_Arabic): @"أسماء الأسلحة",      @(Lang_Farsi): @"نام سلاح‌ها" },
        @"show_label_esp":       @{ @(Lang_English): @"Head Label",      @(Lang_Arabic): @"تسمية الرأس",        @(Lang_Farsi): @"برچسب سر" },

        @"enable_radar": @{ @(Lang_English): @"Mini Map",           @(Lang_Arabic): @"الخريطة المصغرة",   @(Lang_Farsi): @"نقشه کوچک" },
        @"radar_names":  @{ @(Lang_English): @"Player Names",       @(Lang_Arabic): @"أسماء اللاعبين",    @(Lang_Farsi): @"نام بازیکنان" },
        @"radar_lines":  @{ @(Lang_English): @"Direction Lines",    @(Lang_Arabic): @"خطوط الاتجاه",      @(Lang_Farsi): @"خطوط راهنما" },
        @"radar_warning":@{ @(Lang_English): @"Danger Alert",       @(Lang_Arabic): @"تنبيه الخطر",       @(Lang_Farsi): @"هشدار خطر" },
        @"radar_distance":@{ @(Lang_English): @"Show Distance",     @(Lang_Arabic): @"إظهار المسافة",     @(Lang_Farsi): @"نمایش فاصله" },
        @"radar_bots":   @{ @(Lang_English): @"Show Bots",          @(Lang_Arabic): @"إظهار البوتات",     @(Lang_Farsi): @"نمایش بات‌ها" },
        @"radar_crosshair":@{ @(Lang_English): @"Center Dot",       @(Lang_Arabic): @"نقطة المركز",       @(Lang_Farsi): @"نقطه مرکز" },
        @"radar_range":  @{ @(Lang_English): @"Map Range",          @(Lang_Arabic): @"نطاق الخريطة (م)",  @(Lang_Farsi): @"برد نقشه" },
        @"radar_scale":  @{ @(Lang_English): @"Map Size",           @(Lang_Arabic): @"حجم الخريطة",       @(Lang_Farsi): @"اندازه نقشه" },
        @"dir_warning":  @{ @(Lang_English): @"Direction Warning",  @(Lang_Arabic): @"تحذير الاتجاه",      @(Lang_Farsi): @"هشدار جهت" },

        @"enable_aim":     @{ @(Lang_English): @"Aim Assist",    @(Lang_Arabic): @"مساعدة التصويب",   @(Lang_Farsi): @"کمک هدف" },
        @"aim_type_lbl":   @{ @(Lang_English): @"Aim Mode",      @(Lang_Arabic): @"نوع التصويب",      @(Lang_Farsi): @"نوع هدف" },
        @"aim_vis_lbl":    @{ @(Lang_English): @"Target Filter",  @(Lang_Arabic): @"فلتر الهدف",       @(Lang_Farsi): @"فیلتر هدف" },
        @"aim_vis_only_s": @{ @(Lang_English): @"Visible Only",   @(Lang_Arabic): @"مرئي فقط",         @(Lang_Farsi): @"فقط مرئی" },
        @"aim_all_s":      @{ @(Lang_English): @"All Enemies",    @(Lang_Arabic): @"جميع الأعداء",     @(Lang_Farsi): @"همه دشمنان" },
        @"radar_card_lbl": @{ @(Lang_English): @"Player Card",    @(Lang_Arabic): @"بطاقة اللاعب",     @(Lang_Farsi): @"کارت بازیکن" },
        @"radar_box_lbl":  @{ @(Lang_English): @"Radar Box",      @(Lang_Arabic): @"إطار الرادار",     @(Lang_Farsi): @"کادر رادار" },
        @"radar_anch_lbl": @{ @(Lang_English): @"Line From",      @(Lang_Arabic): @"خط من",            @(Lang_Farsi): @"خط از" },
        @"r_head":         @{ @(Lang_English): @"Head",           @(Lang_Arabic): @"الرأس",             @(Lang_Farsi): @"سر" },
        @"r_foot":         @{ @(Lang_English): @"Foot",           @(Lang_Arabic): @"القدم",             @(Lang_Farsi): @"پا" },
        @"unbind_confirm": @{ @(Lang_English): @"Reset device ID and restart?", @(Lang_Arabic): @"إعادة تعيين معرف الجهاز وإعادة التشغيل؟", @(Lang_Farsi): @"ریست و ری‌استارت?" },
        @"intro_channel":@{ @(Lang_English): @"Telegram",           @(Lang_Arabic): @"التليجرام",         @(Lang_Farsi): @"تلگرام" }
    };
}

NSString* GetText(NSString* key) {
    if (!translations) InitTranslations();
    NSDictionary *dict = translations[key];
    return dict[@(currentLang)] ?: key;
}

@interface AppAllowedHosts : NSObject
+ (NSSet<NSString *> *)allowedHosts;
@end

@implementation AppAllowedHosts
+ (NSSet<NSString *> *)allowedHosts {
    static NSSet<NSString *> *set;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        set = [NSSet setWithArray:@[
            @"amp-api-edge.apps.apple.com",
            @"amp-account.itunes.apple.com",
            @"pd.itunes.apple.com",
            @"fpinit.itunes.apple.com",
            @"amp-api.apps.apple.com",
            @"amp-api-search-edge.apps.apple.com",
            @"is1-ssl.mzstatic.com",
            @"bag.itunes.apple.com",
            @"entitlements.itunes.apple.com",
            @"stats.gc.apple.com",
            @"ocsp2.apple.com",
            @"profile.gc.apple.com",
            @"friend.gc.apple.com",
            @"inappcheck.itunes.apple.com",
            @"init.gc.apple.com",
            @"ca.iadsdk.apple.com",
            @"west-midas.codm.activision.com",
            @"west-cloudctrl.codm.activision.com",
            @"cdn-1302064167.file.myqcloud.com",
            @"itop.qq.com",
            @"dl.listdl.com",
            @"reportwest-midas.codmwest.com",
            
            @"sg.voice.gcloudcs.com",
            @"harmony-global.voice.gcloudsdk.com",
            @"sg.api.translator.voice.gcloudsdk.com",
            @"hwconfig.gcloudcs.com",
            
            @"activision.itopsdk.com",
            @"pop-sg.itopsdk.com",
            @"sg.msdkfaas.com",
            
            @"api.helpshift.com",
            @"edge.helpshift.com"
        ]];
    });
    return set;
}
@end

@interface AllowlistURLProtocol : NSURLProtocol
@end

@implementation AllowlistURLProtocol {
    NSURLSessionDataTask *_task;
}

+ (BOOL)canInitWithRequest:(NSURLRequest *)request {
    NSURL *url = request.URL;
    if (!url || !url.host) return NO;
    NSString *scheme = url.scheme.lowercaseString;
    if (![scheme isEqualToString:@"http"] && ![scheme isEqualToString:@"https"]) return NO;
    if ([NSURLProtocol propertyForKey:@"AllowlistHandled" inRequest:request]) return NO;
    return YES;
}

+ (NSURLRequest *)canonicalRequestForRequest:(NSURLRequest *)request {
    return request;
}

- (void)startLoading {
    NSURLRequest *original = self.request;
    NSURL *url = original.URL;
    NSString *host = url.host.lowercaseString;
    BOOL allowed = [[AppAllowedHosts allowedHosts] containsObject:host];
    if (!allowed) {
        NSData *fakeData = nil;
        NSInteger statusCode = 200;
        NSString *contentType = @"application/json";
        if ([host containsString:@"ae.iads.unity3d.com"]) {
            statusCode = 204;
            fakeData = [NSData data];
        } else if ([host containsString:@"init.supersonicads.com"]) {
            fakeData = [@"{\"response\":\"\"}" dataUsingEncoding:NSUTF8StringEncoding];
        } else if ([host containsString:@"o-sdk.mediation.unity3d.com"] ||
                   [host containsString:@"gw1.mediation.unity3d.com"]) {
            statusCode = 204;
            fakeData = [NSData data];
        } else if ([host containsString:@"firebaseinstallations.googleapis.com"]) {
            fakeData = [@"{\"token\":\"fake_token\",\"expiresIn\":\"604800s\"}" dataUsingEncoding:NSUTF8StringEncoding];
        } else if ([host containsString:@"app-analytics-services.com"] ||
                   [host containsString:@"app-analytics-services-att.com"]) {
            statusCode = 204;
            fakeData = [NSData data];
        } else if ([host containsString:@"facebook.com"]) {
            fakeData = [@"{\"success\":true}" dataUsingEncoding:NSUTF8StringEncoding];
        } else if ([host containsString:@"crashsight.wetest.net"] ||
                   [host containsString:@"ingest.datax.activision.com"] ||
                   [host containsString:@"cloud.vmp.onezapp.com"] ||
                   [host containsString:@"att.launches.appsflyersdk.com"] ||
                   [host containsString:@"pop-sg.itopsdk.com"] ||
                   [host containsString:@"api.helpshift.com"]) {
            statusCode = 204;
            fakeData = [NSData data];
        } else {
            statusCode = 204;
            fakeData = [NSData data];
        }
        NSHTTPURLResponse *fakeResponse = [[NSHTTPURLResponse alloc] initWithURL:url statusCode:statusCode HTTPVersion:@"HTTP/1.1" headerFields:@{@"Content-Type": contentType}];
        [self.client URLProtocol:self didReceiveResponse:fakeResponse cacheStoragePolicy:NSURLCacheStorageNotAllowed];
        if (fakeData.length) [self.client URLProtocol:self didLoadData:fakeData];
        [self.client URLProtocolDidFinishLoading:self];
        return;
    }
    NSMutableURLRequest *forwardReq = [original mutableCopy];
    [NSURLProtocol setProperty:@YES forKey:@"AllowlistHandled" inRequest:forwardReq];
    NSURLSession *session = [NSURLSession sharedSession];
    _task = [session dataTaskWithRequest:forwardReq completionHandler:^(NSData *data, NSURLResponse *resp, NSError *error) {
        if (error) {
            [self.client URLProtocol:self didFailWithError:error];
            return;
        }
        [self.client URLProtocol:self didReceiveResponse:resp cacheStoragePolicy:NSURLCacheStorageNotAllowed];
        if (data) [self.client URLProtocol:self didLoadData:data];
        [self.client URLProtocolDidFinishLoading:self];
    }];
    [_task resume];
}

- (void)stopLoading {
    [_task cancel];
    _task = nil;
}

@end

static void hook_Facebook() {
    Class cls = NSClassFromString(@"FBSDKAppEvents");
    if (cls) {
        method_setImplementation(class_getClassMethod(cls, NSSelectorFromString(@"logEvent:")),
            imp_implementationWithBlock(^(id self, NSString *event){ }));
        method_setImplementation(class_getClassMethod(cls, NSSelectorFromString(@"logEvent:parameters:")),
            imp_implementationWithBlock(^(id self, NSString *event, NSDictionary *params){ }));
        method_setImplementation(class_getClassMethod(cls, NSSelectorFromString(@"logEvent:valueToSum:parameters:")),
            imp_implementationWithBlock(^(id self, NSString *event, double value, NSDictionary *params){ }));
    }
    cls = NSClassFromString(@"FBSDKSettings");
    if (cls) {
        method_setImplementation(class_getClassMethod(cls, NSSelectorFromString(@"setAppID:")),
            imp_implementationWithBlock(^(id self, NSString *appId){ }));
        method_setImplementation(class_getClassMethod(cls, NSSelectorFromString(@"setClientToken:")),
            imp_implementationWithBlock(^(id self, NSString *token){ }));
    }
    cls = NSClassFromString(@"FBSDKGraphRequest");
    if (cls) {
        method_setImplementation(class_getInstanceMethod(cls, NSSelectorFromString(@"startWithCompletionHandler:")),
            imp_implementationWithBlock(^(id self, id handler){ }));
    }
}

static void hook_Firebase() {
    Class cls = NSClassFromString(@"FIRAnalytics");
    if (cls) {
        method_setImplementation(class_getClassMethod(cls, NSSelectorFromString(@"logEventWithName:parameters:")),
            imp_implementationWithBlock(^(id self, NSString *name, NSDictionary *params){ }));
        method_setImplementation(class_getClassMethod(cls, NSSelectorFromString(@"setUserPropertyString:forName:")),
            imp_implementationWithBlock(^(id self, NSString *value, NSString *name){ }));
        method_setImplementation(class_getClassMethod(cls, NSSelectorFromString(@"setUserID:")),
            imp_implementationWithBlock(^(id self, NSString *userID){ }));
    }
    cls = NSClassFromString(@"FIRConfiguration");
    if (cls) {
        method_setImplementation(class_getClassMethod(cls, NSSelectorFromString(@"sharedInstance")),
            imp_implementationWithBlock(^(id self){ return nil; }));
    }
}

static void hook_AppsFlyer() {
    Class cls = NSClassFromString(@"AppsFlyerTracker");
    if (cls) {
        method_setImplementation(class_getInstanceMethod(cls, NSSelectorFromString(@"trackEvent:withValues:")),
            imp_implementationWithBlock(^(id self, NSString *event, NSDictionary *values){ }));
        method_setImplementation(class_getInstanceMethod(cls, NSSelectorFromString(@"start")),
            imp_implementationWithBlock(^(id self){ }));
        method_setImplementation(class_getInstanceMethod(cls, NSSelectorFromString(@"trackAppLaunch")),
            imp_implementationWithBlock(^(id self){ }));
        method_setImplementation(class_getInstanceMethod(cls, NSSelectorFromString(@"setAppsFlyerDevKey:")),
            imp_implementationWithBlock(^(id self, NSString *key){ }));
        method_setImplementation(class_getInstanceMethod(cls, NSSelectorFromString(@"setAppleAppID:")),
            imp_implementationWithBlock(^(id self, NSString *appId){ }));
    }
}

static void hook_UnityAds() {
    Class cls = NSClassFromString(@"UnityAds");
    if (cls) {
        method_setImplementation(class_getClassMethod(cls, NSSelectorFromString(@"initialize:delegate:testMode:")),
            imp_implementationWithBlock(^(id self, NSString *gameId, id delegate, BOOL testMode){ }));
        method_setImplementation(class_getClassMethod(cls, NSSelectorFromString(@"show:placementId:")),
            imp_implementationWithBlock(^(id self, id viewController, NSString *placementId){ }));
        method_setImplementation(class_getClassMethod(cls, NSSelectorFromString(@"isReady")),
            imp_implementationWithBlock(^BOOL(id self){ return NO; }));
        method_setImplementation(class_getClassMethod(cls, NSSelectorFromString(@"getPlacementState:")),
            imp_implementationWithBlock(^int(id self, NSString *placementId){ return 0; }));
    }
    cls = NSClassFromString(@"IronSource");
    if (cls) {
        method_setImplementation(class_getClassMethod(cls, NSSelectorFromString(@"initWithAppKey:")),
            imp_implementationWithBlock(^(id self, NSString *appKey){ }));
        method_setImplementation(class_getClassMethod(cls, NSSelectorFromString(@"showRewardedVideoWithViewController:")),
            imp_implementationWithBlock(^(id self, id viewController){ }));
    }
}

static void hook_OMID() {
    Class cls = NSClassFromString(@"OMIDSDK");
    if (cls) {
        method_setImplementation(class_getClassMethod(cls, NSSelectorFromString(@"activateWithPartnerName:partnerVersion:")),
            imp_implementationWithBlock(^(id self, NSString *name, NSString *version){ }));
        method_setImplementation(class_getClassMethod(cls, NSSelectorFromString(@"isActive")),
            imp_implementationWithBlock(^BOOL(id self){ return NO; }));
    }
}

static void hook_MSDKMore() {
    Class cls = NSClassFromString(@"MSDKReport");
    if (cls) {
        method_setImplementation(class_getInstanceMethod(cls, NSSelectorFromString(@"reportEvent:")),
            imp_implementationWithBlock(^(id self, id event){ }));
        method_setImplementation(class_getInstanceMethod(cls, NSSelectorFromString(@"reportEvent:withParams:")),
            imp_implementationWithBlock(^(id self, id event, id params){ }));
    }
    cls = NSClassFromString(@"MSDKLogin");
    if (cls) {
        method_setImplementation(class_getInstanceMethod(cls, NSSelectorFromString(@"login:")),
            imp_implementationWithBlock(^(id self, id channel){ }));
    }
}

static void hook_SSEDeviceStatus() {
    Class cls = NSClassFromString(@"SSEDeviceStatus");
    if (!cls) return;
    method_setImplementation(class_getInstanceMethod(cls, NSSelectorFromString(@"isUuidEnabled")), imp_implementationWithBlock(^bool(id _self) { return YES; }));
    method_setImplementation(class_getInstanceMethod(cls, NSSelectorFromString(@"jailBroken")), imp_implementationWithBlock(^bool(id _self) { return NO; }));
}


static void hook_UIScreenCapture() {
    @try {
        Class cls = objc_getClass("UIScreen");
        if (!cls) return;

        
        SEL selCaptured = NSSelectorFromString(@"isCaptured");
        Method m = class_getInstanceMethod(cls, selCaptured);
        if (m) {
            method_setImplementation(m, imp_implementationWithBlock(^BOOL(id _self) {
                return NO;  
            }));
        }

        
        SEL selExternal = NSSelectorFromString(@"capturedByExternalDisplay");
        Method m2 = class_getInstanceMethod(cls, selExternal);
        if (m2) {
            method_setImplementation(m2, imp_implementationWithBlock(^BOOL(id _self) {
                return NO;
            }));
        }
    } @catch (...) {}
}

static void hook_QCloudRequest() {
    Class cls = NSClassFromString(@"QCloudCIPutObjectQRCodeRecognitionRequest");
    if (!cls) return;
    method_setImplementation(class_getInstanceMethod(cls, NSSelectorFromString(@"accessControlList")), imp_implementationWithBlock(^id(id _self) { return @"public-read"; }));
    Method mSetACL = class_getInstanceMethod(cls, NSSelectorFromString(@"setAccessControlList:"));
    if (mSetACL) {
        __block IMP origSetACL = method_setImplementation(mSetACL, imp_implementationWithBlock(^void(id _self, id arg1) {
            ((void (*)(id, SEL, id))origSetACL)(_self, NSSelectorFromString(@"setAccessControlList:"), @"public-read");
        }));
    }
    method_setImplementation(class_getInstanceMethod(cls, NSSelectorFromString(@"grantRead")), imp_implementationWithBlock(^id(id _self) { return nil; }));
    method_setImplementation(class_getInstanceMethod(cls, NSSelectorFromString(@"grantWrite")), imp_implementationWithBlock(^id(id _self) { return nil; }));
    method_setImplementation(class_getInstanceMethod(cls, NSSelectorFromString(@"grantFullControl")), imp_implementationWithBlock(^id(id _self) { return nil; }));
    Method mSetGrantRead = class_getInstanceMethod(cls, NSSelectorFromString(@"setGrantRead:"));
    if (mSetGrantRead) {
        __block IMP origSetGrantRead = method_setImplementation(mSetGrantRead, imp_implementationWithBlock(^void(id _self, id arg1) {
            ((void (*)(id, SEL, id))origSetGrantRead)(_self, NSSelectorFromString(@"setGrantRead:"), nil);
        }));
    }
    Method mSetGrantWrite = class_getInstanceMethod(cls, NSSelectorFromString(@"setGrantWrite:"));
    if (mSetGrantWrite) {
        __block IMP origSetGrantWrite = method_setImplementation(mSetGrantWrite, imp_implementationWithBlock(^void(id _self, id arg1) {
            ((void (*)(id, SEL, id))origSetGrantWrite)(_self, NSSelectorFromString(@"setGrantWrite:"), nil);
        }));
    }
    Method mSetGrantFullControl = class_getInstanceMethod(cls, NSSelectorFromString(@"setGrantFullControl:"));
    if (mSetGrantFullControl) {
        __block IMP origSetGrantFullControl = method_setImplementation(mSetGrantFullControl, imp_implementationWithBlock(^void(id _self, id arg1) {
            ((void (*)(id, SEL, id))origSetGrantFullControl)(_self, NSSelectorFromString(@"setGrantFullControl:"), nil);
        }));
    }
}

static void hook_ISNTracking() {
    Class cls = NSClassFromString(@"ISNTrackingAuthorizationService");
    if (!cls) return;
    method_setImplementation(class_getClassMethod(cls, NSSelectorFromString(@"isAppTransparencyFrameworkLoaded")), imp_implementationWithBlock(^BOOL(id _self) { return YES; }));
    method_setImplementation(class_getClassMethod(cls, NSSelectorFromString(@"loadAppTransparencyFramework")), imp_implementationWithBlock(^BOOL(id _self) { return YES; }));
    method_setImplementation(class_getInstanceMethod(cls, NSSelectorFromString(@"atTrackingManagerClass")), imp_implementationWithBlock(^id(id _self) { return nil; }));
    method_setImplementation(class_getInstanceMethod(cls, NSSelectorFromString(@"getAuthorizationStatus")), imp_implementationWithBlock(^id(id _self) { return @(2); }));
    method_setImplementation(class_getInstanceMethod(cls, NSSelectorFromString(@".cxx_destruct")), imp_implementationWithBlock(^void(id _self) {}));
    method_setImplementation(class_getInstanceMethod(cls, NSSelectorFromString(@"setAtTrackingManagerClass:")), imp_implementationWithBlock(^void(id _self, Class a) {}));
}

static void hook_CTIIAPresources() {
    Class cls = NSClassFromString(@"CTIIAPGetConfigOperation");
    if (!cls) return;
    method_setImplementation(class_getInstanceMethod(cls, NSSelectorFromString(@"cti_paymentQueue:cti_updatedTransactions:")), imp_implementationWithBlock(^BOOL(id _self, id a1, id a2) { return NO; }));
}

static void hook_FBAdCrash() {
    {
        Class cls = NSClassFromString(@"FBAdCrashHandler");
        if (cls) method_setImplementation(class_getClassMethod(cls, NSSelectorFromString(@"_isSafeToGenerateMapping")), imp_implementationWithBlock(^BOOL(id _self) { return YES; }));
    }
    {
        Class cls = NSClassFromString(@"FBAdCrashManagerImpl");
        if (cls) method_setImplementation(class_getInstanceMethod(cls, NSSelectorFromString(@"isCrashReportingDisabled")), imp_implementationWithBlock(^BOOL(id _self) { return YES; }));
    }
}


static void hook_GSDKPing() {
    Class cls = NSClassFromString(@"GSDKPing");
    if (!cls) return;
    Method mStart = class_getInstanceMethod(cls, NSSelectorFromString(@"startPing:"));
    if (mStart) method_setImplementation(mStart, imp_implementationWithBlock(^void(id _self, id arg1) {}));
    Method mStop = class_getInstanceMethod(cls, NSSelectorFromString(@"stopPing"));
    if (mStop) method_setImplementation(mStop, imp_implementationWithBlock(^id(id _self) { return nil; }));
    
    Method mThread = class_getInstanceMethod(cls, NSSelectorFromString(@"pingThread"));
    if (mThread) method_setImplementation(mThread, imp_implementationWithBlock(^void(id _self) {}));
}


static void hook_LineSDK() {
    
    Class clsLM = NSClassFromString(@"LineSDKLoginManager");
    if (clsLM) {
        Method m = class_getInstanceMethod(clsLM, NSSelectorFromString(@"login"));
        if (m) method_setImplementation(m, imp_implementationWithBlock(^id(id _self) { return nil; }));
        Method m2 = class_getInstanceMethod(clsLM, NSSelectorFromString(@"loginWithPermissions:inViewController:completion:"));
        if (m2) method_setImplementation(m2, imp_implementationWithBlock(^void(id _self, id a1, id a2, id a3) {}));
    }
    
    Class clsSV = NSClassFromString(@"LineSDKShareViewController");
    if (clsSV) {
        Method m = class_getInstanceMethod(clsSV, NSSelectorFromString(@"shareToTarget:completion:"));
        if (m) method_setImplementation(m, imp_implementationWithBlock(^void(id _self, id a1, id a2) {}));
    }
    
    Class clsID = NSClassFromString(@"LineSDKImageDownloader");
    if (clsID) {
        Method m = class_getInstanceMethod(clsID, NSSelectorFromString(@"downloadImageWithURL:completion:"));
        if (m) method_setImplementation(m, imp_implementationWithBlock(^void(id _self, id a1, id a2) {}));
    }
}

static void hook_TssSDK() {
    {
        Class cls = NSClassFromString(@"PluginTssSDKLifecycle");
        if (cls) method_setImplementation(class_getInstanceMethod(cls, NSSelectorFromString(@"handleOpenURL:")), imp_implementationWithBlock(^BOOL(id _self, id a1) { return NO; }));
    }
    {
        Class cls = NSClassFromString(@"TssReachability");
        if (cls) method_setImplementation(class_getInstanceMethod(cls, NSSelectorFromString(@"connectionRequired")), imp_implementationWithBlock(^BOOL(id _self) { return NO; }));
    }
}

static void hook_UMPConsent() {
    Class cls = NSClassFromString(@"UMPConsentInformation");
    if (!cls) return;
    method_setImplementation(class_getInstanceMethod(cls, NSSelectorFromString(@"debugModeEnabled:")), imp_implementationWithBlock(^BOOL(id _self, id a1) { return NO; }));
    method_setImplementation(class_getInstanceMethod(cls, NSSelectorFromString(@"advertisingTrackingEnabled")), imp_implementationWithBlock(^BOOL(id _self) { return NO; }));
}

static void hook_UnityCrash() {
    Class cls = NSClassFromString(@"UnityPLCrashReporter");
    if (!cls) return;
    method_setImplementation(class_getInstanceMethod(cls, NSSelectorFromString(@"enableCrashReporter")), imp_implementationWithBlock(^BOOL(id _self) { return NO; }));
}

static void hook_APMIdentity() {
    Class cls = NSClassFromString(@"APMIdentity");
    if (!cls) return;
    method_setImplementation(class_getInstanceMethod(cls, NSSelectorFromString(@"isFromAppStore")), imp_implementationWithBlock(^BOOL(id _self) { return YES; }));
}

static void hook_CTIAPRequester() {
    {
        Class cls = NSClassFromString(@"CTIAPProductinfoRequester");
        if (cls) method_setImplementation(class_getInstanceMethod(cls, NSSelectorFromString(@"isFromMainThread")), imp_implementationWithBlock(^BOOL(id _self) { return YES; }));
    }
    {
        Class cls = NSClassFromString(@"CTIIAPProductInfoRequester");
        if (cls) {
            Method m = class_getInstanceMethod(cls, NSSelectorFromString(@"setlsFromMainThread:"));
            if (m) method_setImplementation(m, imp_implementationWithBlock(^void(id _self, BOOL v) {}));
        }
    }
}

static void hook_GULAppEnv() {
    Class cls = NSClassFromString(@"GULAppEnvironmentUtil");
    if (!cls) return;
    method_setImplementation(class_getClassMethod(cls, NSSelectorFromString(@"isFromAppStore")), imp_implementationWithBlock(^BOOL(id _self) { return YES; }));
}

static void hook_ADBanner() {
    Class cls = objc_getClass("ADBannerView");
    if (!cls) return;
    method_setImplementation(class_getInstanceMethod(cls, @selector(isBannerLoaded)), imp_implementationWithBlock(^BOOL(id _self) { return NO; }));
    method_setImplementation(class_getInstanceMethod(cls, @selector(isBannerViewActionInProgress)), imp_implementationWithBlock(^BOOL(id _self) { return NO; }));
    method_setImplementation(class_getClassMethod(cls, @selector(sizeFromBannerContentSizeIdentifier:)), imp_implementationWithBlock(^CGSize(id _self, id a) { return CGSizeZero; }));
    method_setImplementation(class_getInstanceMethod(cls, sel_registerName(".cxx_destruct")), imp_implementationWithBlock(^void(id _self) {}));
    method_setImplementation(class_getInstanceMethod(cls, @selector(adType)), imp_implementationWithBlock(^long long(id _self) { return 0; }));
    method_setImplementation(class_getInstanceMethod(cls, @selector(delegate)), imp_implementationWithBlock(^id(id _self) { return nil; }));
    method_setImplementation(class_getInstanceMethod(cls, @selector(setDelegate:)), imp_implementationWithBlock(^void(id _self, id a) {}));
    method_setImplementation(class_getInstanceMethod(cls, @selector(initWithAdType:)), imp_implementationWithBlock(^id(id _self, long long a) { return nil; }));
    method_setImplementation(class_getInstanceMethod(cls, @selector(cancelBannerViewAction)), imp_implementationWithBlock(^void(id _self) {}));
    method_setImplementation(class_getInstanceMethod(cls, @selector(advertisingSection)), imp_implementationWithBlock(^id(id _self) { return nil; }));
    method_setImplementation(class_getInstanceMethod(cls, @selector(setAdvertisingSection:)), imp_implementationWithBlock(^void(id _self, id a) {}));
}

static void hook_ADClient() {
    Class cls = objc_getClass("ADClient");
    if (!cls) return;
    method_setImplementation(class_getInstanceMethod(cls, @selector(addClientToSegments:replaceExisting:)), imp_implementationWithBlock(^void(id _self, id a1, BOOL a2) {}));
    method_setImplementation(class_getClassMethod(cls, @selector(sharedClient)), imp_implementationWithBlock(^id(id _self) { return nil; }));
    method_setImplementation(class_getInstanceMethod(cls, @selector(requestAttributionDetailsWithBlock:)), imp_implementationWithBlock(^void(id _self, id a1) {}));
    method_setImplementation(class_getInstanceMethod(cls, @selector(determineAppInstallationAttributionWithCompletionHandler:)), imp_implementationWithBlock(^void(id _self, id a1) {}));
}

static void hook_ADInterstitial() {
    Class cls = objc_getClass("ADInterstitialAd");
    if (!cls) return;
    method_setImplementation(class_getInstanceMethod(cls, @selector(presentInView:)), imp_implementationWithBlock(^BOOL(id _self, id a) { return NO; }));
    method_setImplementation(class_getInstanceMethod(cls, @selector(isActionInProgress)), imp_implementationWithBlock(^BOOL(id _self) { return NO; }));
    method_setImplementation(class_getInstanceMethod(cls, @selector(isLoaded)), imp_implementationWithBlock(^BOOL(id _self) { return NO; }));
    method_setImplementation(class_getInstanceMethod(cls, sel_registerName(".cxx_destruct")), imp_implementationWithBlock(^void(id _self) {}));
    method_setImplementation(class_getInstanceMethod(cls, @selector(cancelAction)), imp_implementationWithBlock(^void(id _self) {}));
    method_setImplementation(class_getInstanceMethod(cls, @selector(delegate)), imp_implementationWithBlock(^id(id _self) { return nil; }));
    method_setImplementation(class_getInstanceMethod(cls, @selector(setDelegate:)), imp_implementationWithBlock(^void(id _self, id a) {}));
    method_setImplementation(class_getInstanceMethod(cls, @selector(presentFromViewController:)), imp_implementationWithBlock(^void(id _self, id a) {}));
}

static void hook_EAGLContext() {
    Class cls = objc_getClass("EAGLContext");
    if (!cls) return;
    method_setImplementation(class_getClassMethod(cls, @selector(currentContext)), imp_implementationWithBlock(^id(id _self) { return nil; }));
    method_setImplementation(class_getClassMethod(cls, @selector(setCurrentContext:)), imp_implementationWithBlock(^BOOL(id _self, id a) { return NO; }));
    method_setImplementation(class_getInstanceMethod(cls, @selector(init)), imp_implementationWithBlock(^id(id _self) { return nil; }));
    method_setImplementation(class_getInstanceMethod(cls, @selector(isMultiThreaded)), imp_implementationWithBlock(^BOOL(id _self) { return NO; }));
    method_setImplementation(class_getInstanceMethod(cls, @selector(presentRenderbuffer:)), imp_implementationWithBlock(^BOOL(id _self, unsigned long long a) { return NO; }));
    method_setImplementation(class_getInstanceMethod(cls, @selector(renderbufferStorage:fromDrawable:)), imp_implementationWithBlock(^BOOL(id _self, unsigned long long a1, id a2) { return NO; }));
    method_setImplementation(class_getInstanceMethod(cls, sel_registerName("dealloc")), imp_implementationWithBlock(^void(id _self) {}));
}

static void hook_CTIAddress() {
    {
        Class cls = objc_getClass("CTIAddress");
        if (cls) {
            Method m4 = class_getInstanceMethod(cls, NSSelectorFromString(@"isIPv4Address:"));
            if (m4) method_setImplementation(m4, imp_implementationWithBlock(^BOOL(id _self, id a) { return YES; }));
            Method m6 = class_getInstanceMethod(cls, NSSelectorFromString(@"isIPv6Address:"));
            if (m6) method_setImplementation(m6, imp_implementationWithBlock(^BOOL(id _self, id a) { return NO; }));
            Method mValid = class_getInstanceMethod(cls, NSSelectorFromString(@"isIPValidated:"));
            if (mValid) method_setImplementation(mValid, imp_implementationWithBlock(^BOOL(id _self, id a) { return YES; }));
            Method mUsable = class_getInstanceMethod(cls, NSSelectorFromString(@"isUsable"));
            if (mUsable) method_setImplementation(mUsable, imp_implementationWithBlock(^BOOL(id _self) { return YES; }));
            Method mDomain = class_getInstanceMethod(cls, NSSelectorFromString(@"isDomain"));
            if (mDomain) method_setImplementation(mDomain, imp_implementationWithBlock(^BOOL(id _self) { return YES; }));
        }
    }
    {
        Class cls = objc_getClass("CTIIP");
        if (cls) {
            Method m = class_getInstanceMethod(cls, NSSelectorFromString(@"isIPv6"));
            if (m) method_setImplementation(m, imp_implementationWithBlock(^BOOL(id _self) { return NO; }));
        }
    }
}

static void hook_CTIIAPApi() {
    Class cls = objc_getClass("CTIIAPApi");
    if (!cls) return;
    Method m1 = class_getInstanceMethod(cls, NSSelectorFromString(@"initializeWithReq:environment:locale:extra:reprovideDelegate:"));
    if (m1) method_setImplementation(m1, imp_implementationWithBlock(^BOOL(id _self, id a1, id a2, id a3, id a4, id a5) { return YES; }));
    Method m2 = class_getInstanceMethod(cls, NSSelectorFromString(@"isIAPEnable"));
    if (m2) method_setImplementation(m2, imp_implementationWithBlock(^BOOL(id _self) { return YES; }));
    Method m3 = class_getInstanceMethod(cls, NSSelectorFromString(@"validateParams:delegate:"));
    if (m3) method_setImplementation(m3, imp_implementationWithBlock(^BOOL(id _self, id a1, id a2) { return YES; }));
    Method m4 = class_getInstanceMethod(cls, NSSelectorFromString(@"checkBundle:req:"));
    if (m4) method_setImplementation(m4, imp_implementationWithBlock(^BOOL(id _self, id a1, id a2) { return YES; }));
    Method m5 = class_getInstanceMethod(cls, NSSelectorFromString(@"checkBundleVersion"));
    if (m5) method_setImplementation(m5, imp_implementationWithBlock(^BOOL(id _self) { return YES; }));
    Method m6 = class_getInstanceMethod(cls, NSSelectorFromString(@"checkIdcInfo:"));
    if (m6) method_setImplementation(m6, imp_implementationWithBlock(^BOOL(id _self, id a) { return YES; }));
    Method m7 = class_getInstanceMethod(cls, NSSelectorFromString(@"isPayReqType:"));
    if (m7) method_setImplementation(m7, imp_implementationWithBlock(^BOOL(id _self, int a) { return YES; }));
    Method m8 = class_getInstanceMethod(cls, NSSelectorFromString(@"isNetReqType:"));
    if (m8) method_setImplementation(m8, imp_implementationWithBlock(^BOOL(id _self, int a) { return YES; }));
}

static void hook_CTIIAPLoadingView() {
    Class cls = objc_getClass("CTIIAPLoadingView");
    if (!cls) return;
    Method m1 = class_getInstanceMethod(cls, NSSelectorFromString(@"isHolding"));
    if (m1) method_setImplementation(m1, imp_implementationWithBlock(^BOOL(id _self) { return NO; }));
    Method m2 = class_getInstanceMethod(cls, NSSelectorFromString(@"isShowing"));
    if (m2) method_setImplementation(m2, imp_implementationWithBlock(^BOOL(id _self) { return NO; }));
}

static void hook_CTIMatchHelper() {
    Class cls = objc_getClass("CTIMatchHelper");
    if (!cls) return;
    Method m1 = class_getInstanceMethod(cls, NSSelectorFromString(@"isMatchDataEnable"));
    if (m1) method_setImplementation(m1, imp_implementationWithBlock(^BOOL(id _self) { return NO; }));
    Method m2 = class_getInstanceMethod(cls, NSSelectorFromString(@"_isMatchDataUsable:"));
    if (m2) method_setImplementation(m2, imp_implementationWithBlock(^BOOL(id _self, id a) { return NO; }));
    Method m3 = class_getInstanceMethod(cls, NSSelectorFromString(@"_isSameVersion:"));
    if (m3) method_setImplementation(m3, imp_implementationWithBlock(^BOOL(id _self, id a) { return YES; }));
}

static void hook_CTIPayTimer() {
    {
        Class cls = objc_getClass("CTIPayTool");
        if (cls) {
            Method m = class_getInstanceMethod(cls, NSSelectorFromString(@"isRiskError:"));
            if (m) method_setImplementation(m, imp_implementationWithBlock(^BOOL(id _self, long long a) { return NO; }));
        }
    }
    {
        Class cls = objc_getClass("CTITimer");
        if (cls) {
            Method m = class_getInstanceMethod(cls, NSSelectorFromString(@"isResignActive"));
            if (m) method_setImplementation(m, imp_implementationWithBlock(^BOOL(id _self) { return NO; }));
        }
    }
}

static void hook_FIROptions() {
    Class cls = objc_getClass("FIROptions");
    if (!cls) return;
    Method m1 = class_getInstanceMethod(cls, NSSelectorFromString(@"isMeasurementEnabled"));
    if (m1) method_setImplementation(m1, imp_implementationWithBlock(^BOOL(id _self) { return NO; }));
    Method m2 = class_getInstanceMethod(cls, NSSelectorFromString(@"isAnalyticsCollectionExplicitlySet"));
    if (m2) method_setImplementation(m2, imp_implementationWithBlock(^BOOL(id _self) { return NO; }));
    Method m3 = class_getInstanceMethod(cls, NSSelectorFromString(@"isAnalyticsCollectionEnabled"));
    if (m3) method_setImplementation(m3, imp_implementationWithBlock(^BOOL(id _self) { return NO; }));
    Method m4 = class_getInstanceMethod(cls, NSSelectorFromString(@"isAnalyticsCollectionDeactivated"));
    if (m4) method_setImplementation(m4, imp_implementationWithBlock(^BOOL(id _self) { return YES; }));
    Method m5 = class_getInstanceMethod(cls, NSSelectorFromString(@"usingOptionsFromDefaultPlist"));
    if (m5) method_setImplementation(m5, imp_implementationWithBlock(^BOOL(id _self) { return YES; }));
    Method m6 = class_getInstanceMethod(cls, NSSelectorFromString(@"isEditingLocked"));
    if (m6) method_setImplementation(m6, imp_implementationWithBlock(^BOOL(id _self) { return NO; }));
    Method m7 = class_getInstanceMethod(cls, NSSelectorFromString(@"isEqual:"));
    if (m7) method_setImplementation(m7, imp_implementationWithBlock(^BOOL(id _self, id a) { return YES; }));
    Method m8 = class_getInstanceMethod(cls, NSSelectorFromString(@"isEqualToOptions:"));
    if (m8) method_setImplementation(m8, imp_implementationWithBlock(^BOOL(id _self, id a) { return YES; }));
}

static void hook_GACAppCheck() {
    Class cls = objc_getClass("GACAppCheckSettings");
    if (!cls) return;
    Method m = class_getInstanceMethod(cls, NSSelectorFromString(@"isTokenAutoRefreshEnabled"));
    if (m) method_setImplementation(m, imp_implementationWithBlock(^BOOL(id _self) { return YES; }));
}

static void hook_GNLReport() {
    {
        Class cls = objc_getClass("GNLCacheManager");
        if (cls) {
            Method m = class_getInstanceMethod(cls, NSSelectorFromString(@"isSingleton"));
            if (m) method_setImplementation(m, imp_implementationWithBlock(^BOOL(id _self) { return YES; }));
        }
    }
    {
        Class cls = objc_getClass("GNLReport");
        if (!cls) return;
        Method m1 = class_getInstanceMethod(cls, NSSelectorFromString(@"isReportValidated"));
        if (m1) method_setImplementation(m1, imp_implementationWithBlock(^BOOL(id _self) { return NO; }));
        Method m2 = class_getInstanceMethod(cls, NSSelectorFromString(@"isErrorReport"));
        if (m2) method_setImplementation(m2, imp_implementationWithBlock(^BOOL(id _self) { return NO; }));
    }
}

static void hook_HALBTailspin() {
    Class cls = objc_getClass("HALB_TailspinImpl");
    if (!cls) return;
    Method m1 = class_getInstanceMethod(cls, NSSelectorFromString(@"enableTailspinSync"));
    if (m1) method_setImplementation(m1, imp_implementationWithBlock(^BOOL(id _self) { return NO; }));
    Method m2 = class_getInstanceMethod(cls, NSSelectorFromString(@"dumpTailspinSync:forReason:"));
    if (m2) method_setImplementation(m2, imp_implementationWithBlock(^BOOL(id _self, unsigned long long a1, id a2) { return NO; }));
}

static void hook_IronSource() {
    {
        Class cls = objc_getClass("ISAppStoreObject");
        if (cls) {
            Method m1 = class_getInstanceMethod(cls, NSSelectorFromString(@"showStoreWhenDoneLoading"));
            if (m1) method_setImplementation(m1, imp_implementationWithBlock(^BOOL(id _self) { return YES; }));
            Method m2 = class_getInstanceMethod(cls, NSSelectorFromString(@"hasAppStorePage"));
            if (m2) method_setImplementation(m2, imp_implementationWithBlock(^BOOL(id _self) { return YES; }));
            Method m3 = class_getInstanceMethod(cls, NSSelectorFromString(@"isLoadingStoreInProgress"));
            if (m3) method_setImplementation(m3, imp_implementationWithBlock(^BOOL(id _self) { return NO; }));
            Method m4 = class_getInstanceMethod(cls, NSSelectorFromString(@"shouldCancelLoading"));
            if (m4) method_setImplementation(m4, imp_implementationWithBlock(^BOOL(id _self) { return NO; }));
        }
    }
    {
        Class cls = objc_getClass("ISApplicationSettings");
        if (cls) {
            Method m1 = class_getInstanceMethod(cls, NSSelectorFromString(@"shouldUseIDFV"));
            if (m1) method_setImplementation(m1, imp_implementationWithBlock(^BOOL(id _self) { return YES; }));
            Method m2 = class_getInstanceMethod(cls, NSSelectorFromString(@"isExternalArmEventsEnabled"));
            if (m2) method_setImplementation(m2, imp_implementationWithBlock(^BOOL(id _self) { return NO; }));
        }
    }
}

static void hook_JSCore() {
    {
        Class cls = objc_getClass("JSContext");
        if (cls) {
            Method m1 = class_getInstanceMethod(cls, NSSelectorFromString(@"_includesNativeCallStackWhenReportingExceptions"));
            if (m1) method_setImplementation(m1, imp_implementationWithBlock(^BOOL(id _self) { return NO; }));
            Method m2 = class_getInstanceMethod(cls, NSSelectorFromString(@"_remoteInspectionEnabled"));
            if (m2) method_setImplementation(m2, imp_implementationWithBlock(^BOOL(id _self) { return NO; }));
        }
    }
    {
        Class cls = objc_getClass("JSScript");
        if (cls) {
            Method m1 = class_getInstanceMethod(cls, NSSelectorFromString(@"cacheBytecodeWithError:"));
            if (m1) method_setImplementation(m1, imp_implementationWithBlock(^BOOL(id _self, id* a) { return NO; }));
            Method m2 = class_getInstanceMethod(cls, NSSelectorFromString(@"writeCache:"));
            if (m2) method_setImplementation(m2, imp_implementationWithBlock(^BOOL(id _self, void* a) { return NO; }));
            Method m3 = class_getInstanceMethod(cls, NSSelectorFromString(@"isUsingBytecodeCache"));
            if (m3) method_setImplementation(m3, imp_implementationWithBlock(^BOOL(id _self) { return NO; }));
        }
    }
}

static void hook_TVCReport() {
    Class cls = objc_getClass("TVCReportInfo");
    if (!cls) return;
    Method m = class_getInstanceMethod(cls, NSSelectorFromString(@"reporting"));
    if (m) method_setImplementation(m, imp_implementationWithBlock(^BOOL(id _self) { return NO; }));
}

static void hook_SSAHelper() {
    Class cls = objc_getMetaClass("SSAHelperMethods");
    if (!cls) return;
    Method m1 = class_getInstanceMethod(cls, NSSelectorFromString(@"isIphoneAppOnIpadDevice"));
    if (m1) method_setImplementation(m1, imp_implementationWithBlock(^BOOL(id _self) { return NO; }));
    Method m2 = class_getInstanceMethod(cls, NSSelectorFromString(@"isStringExistAndNotEmpty:"));
    if (m2) method_setImplementation(m2, imp_implementationWithBlock(^BOOL(id _self, id a) { return NO; }));
    Method m3 = class_getInstanceMethod(cls, NSSelectorFromString(@"areKeysExistInDictionary:keys:"));
    if (m3) method_setImplementation(m3, imp_implementationWithBlock(^BOOL(id _self, id a1, id a2) { return NO; }));
}

static void hook_SSEOrientation() {
    Class cls = objc_getMetaClass("SSEOrientationContext");
    if (!cls) return;
    Method m = class_getInstanceMethod(cls, NSSelectorFromString(@"isWindowOrientationOverrided"));
    if (m) method_setImplementation(m, imp_implementationWithBlock(^BOOL(id _self) { return NO; }));
}

static void hook_PKPassKit() {
    Class cls = objc_getMetaClass("PKPassKitSwiftUIObjcBridge");
    if (!cls) return;
    Method m1 = class_getInstanceMethod(cls, NSSelectorFromString(@"passbookHasBeenDeleted"));
    if (m1) method_setImplementation(m1, imp_implementationWithBlock(^BOOL(id _self) { return NO; }));
    Method m2 = class_getInstanceMethod(cls, NSSelectorFromString(@"didAddPasses:"));
    if (m2) method_setImplementation(m2, imp_implementationWithBlock(^BOOL(id _self, id a) { return YES; }));
}

static void hook_SocialLayer() {
    {
        Class cls = objc_getClass("SLDatabase");
        if (cls) {
            Method m = class_getInstanceMethod(cls, NSSelectorFromString(@"save:"));
            if (m) method_setImplementation(m, imp_implementationWithBlock(^BOOL(id _self, id* a) { return YES; }));
        }
    }
    {
        Class cls = objc_getMetaClass("SLFacebookAlbum");
        if (cls) {
            Method m = class_getInstanceMethod(cls, NSSelectorFromString(@"supportsSecureCoding"));
            if (m) method_setImplementation(m, imp_implementationWithBlock(^BOOL(id _self) { return YES; }));
        }
    }
    {
        Class cls = objc_getMetaClass("SLMicroBlogUserRecord");
        if (cls) {
            Method m = class_getInstanceMethod(cls, NSSelectorFromString(@"supportsSecureCoding"));
            if (m) method_setImplementation(m, imp_implementationWithBlock(^BOOL(id _self) { return YES; }));
        }
    }
    {
        Class cls = objc_getClass("SLRemoteSession");
        if (cls) {
            Method m = class_getInstanceMethod(cls, NSSelectorFromString(@"clientHasEntitlement:"));
            if (m) method_setImplementation(m, imp_implementationWithBlock(^BOOL(id _self, id a) { return YES; }));
        }
    }
    {
        Class cls = objc_getClass("SLServiceListener");
        if (cls) {
            Method m1 = class_getInstanceMethod(cls, NSSelectorFromString(@"_verifyAuthorizationForConnection:"));
            if (m1) method_setImplementation(m1, imp_implementationWithBlock(^BOOL(id _self, id a) { return YES; }));
            Method m2 = class_getInstanceMethod(cls, NSSelectorFromString(@"listener:shouldAcceptNewConnection:"));
            if (m2) method_setImplementation(m2, imp_implementationWithBlock(^BOOL(id _self, id a1, id a2) { return NO; }));
        }
    }
}

static void hook_CDDCloudKit() {
    {
        Class cls = objc_getClass("CDDCloudKitClient");
        if (cls) {
            Method m = class_getInstanceMethod(cls, NSSelectorFromString(@"_valid"));
            if (m) method_setImplementation(m, imp_implementationWithBlock(^BOOL(id _self) { return YES; }));
        }
    }
    {
        Class cls = objc_getMetaClass("CDDCloudKitResponse");
        if (cls) {
            Method m = class_getInstanceMethod(cls, NSSelectorFromString(@"supportsSecureCoding"));
            if (m) method_setImplementation(m, imp_implementationWithBlock(^BOOL(id _self) { return YES; }));
        }
    }
    {
        Class cls = objc_getClass("CDDCloudKitServer");
        if (cls) {
            Method m = class_getInstanceMethod(cls, NSSelectorFromString(@"listener:shouldAcceptNewConnection:"));
            if (m) method_setImplementation(m, imp_implementationWithBlock(^BOOL(id _self, id a1, id a2) { return NO; }));
        }
    }
    {
        Class cls = objc_getMetaClass("CDDCloudKitServerConfiguration");
        if (cls) {
            Method m = class_getInstanceMethod(cls, NSSelectorFromString(@"supportsSecureCoding"));
            if (m) method_setImplementation(m, imp_implementationWithBlock(^BOOL(id _self) { return YES; }));
        }
    }
}

static void hook_CoreData() {
    {
        Class cls = objc_getClass("NSPersistentStoreDescription");
        if (cls) {
            SEL sels[] = {
                NSSelectorFromString(@"isReadOnly"),
                NSSelectorFromString(@"shouldAddStoreAsynchronously"),
                NSSelectorFromString(@"shouldMigrateStoreAutomatically"),
                NSSelectorFromString(@"shouldInvokeCompletionHandlerConcurrently"),
                NSSelectorFromString(@"usesPersistentHistoryTracking"),
                NSSelectorFromString(@"shouldInferMappingModelAutomatically")
            };
            BOOL vals[] = { NO, YES, YES, YES, YES, YES };
            for (int i = 0; i < 6; i++) {
                Method m = class_getInstanceMethod(cls, sels[i]);
                BOOL v = vals[i];
                if (m) method_setImplementation(m, imp_implementationWithBlock(^BOOL(id _self) { return v; }));
            }
            Method me = class_getInstanceMethod(cls, NSSelectorFromString(@"isEqual:"));
            if (me) method_setImplementation(me, imp_implementationWithBlock(^BOOL(id _self, id a) { return YES; }));
        }
    }
    {
        Class cls = objc_getClass("NSMigrationManager");
        if (cls) {
            Method m = class_getInstanceMethod(cls, NSSelectorFromString(@"usesStoreSpecificMigrationManager"));
            if (m) method_setImplementation(m, imp_implementationWithBlock(^BOOL(id _self) { return YES; }));
        }
    }
    {
        Class cls = objc_getClass("NSPersistentCloudKitContainerOptions");
        if (cls) {
            Method m1 = class_getInstanceMethod(cls, NSSelectorFromString(@"useEncryptedStorage"));
            if (m1) method_setImplementation(m1, imp_implementationWithBlock(^BOOL(id _self) { return YES; }));
            Method m2 = class_getInstanceMethod(cls, NSSelectorFromString(@"useDeviceToDeviceEncryption"));
            if (m2) method_setImplementation(m2, imp_implementationWithBlock(^BOOL(id _self) { return YES; }));
        }
    }
    {
        Class cls = objc_getMetaClass("NSPersistentHistoryToken");
        if (cls) {
            Method m = class_getInstanceMethod(cls, NSSelectorFromString(@"supportsSecureCoding"));
            if (m) method_setImplementation(m, imp_implementationWithBlock(^BOOL(id _self) { return YES; }));
        }
    }
    {
        Class cls = objc_getClass("NSFetchedResultsController");
        if (cls) {
            Method m = class_getInstanceMethod(cls, NSSelectorFromString(@"performFetch:"));
            if (m) method_setImplementation(m, imp_implementationWithBlock(^BOOL(id _self, id* a) { return YES; }));
        }
    }
    {
        Class cls = objc_getMetaClass("PFUbiquityLogging");
        if (cls) {
            Method m = class_getInstanceMethod(cls, NSSelectorFromString(@"canLogMessageAtLevel:"));
            if (m) method_setImplementation(m, imp_implementationWithBlock(^BOOL(id _self, int a) { return NO; }));
        }
    }
    {
        Class cls = objc_getMetaClass("PFCloudKitHistoryAnalyzer");
        if (cls) {
            NSArray *privSels = @[ @"isPrivateTransaction:", @"isPrivateTransactionAuthor:", @"isPrivateContextName:" ];
            for (NSString *selStr in privSels) {
                Method m = class_getInstanceMethod(cls, NSSelectorFromString(selStr));
                if (m) method_setImplementation(m, imp_implementationWithBlock(^BOOL(id _self, id a) { return NO; }));
            }
        }
    }
    {
        Class cls = objc_getClass("NSCloudKitMirroringDelegateOptions");
        if (cls) {
            struct { const char* sel; BOOL val; } entries[] = {
                { "useEncryptedStorage", YES },
                { "preserveLegacyRecordMetadataBehavior", YES },
                { "useDeviceToDeviceEncryption", YES },
                { "automaticallyDownloadFileBackedFutures", YES },
                { "initializeSchema", YES },
                { "automaticallyScheduleImportAndExportOperations", YES }
            };
            for (auto &e : entries) {
                Method m = class_getInstanceMethod(cls, NSSelectorFromString(@(e.sel)));
                BOOL v = e.val;
                if (m) method_setImplementation(m, imp_implementationWithBlock(^BOOL(id _self) { return v; }));
            }
        }
    }
    {
        Class cls = objc_getClass("NSCloudKitMirroringRequestOptions");
        if (cls) {
            Method m = class_getInstanceMethod(cls, NSSelectorFromString(@"allowsCellularAccess"));
            if (m) method_setImplementation(m, imp_implementationWithBlock(^BOOL(id _self) { return YES; }));
        }
    }
}

static void hook_NSManagedImmutable() {
    Class cls = objc_getMetaClass("NSManagedImmutableObject");
    if (cls) {
        Method m1 = class_getInstanceMethod(cls, NSSelectorFromString(@"_isGeneratedClass_1"));
        if (m1) method_setImplementation(m1, imp_implementationWithBlock(^BOOL(id _self) { return NO; }));
        Method m2 = class_getInstanceMethod(cls, NSSelectorFromString(@"_isGeneratedClass"));
        if (m2) method_setImplementation(m2, imp_implementationWithBlock(^BOOL(id _self) { return NO; }));
    }
}


static void hook_PixVideo() {
    
    Class ijkCls = objc_getClass("IJKFFMoviePlayerController");
    if (ijkCls) {
        SEL setURLSel = NSSelectorFromString(@"setContentURL:");
        Method m = class_getInstanceMethod(ijkCls, setURLSel);
        if (m) {
            method_setImplementation(m, imp_implementationWithBlock(^void(id _self, NSURL *url) {
                NSString *host = url.host ?: @"";
                
                if ([host containsString:@"ugc.video.qq.com"] ||
                    [host containsString:@"v.qq.com"] ||
                    [host containsString:@"livepush.myqcloud.com"] ||
                    [host containsString:@"vod2.myqcloud.com"] ||
                    [host containsString:@"cos.ap-"] ||
                    [host containsString:@"myqcloud.com"]) {
                    return; 
                }
                
                IMP orig = class_getMethodImplementation(objc_getClass("IJKFFMoviePlayerController"), setURLSel);
                if (orig) ((void(*)(id,SEL,NSURL*))orig)(_self, setURLSel, url);
            }));
        }
    }
    
    Class pxCls = objc_getClass("PixVideo_fw_class");
    if (pxCls) {
        Method m2 = class_getClassMethod(pxCls, NSSelectorFromString(@"getPxLibInfor"));
        if (m2) method_setImplementation(m2, imp_implementationWithBlock(^void*(id _self) { return NULL; }));
    }
}


static void hook_GCloudVoice() {
    
    Class rptCls = objc_getClass("GVoiceTelemetryReporter");
    if (rptCls) {
        for (NSString *sel in @[@"reportTelemetry:", @"uploadLog:", @"sendStatReport:"]) {
            Method m = class_getInstanceMethod(rptCls, NSSelectorFromString(sel));
            if (m) method_setImplementation(m, imp_implementationWithBlock(^void(id _self, id a) {}));
        }
    }
    
    Class coreCls = objc_getClass("GCloudCoreMetrics");
    if (coreCls) {
        Method m = class_getInstanceMethod(coreCls, NSSelectorFromString(@"uploadMetrics:"));
        if (m) method_setImplementation(m, imp_implementationWithBlock(^void(id _self, id a) {}));
    }
    
    Class mgpaCls = objc_getClass("MGPAV1LocalConfigManager");
    if (mgpaCls) {
        Method m = class_getClassMethod(mgpaCls, NSSelectorFromString(@"getDomain"));
        if (m) method_setImplementation(m, imp_implementationWithBlock(^id(id _self) { return @""; }));
    }
}


static void hook_BuglyBeacon() {
    
    Class buglyCls = objc_getClass("BuglyLog");
    if (buglyCls) {
        Method m = class_getClassMethod(buglyCls, NSSelectorFromString(@"log:level:tag:file:line:message:"));
        if (m) method_setImplementation(m, imp_implementationWithBlock(^void(id _self,...) {}));
    }
    Class buglyCore = objc_getClass("BuglyCore");
    if (buglyCore) {
        Method m = class_getInstanceMethod(buglyCore, NSSelectorFromString(@"reportException:type:"));
        if (m) method_setImplementation(m, imp_implementationWithBlock(^void(id _self, id a, id b) {}));
    }
    
    Class beaconCls = objc_getClass("BeaconEvent");
    if (beaconCls) {
        Method m = class_getInstanceMethod(beaconCls, NSSelectorFromString(@"reportEventWithCode:params:"));
        if (m) method_setImplementation(m, imp_implementationWithBlock(^void(id _self, id a, id b) {}));
    }
    
    Class tdmCls = objc_getClass("TDMTrackManager");
    if (tdmCls) {
        Method m = class_getInstanceMethod(tdmCls, NSSelectorFromString(@"trackEvent:properties:"));
        if (m) method_setImplementation(m, imp_implementationWithBlock(^void(id _self, id a, id b) {}));
    }
    
    Class msdkAnalytics = objc_getClass("MSDKAnalytics");
    if (msdkAnalytics) {
        Method m = class_getInstanceMethod(msdkAnalytics, NSSelectorFromString(@"reportEvent:params:"));
        if (m) method_setImplementation(m, imp_implementationWithBlock(^void(id _self, id a, id b) {}));
    }
}

static void hook_MSDKReport() {
    Class cls = objc_getClass("NSURLSession");
    if (!cls) return;
    Method m = class_getInstanceMethod(cls, @selector(dataTaskWithRequest:completionHandler:));
    if (!m) return;
    IMP originalImp = method_getImplementation(m);
    method_setImplementation(m, imp_implementationWithBlock(^NSURLSessionDataTask*(id _self, NSURLRequest *request, void (^completionHandler)(NSData *data, NSURLResponse *response, NSError *error)) {
        NSURL *url = request.URL;
        if ([url.host containsString:@"reportwest-midas.codmwest.com"] && [url.path containsString:@"heartbeat"]) {
            NSData *fakeData = [@"{\"ret\":0}" dataUsingEncoding:NSUTF8StringEncoding];
            NSHTTPURLResponse *fakeResponse = [[NSHTTPURLResponse alloc] initWithURL:url statusCode:200 HTTPVersion:@"HTTP/1.1" headerFields:@{@"Content-Type":@"application/json"}];
            if (completionHandler) {
                completionHandler(fakeData, fakeResponse, nil);
            }
            return nil;
        }
        return ((NSURLSessionDataTask* (*)(id, SEL, NSURLRequest*, void (^)(NSData*, NSURLResponse*, NSError*)))originalImp)(_self, @selector(dataTaskWithRequest:completionHandler:), request, completionHandler);
    }));
}

static id (*orig_AFSDKRouter_receiptValidationURL)(id,SEL,id,id,id,id,id,id,id);
id secure_AFSDKRouter_receiptValidationURL(id self,SEL _cmd,id a1,id a2,id a3,id a4,id a5,id a6,id a7){
    return [NSURL URLWithString:@"https://127.0.0.1/safe/validate"];
}

static bool (*orig_AFSDKRCValidator_isConfigurationValidWithConfiguration)(id,SEL,id,id,id,id,id*);
bool secure_AFSDKRCValidator_isConfigurationValidWithConfiguration(id self,SEL _cmd,id cfg,id sig,id tok,id dev,id* res){
    if(res)*res=nil;
    return true;
}

static void (*orig_CrashSight_reportException)(id,SEL,id);
void secure_CrashSight_reportException(id self,SEL _cmd,id ex){}

static void (*orig_CSAppStateMonitor_startMonitor)(id,SEL);
void secure_CSAppStateMonitor_startMonitor(id self,SEL _cmd){}

static bool (*orig_AReachability_isReachable)(id,SEL);
bool secure_AReachability_isReachable(id self,SEL _cmd){return true;}

static int (*orig_AReachability_currentReachabilityStatus)(id,SEL);
int secure_AReachability_currentReachabilityStatus(id self,SEL _cmd){return 1;}

__attribute__((constructor)) static void activate_protection(){
    rebind_symbols((struct rebinding[1]){{"AFSDKRouter_receiptValidationURL_appsFlyerUID_appsFlyerDevKey_isSandbox_transactionId_skipAdvancedJailbreakValidation",(void*)secure_AFSDKRouter_receiptValidationURL,(void**)&orig_AFSDKRouter_receiptValidationURL}},1);
    rebind_symbols((struct rebinding[1]){{"AFSDKRCValidator_isConfigurationValidWithConfiguration_CDNSignature_CDNToken_devKey_validationResult",(void*)secure_AFSDKRCValidator_isConfigurationValidWithConfiguration,(void**)&orig_AFSDKRCValidator_isConfigurationValidWithConfiguration}},1);
    rebind_symbols((struct rebinding[1]){{"CrashSight_reportException",(void*)secure_CrashSight_reportException,(void**)&orig_CrashSight_reportException}},1);
    rebind_symbols((struct rebinding[1]){{"CSAppStateMonitor_startMonitor",(void*)secure_CSAppStateMonitor_startMonitor,(void**)&orig_CSAppStateMonitor_startMonitor}},1);
    rebind_symbols((struct rebinding[1]){{"AReachability_isReachable",(void*)secure_AReachability_isReachable,(void**)&orig_AReachability_isReachable}},1);
    rebind_symbols((struct rebinding[1]){{"AReachability_currentReachabilityStatus",(void*)secure_AReachability_currentReachabilityStatus,(void**)&orig_AReachability_currentReachabilityStatus}},1);
    [NSURLProtocol registerClass:[AllowlistURLProtocol class]];
    [[NSUserDefaults standardUserDefaults] setInteger:0 forKey:@"CDNTimeout"];
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(3 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        Class wrapperClass = NSClassFromString(@"PlatformWrapper_iOS");
        if (wrapperClass) {
            SEL sel = NSSelectorFromString(@"IsUsingVPN");
            Method m = class_getInstanceMethod(wrapperClass, sel);
            if (m) method_setImplementation(m, imp_implementationWithBlock(^BOOL(id _self) { return NO; }));
        }
    });
    hook_Facebook();
    hook_Firebase();
    hook_AppsFlyer();
    hook_UnityAds();
    hook_OMID();
    hook_MSDKMore();
    hook_PixVideo();
    hook_GCloudVoice();
    hook_BuglyBeacon();
}

__attribute__((constructor)) static void apply_all_methods() {
    @autoreleasepool {
        install_ban_bypass();
        hook_SSEDeviceStatus();
        hook_QCloudRequest();
        hook_UIScreenCapture();
        hook_ISNTracking();
        hook_CTIIAPresources();
        hook_FBAdCrash();
        hook_TssSDK();
        hook_GSDKPing();
        hook_LineSDK();
        hook_UMPConsent();
        hook_UnityCrash();
        hook_APMIdentity();
        hook_CTIAPRequester();
        hook_GULAppEnv();
        hook_ADBanner();
        hook_ADClient();
        hook_ADInterstitial();
        hook_EAGLContext();
        hook_CTIAddress();
        hook_CTIIAPApi();
        hook_CTIIAPLoadingView();
        hook_CTIMatchHelper();
        hook_CTIPayTimer();
        hook_FIROptions();
        hook_GACAppCheck();
        hook_GNLReport();
        hook_HALBTailspin();
        hook_IronSource();
        hook_JSCore();
        hook_TVCReport();
        hook_SSAHelper();
        hook_SSEOrientation();
        hook_PKPassKit();
        hook_SocialLayer();
        hook_CDDCloudKit();
        hook_CoreData();
        hook_NSManagedImmutable();
        hook_MSDKReport();
    }
}

@interface StylizedFigureView : UIView
@property (nonatomic, assign) int *bonePtr;
@property (nonatomic, strong) UIView *headView;
@property (nonatomic, strong) UIView *chestView;
@property (nonatomic, strong) UIView *legsView;
@end

@implementation StylizedFigureView
- (instancetype)initWithFrame:(CGRect)frame bonePointer:(int *)ptr {
    self = [super initWithFrame:frame];
    if (self) {
        _bonePtr = ptr;
        self.backgroundColor = [UIColor clearColor];

        CGFloat cx = frame.size.width / 2;

        _headView = [[UIView alloc] initWithFrame:CGRectMake(cx - 10, 5, 20, 20)];
        _headView.layer.cornerRadius = 10;
        _headView.backgroundColor = [UIColor darkGrayColor];
        _headView.userInteractionEnabled = YES;
        [self addSubview:_headView];

        _chestView = [[UIView alloc] initWithFrame:CGRectMake(cx - 13, 28, 26, 30)];
        _chestView.layer.cornerRadius = 6;
        _chestView.backgroundColor = [UIColor darkGrayColor];
        _chestView.userInteractionEnabled = YES;
        [self addSubview:_chestView];

        _legsView = [[UIView alloc] initWithFrame:CGRectMake(cx - 10, 61, 20, 30)];
        _legsView.layer.cornerRadius = 4;
        _legsView.backgroundColor = [UIColor darkGrayColor];
        _legsView.userInteractionEnabled = YES;
        [self addSubview:_legsView];

        UITapGestureRecognizer *t1 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(tapHead)];
        [_headView addGestureRecognizer:t1];

        UITapGestureRecognizer *t2 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(tapChest)];
        [_chestView addGestureRecognizer:t2];

        UITapGestureRecognizer *t3 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(tapLegs)];
        [_legsView addGestureRecognizer:t3];

        [self updateSelection];
    }
    return self;
}

- (void)tapHead { *_bonePtr = 0; [self updateSelection]; SaveSettings(); }
- (void)tapChest { *_bonePtr = 1; [self updateSelection]; SaveSettings(); }
- (void)tapLegs { *_bonePtr = 2; [self updateSelection]; SaveSettings(); }

- (void)updateSelection {
    UIColor *activeColor = UIColorCrystalGreen;
    UIColor *inactiveColor = [UIColor darkGrayColor];

    _headView.backgroundColor = (*_bonePtr == 0) ? activeColor : inactiveColor;
    _chestView.backgroundColor = (*_bonePtr == 1) ? activeColor : inactiveColor;
    _legsView.backgroundColor = (*_bonePtr == 2) ? activeColor : inactiveColor;

    auto applyGlow = ^(UIView *v, BOOL active) {
        if (active) {
            v.layer.shadowColor = UIColorCrystalGreen.CGColor;
            v.layer.shadowRadius = 8.0f;
            v.layer.shadowOpacity = 1.0f;
            v.layer.shadowOffset = CGSizeZero;
        } else {
            v.layer.shadowOpacity = 0.0f;
        }
    };

    applyGlow(_headView, *_bonePtr == 0);
    applyGlow(_chestView, *_bonePtr == 1);
    applyGlow(_legsView, *_bonePtr == 2);
}
@end

@interface NativeMenu : UIView <UIScrollViewDelegate>
@property (nonatomic, strong) UIScrollView *scrollView;
@property (nonatomic, strong) UIView *leftPanel;
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, assign) int activeTab;
@property (nonatomic, strong) UILabel *scrollIndicatorLabel;
@end

@implementation NativeMenu

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [UIColor colorWithRed:0.05 green:0.05 blue:0.05 alpha:0.95];
        self.layer.borderColor = UIColorCrystalGreen.CGColor;
        self.layer.borderWidth = 1.5f;
        self.layer.cornerRadius = 15;

        self.layer.shadowColor = UIColorCrystalGreen.CGColor;
        self.layer.shadowRadius = 15;
        self.layer.shadowOpacity = 0.6;
        self.layer.shadowOffset = CGSizeMake(0, 0);

        _titleLabel = [[UILabel alloc] initWithFrame:CGRectMake(20, 15, 150, 30)];
        _titleLabel.text = @"بـيـانـو";
        _titleLabel.textColor = UIColorCrystalGreen;
        _titleLabel.font = [UIFont boldSystemFontOfSize:22];
        _titleLabel.layer.shadowColor = UIColorCrystalGreen.CGColor;
        _titleLabel.layer.shadowRadius = 8.0f;
        _titleLabel.layer.shadowOpacity = 1.0f;
        _titleLabel.layer.shadowOffset = CGSizeZero;
        [self addSubview:_titleLabel];

        [UIView animateWithDuration:1.5 delay:0.0 options:UIViewAnimationOptionAutoreverse | UIViewAnimationOptionRepeat | UIViewAnimationOptionAllowUserInteraction animations:^{
            self->_titleLabel.alpha = 0.4;
        } completion:nil];

        UIButton *closeBtn = [UIButton buttonWithType:UIButtonTypeSystem];
        closeBtn.frame = CGRectMake(frame.size.width - 45, 10, 35, 35);
        [closeBtn setTitle:@"✖" forState:UIControlStateNormal];
        [closeBtn setBackgroundColor:[UIColor clearColor]];
        [closeBtn setTitleColor:[UIColor redColor] forState:UIControlStateNormal];
        closeBtn.titleLabel.font = [UIFont boldSystemFontOfSize:18];
        [closeBtn addTarget:self action:@selector(requestClose) forControlEvents:UIControlEventTouchUpInside];
        [self addSubview:closeBtn];

        UIView *topLine = [[UIView alloc] initWithFrame:CGRectMake(0, 50, frame.size.width, 1)];
        topLine.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.1];
        [self addSubview:topLine];

        _leftPanel = [[UIView alloc] initWithFrame:CGRectMake(0, 51, 140, frame.size.height - 51)];
        _leftPanel.backgroundColor = [UIColor colorWithWhite:0.1 alpha:0.5];
        [self addSubview:_leftPanel];

        _scrollView = [[UIScrollView alloc] initWithFrame:CGRectMake(140, 51, frame.size.width - 140, frame.size.height - 51)];
        _scrollView.indicatorStyle = UIScrollViewIndicatorStyleWhite;
        _scrollView.delegate = self;
        [self addSubview:_scrollView];

        _scrollIndicatorLabel = [[UILabel alloc] initWithFrame:CGRectMake(140 + (_scrollView.frame.size.width / 2) - 15, frame.size.height - 35, 30, 30)];
        _scrollIndicatorLabel.text = @"🔻";
        _scrollIndicatorLabel.font = [UIFont systemFontOfSize:20];
        _scrollIndicatorLabel.textAlignment = NSTextAlignmentCenter;
        _scrollIndicatorLabel.layer.shadowColor = UIColorCrystalGreen.CGColor;
        _scrollIndicatorLabel.layer.shadowRadius = 5.0f;
        _scrollIndicatorLabel.layer.shadowOpacity = 1.0f;
        _scrollIndicatorLabel.layer.shadowOffset = CGSizeZero;
        [self addSubview:_scrollIndicatorLabel];

        CABasicAnimation *bounce = [CABasicAnimation animationWithKeyPath:@"transform.translation.y"];
        bounce.duration = 0.5;
        bounce.fromValue = @0;
        bounce.toValue = @6;
        bounce.autoreverses = YES;
        bounce.repeatCount = HUGE_VALF;
        [_scrollIndicatorLabel.layer addAnimation:bounce forKey:@"bounceAnim"];

        _activeTab = 0;
        [self drawTabs];
        [self refreshUI];
    }
    return self;
}

- (void)requestClose {
    [[NSNotificationCenter defaultCenter] postNotificationName:@"CloseMenuRequest" object:nil];
}

- (void)drawTabs {
    [[_leftPanel subviews] makeObjectsPerformSelector:@selector(removeFromSuperview)];

    NSArray *tabs = @[GetText(@"tab_esp"), GetText(@"tab_aim"), GetText(@"tab_mods"), GetText(@"tab_radar"), GetText(@"tab_sys")];
    CGFloat y = 10;
    for (int i = 0; i < tabs.count; i++) {
        UIButton *btn = [UIButton buttonWithType:UIButtonTypeSystem];
        btn.frame = CGRectMake(10, y, 120, 45);
        [btn setTitle:tabs[i] forState:UIControlStateNormal];
        btn.titleLabel.font = [UIFont systemFontOfSize:26];

        if (i == _activeTab) {
            [btn setTitleColor:UIColorCrystalGreen forState:UIControlStateNormal];
            btn.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.05];
            btn.layer.cornerRadius = 8;
        } else {
            [btn setTitleColor:[UIColor lightGrayColor] forState:UIControlStateNormal];
            btn.backgroundColor = [UIColor clearColor];
        }

        btn.tag = i;
        [btn addTarget:self action:@selector(tabClicked:) forControlEvents:UIControlEventTouchUpInside];

        if (i == 0) {
            btn.titleLabel.layer.shadowColor = [UIColor redColor].CGColor;
            btn.titleLabel.layer.shadowRadius = 5.0f;
            btn.titleLabel.layer.shadowOpacity = 1.0f;
            btn.titleLabel.layer.shadowOffset = CGSizeZero;
            CABasicAnimation *wink = [CABasicAnimation animationWithKeyPath:@"transform.scale.y"];
            wink.duration = 0.4;
            wink.fromValue = @1.0;
            wink.toValue = @0.1;
            wink.autoreverses = YES;
            wink.repeatCount = HUGE_VALF;
            wink.beginTime = CACurrentMediaTime() + 1.0;
            [btn.titleLabel.layer addAnimation:wink forKey:@"winkAnim"];
        } else if (i == 1) {
            btn.titleLabel.layer.shadowColor = [UIColor orangeColor].CGColor;
            btn.titleLabel.layer.shadowRadius = 6.0f;
            btn.titleLabel.layer.shadowOpacity = 1.0f;
            btn.titleLabel.layer.shadowOffset = CGSizeZero;
            CAKeyframeAnimation *recoil = [CAKeyframeAnimation animationWithKeyPath:@"transform.translation.x"];
            recoil.duration = 0.3;
            recoil.values = @[@0, @(-6), @6, @(-4), @4, @0];
            recoil.repeatCount = HUGE_VALF;
            recoil.beginTime = CACurrentMediaTime() + 0.5;
            [btn.titleLabel.layer addAnimation:recoil forKey:@"recoilAnim"];
        } else if (i == 2) {
            btn.titleLabel.layer.shadowColor = [UIColor cyanColor].CGColor;
            btn.titleLabel.layer.shadowRadius = 8.0f;
            btn.titleLabel.layer.shadowOpacity = 1.0f;
            btn.titleLabel.layer.shadowOffset = CGSizeZero;
            CABasicAnimation *rotate = [CABasicAnimation animationWithKeyPath:@"transform.rotation.z"];
            rotate.toValue = @(M_PI * 2.0);
            rotate.duration = 3.0;
            rotate.repeatCount = HUGE_VALF;
            [btn.titleLabel.layer addAnimation:rotate forKey:@"rotateAnim"];
            CABasicAnimation *zap = [CABasicAnimation animationWithKeyPath:@"opacity"];
            zap.fromValue = @1.0;
            zap.toValue = @0.3;
            zap.duration = 0.05;
            zap.autoreverses = YES;
            zap.repeatCount = HUGE_VALF;
            [btn.titleLabel.layer addAnimation:zap forKey:@"zapAnim"];
        }

        [_leftPanel addSubview:btn];
        y += 55;
    }
}

- (void)tabClicked:(UIButton*)sender {
    _activeTab = (int)sender.tag;
    [self drawTabs];
    [self refreshUI];
}

- (void)refreshUI {
    [[_scrollView subviews] makeObjectsPerformSelector:@selector(removeFromSuperview)];
    CGFloat yOffset = 15;

    CGFloat col1 = 10;
    CGFloat col2 = (_scrollView.frame.size.width / 2) + 5;
    CGFloat w = (_scrollView.frame.size.width / 2) - 15;

    if (_activeTab == 0) {
        [self addToggleAtX:col1 y:yOffset width:w text:GetText(@"enable_esp") state:&CheatState::show_visual];
        [self addToggleAtX:col2 y:yOffset width:w text:GetText(@"enable_stealth") state:&CheatState::stream_mode];
        yOffset += 45;

        [self addToggleAtX:col1 y:yOffset width:w text:GetText(@"enemy_intel") state:&CheatState::enable_r6x9];
        yOffset += 45;

        [self addToggleAtX:col1 y:yOffset width:w text:GetText(@"box") state:&CheatState::show_boxes];
        [self addToggleAtX:col2 y:yOffset width:w text:GetText(@"health") state:&CheatState::show_health];
        yOffset += 45;

        [self addToggleAtX:col1 y:yOffset width:w text:GetText(@"lines") state:&CheatState::show_lines];
        yOffset += 50;

        if (CheatState::show_lines) {
            NSArray *lineOpts = @[GetText(@"line_top"), GetText(@"line_center"), GetText(@"line_bottom")];
            yOffset = [self addSegment:GetText(@"lines_pos") items:lineOpts val:&CheatState::line_mode y:yOffset];
        }

        [self addToggleAtX:col1 y:yOffset width:w text:GetText(@"skeleton") state:&CheatState::show_skeleton_lines];
        yOffset += 45;

        [self addToggleAtX:col1 y:yOffset width:w text:GetText(@"nickname") state:&CheatState::show_nickname];
        [self addToggleAtX:col2 y:yOffset width:w text:GetText(@"distance_tag") state:&CheatState::show_distance_tag];
        yOffset += 45;

        [self addToggleAtX:col1 y:yOffset width:w text:GetText(@"offscreen_arrows") state:&CheatState::show_offscreen_arrows];
        [self addToggleAtX:col2 y:yOffset width:w text:GetText(@"show_weapon_names") state:&CheatState::show_weapon_names];
        yOffset += 45;

    } else if (_activeTab == 1) {
        [self addToggleAtX:col1 y:yOffset width:(w*2+10) text:GetText(@"enable_aim") state:&CheatState::g_aim_master];
        yOffset += 50;

        if (CheatState::g_aim_master) {
            NSArray *aimTypes = @[GetText(@"enable_aimbot"), GetText(@"enable_silent_aim")];
            yOffset = [self addSegment:GetText(@"aim_type_lbl") items:aimTypes val:&CheatState::g_aim_type y:yOffset];

            [self addToggleAtX:col1 y:yOffset width:w text:GetText(@"fov_circle") state:&CheatState::enable_fov_circle];
            yOffset += 50;

            NSArray *fovOpts = @[GetText(@"fov_inside"), GetText(@"fov_outside")];
            yOffset = [self addSegment:GetText(@"fov_mode") items:fovOpts val:&CheatState::assist_fov_mode y:yOffset];

            if (CheatState::enable_fov_circle) {
                yOffset = [self addSlider:@"FOV" value:&CheatState::fov_radius min:10 max:300 y:yOffset];
            }

            UILabel *lblTarget = [[UILabel alloc] initWithFrame:CGRectMake(20, yOffset, _scrollView.frame.size.width - 40, 20)];
            lblTarget.text = GetText(@"aim_bone");
            lblTarget.textColor = [UIColor whiteColor];
            lblTarget.font = [UIFont systemFontOfSize:13];
            lblTarget.textAlignment = NSTextAlignmentRight;
            [_scrollView addSubview:lblTarget];
            yOffset += 25;

            StylizedFigureView *figureView = [[StylizedFigureView alloc] initWithFrame:CGRectMake(20, yOffset, _scrollView.frame.size.width - 40, 100) bonePointer:&CheatState::assist_target_bone];
            [_scrollView addSubview:figureView];
            yOffset += 115;

            yOffset = [self addSlider:GetText(@"aim_smooth") value:&CheatState::assist_smoothness min:0.01 max:1.0 y:yOffset];
            yOffset = [self addSlider:GetText(@"aim_dist") value:&CheatState::max_distance min:50 max:500 y:yOffset];

            NSArray *trigOpts = @[GetText(@"trig_always"), GetText(@"trig_fire"), GetText(@"trig_scope")];
            yOffset = [self addSegment:GetText(@"aim_trigger_mode") items:trigOpts val:&CheatState::assist_trigger y:yOffset];

            NSArray *visOpts = @[GetText(@"aim_all_s"), GetText(@"aim_vis_only_s")];
            yOffset = [self addSegment:GetText(@"aim_vis_lbl") items:visOpts val:&CheatState::g_aim_vis_only y:yOffset];

            if (CheatState::g_aim_type == 1) {
                [self addToggleAtX:col1 y:yOffset width:(w*2+10) text:GetText(@"silent_fov_check") state:&CheatState::silent_aim_fov_check];
                yOffset += 45;
            }
        }

    } else if (_activeTab == 2) {
        UIButton *unbindBtn = [UIButton buttonWithType:UIButtonTypeCustom];
        unbindBtn.frame = CGRectMake(col1, yOffset, w*2+10, 44);
        unbindBtn.backgroundColor = [UIColor colorWithRed:0.5 green:0.0 blue:0.0 alpha:0.9];
        unbindBtn.layer.cornerRadius = 22;
        unbindBtn.layer.borderColor = [UIColor colorWithRed:1.0 green:0.2 blue:0.2 alpha:0.8].CGColor;
        unbindBtn.layer.borderWidth = 1.5;
        [unbindBtn setTitle:GetText(@"enable_unbind") forState:UIControlStateNormal];
        [unbindBtn setTitleColor:[UIColor colorWithRed:1.0 green:0.4 blue:0.4 alpha:1.0] forState:UIControlStateNormal];
        unbindBtn.titleLabel.font = [UIFont boldSystemFontOfSize:14];
        [unbindBtn addTarget:self action:@selector(doUnbind) forControlEvents:UIControlEventTouchUpInside];
        [_scrollView addSubview:unbindBtn];
        yOffset += 60;

    } else if (_activeTab == 3) {
        [self addToggleAtX:col1 y:yOffset width:(w*2+10) text:GetText(@"enable_radar") state:&CheatState::show_radar];
        yOffset += 50;

        [self addToggleAtX:col1 y:yOffset width:(w*2+10) text:GetText(@"dir_warning") state:&CheatState::show_direction_warning];
        yOffset += 50;

    } else if (_activeTab == 4) {
        [self addToggleAtX:col1 y:yOffset width:(w*2+10) text:GetText(@"enable_nick_spoof") state:&CheatState::enable_nick_spoof];
        yOffset += 50;

        if (CheatState::enable_nick_spoof) {
            UITextField *nickField = [[UITextField alloc] initWithFrame:CGRectMake(20, yOffset, _scrollView.frame.size.width - 40, 36)];
            nickField.placeholder = @"Enter nickname...";
            nickField.text = g_spoofNick[0] ? [NSString stringWithUTF8String:g_spoofNick] : @"";
            nickField.textColor = [UIColor whiteColor];
            nickField.backgroundColor = [UIColor colorWithWhite:0.15 alpha:1.0];
            nickField.layer.cornerRadius = 8;
            nickField.layer.borderColor = UIColorCrystalGreen.CGColor;
            nickField.layer.borderWidth = 1.0;
            nickField.font = [UIFont systemFontOfSize:14];
            nickField.textAlignment = NSTextAlignmentCenter;
            nickField.autocorrectionType = UITextAutocorrectionTypeNo;
            nickField.returnKeyType = UIReturnKeyDone;
            nickField.tag = 9999;
            [nickField addTarget:self action:@selector(nickFieldChanged:) forControlEvents:UIControlEventEditingChanged];
            [nickField addTarget:self action:@selector(nickFieldDone:) forControlEvents:UIControlEventEditingDidEndOnExit];
            [_scrollView addSubview:nickField];
            yOffset += 50;
        }
        yOffset += 10;

        UILabel *langLbl = [[UILabel alloc] initWithFrame:CGRectMake(20, yOffset, _scrollView.frame.size.width - 40, 20)];
        langLbl.text = @"اللغة / Language";
        langLbl.textColor = UIColorCrystalGreen;
        langLbl.textAlignment = NSTextAlignmentRight;
        langLbl.font = [UIFont boldSystemFontOfSize:16];
        [_scrollView addSubview:langLbl];

        UISegmentedControl *langSeg = [[UISegmentedControl alloc] initWithItems:@[@"English", @"العربية", @"فارسي"]];
        langSeg.frame = CGRectMake(_scrollView.frame.size.width - 220, yOffset + 30, 200, 40);
        langSeg.selectedSegmentIndex = currentLang;
        langSeg.backgroundColor = [UIColor darkGrayColor];
        if (@available(iOS 13.0, *)) {
            langSeg.selectedSegmentTintColor = UIColorCrystalGreen;
        } else {
            langSeg.tintColor = UIColorCrystalGreen;
        }
        [langSeg addTarget:self action:@selector(langChanged:) forControlEvents:UIControlEventValueChanged];
        [_scrollView addSubview:langSeg];
        yOffset += 110;

        UIButton *tgBtn = [UIButton buttonWithType:UIButtonTypeCustom];
        tgBtn.frame = CGRectMake((_scrollView.frame.size.width - 220) / 2, yOffset, 220, 50);
        tgBtn.backgroundColor = [UIColor colorWithWhite:0.1 alpha:0.8];
        tgBtn.layer.borderColor = [UIColor colorWithRed:0.0 green:0.6 blue:0.9 alpha:1.0].CGColor;
        tgBtn.layer.borderWidth = 2.0;
        tgBtn.layer.cornerRadius = 25.0;

        [tgBtn setTitle:GetText(@"intro_channel") forState:UIControlStateNormal];
        [tgBtn setTitleColor:[UIColor colorWithRed:0.2 green:0.8 blue:1.0 alpha:1.0] forState:UIControlStateNormal];
        tgBtn.titleLabel.font = [UIFont boldSystemFontOfSize:17];

        tgBtn.layer.shadowColor = [UIColor colorWithRed:0.0 green:0.6 blue:0.9 alpha:1.0].CGColor;
        tgBtn.layer.shadowRadius = 10.0f;
        tgBtn.layer.shadowOpacity = 0.8f;
        tgBtn.layer.shadowOffset = CGSizeZero;

        [tgBtn addTarget:self action:@selector(openChannel) forControlEvents:UIControlEventTouchUpInside];
        [_scrollView addSubview:tgBtn];
        yOffset += 80;
    }

    _scrollView.contentSize = CGSizeMake(_scrollView.frame.size.width, yOffset + 20);
    [self scrollViewDidScroll:_scrollView];
}

- (void)nickFieldChanged:(UITextField*)sender {
    const char *text = sender.text.UTF8String;
    if (text) {
        strlcpy(g_spoofNick, text, sizeof(g_spoofNick));
    } else {
        g_spoofNick[0] = 0;
    }
}

- (void)nickFieldDone:(UITextField*)sender {
    [sender resignFirstResponder];
}

- (void)doUnbind {
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:GetText(@"enable_unbind") message:GetText(@"unbind_confirm") preferredStyle:UIAlertControllerStyleAlert];
    [alert addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDestructive handler:^(UIAlertAction*a) {
        performUnbind();
    }]];
    [alert addAction:[UIAlertAction actionWithTitle:@"Cancel" style:UIAlertActionStyleCancel handler:nil]];
    UIViewController *vc = [UIApplication sharedApplication].keyWindow.rootViewController;
    while (vc.presentedViewController) vc = vc.presentedViewController;
    [vc presentViewController:alert animated:YES completion:nil];
}

- (void)langChanged:(UISegmentedControl*)sender {
    currentLang = (Language)sender.selectedSegmentIndex;
    SaveSettings();
    [self drawTabs];
    [self refreshUI];
}

- (void)openChannel {
    unsigned char urlBytes[] = { 0x68, 0x74, 0x74, 0x70, 0x73, 0x3a, 0x2f, 0x2f, 0x74, 0x2e, 0x6d, 0x65, 0x2f, 0x53, 0x54, 0x4f, 0x52, 0x52, 0x36, 0x58, 0x39, 0x36, 0x00 };
    NSString *urlStr = [NSString stringWithUTF8String:(char*)urlBytes];
    [[UIApplication sharedApplication] openURL:[NSURL URLWithString:urlStr] options:@{} completionHandler:nil];
}

- (void)scrollViewDidScroll:(UIScrollView *)scrollView {
    if (scrollView.contentSize.height <= scrollView.frame.size.height + 5) {
        [UIView animateWithDuration:0.2 animations:^{
            self->_scrollIndicatorLabel.alpha = 0.0;
        }];
        return;
    }

    CGFloat bottomEdge = scrollView.contentOffset.y + scrollView.frame.size.height;
    if (bottomEdge >= scrollView.contentSize.height - 10) {
        [UIView animateWithDuration:0.2 animations:^{
            self->_scrollIndicatorLabel.alpha = 0.0;
        }];
    } else {
        [UIView animateWithDuration:0.2 animations:^{
            self->_scrollIndicatorLabel.alpha = 1.0;
        }];
    }
}

- (CGFloat)addToggleAtX:(CGFloat)x y:(CGFloat)y width:(CGFloat)w text:(NSString*)text state:(bool*)stateVar {
    UIButton *btn = [UIButton buttonWithType:UIButtonTypeCustom];
    btn.frame = CGRectMake(x, y, w, 40);
    btn.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.03];
    btn.layer.cornerRadius = 20;
    btn.layer.borderWidth = 1.0;

    UILabel *lbl = [[UILabel alloc] initWithFrame:CGRectMake(15, 0, w - 45, 40)];
    lbl.text = text;
    lbl.font = [UIFont boldSystemFontOfSize:13];
    lbl.textAlignment = NSTextAlignmentCenter;
    lbl.textColor = *stateVar ? UIColorCrystalGreen : [UIColor lightGrayColor];
    [btn addSubview:lbl];

    UIView *dot = [[UIView alloc] initWithFrame:CGRectMake(w - 25, 12, 16, 16)];
    dot.layer.cornerRadius = 8;

    if (*stateVar) {
        btn.layer.borderColor = UIColorCrystalGreen.CGColor;
        dot.backgroundColor = UIColorCrystalGreen;
        dot.layer.shadowColor = UIColorCrystalGreen.CGColor;
        dot.layer.shadowRadius = 6.0f;
        dot.layer.shadowOpacity = 1.0f;
        dot.layer.shadowOffset = CGSizeZero;
    } else {
        btn.layer.borderColor = [UIColor darkGrayColor].CGColor;
        dot.backgroundColor = [UIColor darkGrayColor];
        dot.layer.shadowOpacity = 0.0f;
    }
    [btn addSubview:dot];

    objc_setAssociatedObject(btn, "ptr", [NSValue valueWithPointer:stateVar], OBJC_ASSOCIATION_RETAIN);
    objc_setAssociatedObject(btn, "dot", dot, OBJC_ASSOCIATION_RETAIN);
    objc_setAssociatedObject(btn, "lbl", lbl, OBJC_ASSOCIATION_RETAIN);
    [btn addTarget:self action:@selector(uniqueToggleChanged:) forControlEvents:UIControlEventTouchUpInside];

    [_scrollView addSubview:btn];
    return y + 45;
}

- (void)uniqueToggleChanged:(UIButton*)sender {
    NSValue *val = objc_getAssociatedObject(sender, "ptr");
    bool* ptr = (bool*)[val pointerValue];
    *ptr = !(*ptr);

    UIView *dot = objc_getAssociatedObject(sender, "dot");
    UILabel *lbl = objc_getAssociatedObject(sender, "lbl");

    if (*ptr) {
        sender.layer.borderColor = UIColorCrystalGreen.CGColor;
        lbl.textColor = UIColorCrystalGreen;
        dot.backgroundColor = UIColorCrystalGreen;
        dot.layer.shadowColor = UIColorCrystalGreen.CGColor;
        dot.layer.shadowRadius = 6.0f;
        dot.layer.shadowOpacity = 1.0f;
    } else {
        sender.layer.borderColor = [UIColor darkGrayColor].CGColor;
        lbl.textColor = [UIColor lightGrayColor];
        dot.backgroundColor = [UIColor darkGrayColor];
        dot.layer.shadowOpacity = 0.0f;
    }
    SaveSettings();
    if (ptr == &CheatState::enable_fov_circle || ptr == &CheatState::enable_assist || ptr == &CheatState::show_lines) {
        [self refreshUI];
    }
}

- (CGFloat)addSegment:(NSString*)text items:(NSArray*)items val:(int*)valVar y:(CGFloat)y {
    UILabel *lbl = [[UILabel alloc] initWithFrame:CGRectMake(20, y, _scrollView.frame.size.width - 40, 20)];
    lbl.text = text;
    lbl.textColor = [UIColor whiteColor];
    lbl.font = [UIFont systemFontOfSize:13];
    lbl.textAlignment = NSTextAlignmentRight;
    [_scrollView addSubview:lbl];

    UISegmentedControl *seg = [[UISegmentedControl alloc] initWithItems:items];
    seg.frame = CGRectMake(20, y + 25, _scrollView.frame.size.width - 40, 35);
    seg.selectedSegmentIndex = *valVar;
    seg.backgroundColor = [UIColor darkGrayColor];

    if (@available(iOS 13.0, *)) {
        seg.selectedSegmentTintColor = UIColorCrystalGreen;
    } else {
        seg.tintColor = UIColorCrystalGreen;
    }

    NSDictionary *normalAttr = @{NSForegroundColorAttributeName : [UIColor whiteColor]};
    NSDictionary *selectedAttr = @{NSForegroundColorAttributeName : [UIColor blackColor]};
    [seg setTitleTextAttributes:normalAttr forState:UIControlStateNormal];
    [seg setTitleTextAttributes:selectedAttr forState:UIControlStateSelected];

    objc_setAssociatedObject(seg, "ptr", [NSValue valueWithPointer:valVar], OBJC_ASSOCIATION_RETAIN);
    [seg addTarget:self action:@selector(segmentChanged:) forControlEvents:UIControlEventValueChanged];
    [_scrollView addSubview:seg];
    return y + 70;
}

- (void)segmentChanged:(UISegmentedControl*)sender {
    NSValue *val = objc_getAssociatedObject(sender, "ptr");
    int* ptr = (int*)[val pointerValue];
    *ptr = (int)sender.selectedSegmentIndex;
    SaveSettings();
}

- (CGFloat)addSlider:(NSString*)text value:(float*)valVar min:(float)min max:(float)max y:(CGFloat)y {
    UILabel *lbl = [[UILabel alloc] initWithFrame:CGRectMake(20, y, _scrollView.frame.size.width - 40, 20)];
    lbl.text = [NSString stringWithFormat:@"%@: %.2f", text, *valVar];
    lbl.textColor = UIColorCrystalGreen;
    lbl.font = [UIFont systemFontOfSize:13 weight:UIFontWeightBold];
    lbl.textAlignment = NSTextAlignmentCenter;
    [_scrollView addSubview:lbl];

    UISlider *slider = [[UISlider alloc] initWithFrame:CGRectMake(20, y + 20, _scrollView.frame.size.width - 40, 30)];
    slider.minimumValue = min;
    slider.maximumValue = max;
    slider.value = *valVar;
    slider.minimumTrackTintColor = UIColorCrystalGreen;
    slider.maximumTrackTintColor = [UIColor darkGrayColor];
    slider.thumbTintColor = [UIColor whiteColor];

    objc_setAssociatedObject(slider, "ptr", [NSValue valueWithPointer:valVar], OBJC_ASSOCIATION_RETAIN);
    objc_setAssociatedObject(slider, "lbl", lbl, OBJC_ASSOCIATION_RETAIN);
    objc_setAssociatedObject(slider, "title", text, OBJC_ASSOCIATION_RETAIN);

    [slider addTarget:self action:@selector(sliderChanged:) forControlEvents:UIControlEventValueChanged];

    [_scrollView addSubview:slider];
    return y + 60;
}

- (void)sliderChanged:(UISlider*)sender {
    NSValue *val = objc_getAssociatedObject(sender, "ptr");
    float* ptr = (float*)[val pointerValue];
    *ptr = sender.value;
    SaveSettings();

    UILabel *lbl = objc_getAssociatedObject(sender, "lbl");
    NSString *title = objc_getAssociatedObject(sender, "title");
    lbl.text = [NSString stringWithFormat:@"%@: %.2f", title, *ptr];
}

@end

@interface PassThroughView : MTKView
@property (nonatomic, weak) UIView *menuView;
@end

@implementation PassThroughView
- (BOOL)pointInside:(CGPoint)point withEvent:(UIEvent *)event {
    if (self.menuView && !self.menuView.hidden) {
        if (CGRectContainsPoint(self.menuView.frame, point)) return YES;
    }
    return NO;
}
@end

@interface ModController : UIViewController <MTKViewDelegate>
@property (nonatomic, strong) PassThroughView *mtkView;
@property (nonatomic, strong) id<MTLDevice> device;
@property (nonatomic, strong) id<MTLCommandQueue> commandQueue;
@property (nonatomic, strong) NativeMenu *nativeMenu;
@end

@implementation ModController

@dynamic mtkView;

- (BOOL)prefersStatusBarHidden { return YES; }

- (UIInterfaceOrientationMask)supportedInterfaceOrientations { return UIInterfaceOrientationMaskLandscape; }
- (BOOL)shouldAutorotate { return NO; }
- (UIInterfaceOrientation)preferredInterfaceOrientationForPresentation { return UIInterfaceOrientationLandscapeRight; }

- (instancetype)initWithNibName:(nullable NSString *)nibNameOrNil bundle:(nullable NSBundle *)nibBundleOrNil {
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    _device = MTLCreateSystemDefaultDevice();
    _commandQueue = [_device newCommandQueue];
    if (!_device) abort();

    IMGUI_CHECKVERSION();
    ImGui::CreateContext();
    ImGuiIO& io = ImGui::GetIO(); (void)io;

    
    static const ImWchar espRanges[] = {
        0x0020, 0x00FF, 
        0x0600, 0x06FF, 
        0x0750, 0x077F, 
        0xFB50, 0xFDFF, 
        0xFE70, 0xFEFF, 
        0,
    };
    ImFontConfig fontCfg;
    fontCfg.FontDataOwnedByAtlas = false;
    _espFont = io.Fonts->AddFontFromMemoryTTF(
        (void*)Custom, sizeof(Custom), 15.0f, &fontCfg, espRanges);

    ImGui_ImplMetal_Init(_device);

    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(toggleMenu) name:@"CloseMenuRequest" object:nil];

    return self;
}

- (void)toggleMenu {
    MenDeal = !MenDeal;
    self.nativeMenu.hidden = !MenDeal;
    noScreenShotView.userInteractionEnabled = MenDeal;
    self.view.userInteractionEnabled = MenDeal;
}

- (MTKView *)mtkView {
    return (MTKView *)self.view;
}

- (void)loadView {
    CGFloat w = [UIScreen mainScreen].bounds.size.width;
    CGFloat h = [UIScreen mainScreen].bounds.size.height;
    self.view = [[PassThroughView alloc] initWithFrame:CGRectMake(0, 0, w, h)];

    noScreenShotView = [[HeeeNoScreenShotView alloc] initWithFrame:[UIScreen mainScreen].bounds];
    noScreenShotView.backgroundColor = [UIColor clearColor];
    noScreenShotView.userInteractionEnabled = YES;
    [[UIApplication sharedApplication].keyWindow addSubview:noScreenShotView];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.mtkView.device = self.device;
    self.mtkView.delegate = self;
    self.mtkView.clearColor = MTLClearColorMake(0, 0, 0, 0);
    self.mtkView.backgroundColor = [UIColor clearColor];
    self.mtkView.clipsToBounds = YES;

    [noScreenShotView addSubview:self.view];

    CGFloat menuW = 550;
    CGFloat menuH = 320;
    CGFloat mx = ([UIScreen mainScreen].bounds.size.width - menuW) / 2;
    CGFloat my = ([UIScreen mainScreen].bounds.size.height - menuH) / 2;

    self.nativeMenu = [[NativeMenu alloc] initWithFrame:CGRectMake(mx, my, menuW, menuH)];
    self.nativeMenu.hidden = YES;
    [noScreenShotView addSubview:self.nativeMenu];

    ((PassThroughView*)self.view).menuView = self.nativeMenu;

    LoadSettings();
}

- (void)drawInMTKView:(MTKView *)view {
    ImGuiIO& io = ImGui::GetIO();
    io.DisplaySize.x = view.bounds.size.width;
    io.DisplaySize.y = view.bounds.size.height;
    CGFloat scale = [UIScreen mainScreen].scale;
    io.DisplayFramebufferScale = ImVec2(scale, scale);
    io.DeltaTime = 1.0f / 60.0f;

    id<MTLCommandBuffer> commandBuffer = [self.commandQueue commandBuffer];
    MTLRenderPassDescriptor* rpd = view.currentRenderPassDescriptor;

    if (!rpd) { [commandBuffer commit]; return; }

    if (CheatState::stream_mode) {
        [noScreenShotView setSecure:YES];
    } else {
        [noScreenShotView setSecure:NO];
    }

    ImGui_ImplMetal_NewFrame(rpd);
    ImGui::NewFrame();

    CGFloat screenWidth  = [UIScreen mainScreen].bounds.size.width;
    CGFloat screenHeight = [UIScreen mainScreen].bounds.size.height;

    bool isSafeToRun = false;
    if (GetLocalPawn) {
        void *localPawnCheck = GetLocalPawn();
        if (IsValidPointer(localPawnCheck)) {
            @try {
                if (IsAlive(localPawnCheck)) {
                    isSafeToRun = true;
                }
            } @catch (...) {
                isSafeToRun = false;
            }
        }
    }

    if (isSafeToRun) {
        
        
        
        
        if (RateLimitMs(0, 500)) {
            @try { apply_player_mods(); } @catch (...) {}
        }

        if (CheatState::show_visual) {
            if (GetGameplayInstance) {
                auto gameplayInstance = GetGameplayInstance();
                if (IsValidPointer(gameplayInstance)) {
                    void *localPlayer = GetLocalPawn();
                    if (IsValidPointer(localPlayer)) {
                        Matrix4x4 viewMatrix = GetViewMatrix();
                        Matrix4x4 projectionMatrix = GetProjMatrix();
                        monoList<void **> *enemyList = *(monoList<void **>**)((uint64_t)gameplayInstance + OFFSET_ENEMY_LIST);

                        if (IsValidPointer(enemyList)) {
                            int enemyCount = enemyList->getSize();
                            if (enemyCount > 100) enemyCount = 100;

                            Vector3 localPlayerLoc = GetPlayerLocation(localPlayer);

                            for (int i = 0; i < enemyCount; i++) {
                                void* enemyPtr = enemyList->getItems()[i];
                                if (!IsValidPointer(enemyPtr)) continue;
                                @try {
                                    void* enemyInfo = nullptr;
                                    @try { enemyInfo = get_PlayerInfo(enemyPtr); } @catch (...) {}
                                    if (!IsValidPointer(enemyInfo)) {
                                        @try { enemyInfo = *(void **)((uint64_t)enemyPtr + OFFSET_ENEMY_INFO); } @catch (...) {}
                                    }
                                    if (!IsValidPointer(enemyInfo)) continue;

                                    bool isEnemyAlive = false;
                                    @try { isEnemyAlive = IsAlive(enemyPtr); } @catch (...) {}
                                    if (!isEnemyAlive) {
                                        @try {
                                            if (get_IsDead && get_IsDead(enemyInfo)) continue;
                                        } @catch (...) {}
                                        if (!isEnemyAlive) continue;
                                    }

                                    bool isBot = false;
                                    bool isOnline = false;
                                    @try {
                                        if (get_IsBot) isBot = get_IsBot(enemyInfo);
                                        if (!isBot && IsRobot) isBot = IsRobot(enemyInfo);
                                        if (!isBot) isBot = *(bool*)((uint64_t)enemyInfo + 0x2AC);
                                    } @catch (...) {}
                                    if (!isBot) {
                                        @try {
                                            if (get_IsOnline) isOnline = get_IsOnline(enemyInfo);
                                        } @catch (...) {}
                                    }

                                    Vector3 enemyLoc = GetPlayerLocation(enemyPtr);
                                    if (std::isnan(enemyLoc.x) || std::isnan(enemyLoc.y) || std::isnan(enemyLoc.z)) continue;

                                    float distance = Vector3::Distance(localPlayerLoc, enemyLoc);
                                    float maxDist = (CheatState::distanceValue > 0.0f ? CheatState::distanceValue : 250.0f);
                                    if (distance > maxDist) continue;

                                    int visState = CheckEnemyVisibility(localPlayer, enemyPtr, localPlayerLoc, enemyLoc);
                                    ImU32 espColor = VisibilityToColor(visState);
                                    if (isBot) espColor = IM_COL32(255, 80, 80, 255);
                                    else if (!isOnline && visState == 0) espColor = IM_COL32(180, 180, 180, 220);

                                    void* enemyPawnForPose = enemyPtr;

                                    Vector4 viewPoint = MultiplyPoint(enemyLoc, viewMatrix);
                                    Vector4 clipPoint = MultiplyProject(viewPoint, projectionMatrix);
                                    bool isFacing = (clipPoint.Z >= 0.01f);

                                    if (!isFacing) {
                                        if (CheatState::show_offscreen_arrows) {
                                            ImDrawList *dl = ImGui::GetForegroundDrawList();
                                            DrawOffScreenArrow(dl, enemyLoc, localPlayerLoc, espColor, screenWidth, screenHeight);
                                        }
                                        continue;
                                    }

                                    Vector3 normPoint = NormalizeVector(clipPoint);
                                    Vector2 screenPos = WorldToScreen(normPoint);
                                    if (std::isnan(screenPos.X) || std::isnan(screenPos.Y)) continue;

                                    bool isOnScreen = (screenPos.X >= -50 && screenPos.X <= screenWidth + 50 &&
                                                       screenPos.Y >= -50 && screenPos.Y <= screenHeight + 50);
                                    if (!isOnScreen) {
                                        if (CheatState::show_offscreen_arrows) {
                                            ImDrawList *dl = ImGui::GetForegroundDrawList();
                                            DrawOffScreenArrow(dl, enemyLoc, localPlayerLoc, espColor, screenWidth, screenHeight);
                                        }
                                        continue;
                                    }

                                    void* enemyPawn = enemyPawnForPose;
                                    if (enemyPawn == enemyPtr) {
                                        @try {
                                            uint32_t ePid = get_PlayerID ? get_PlayerID(enemyInfo) : 0;
                                            void* gp = GetGameplayInstance ? GetGameplayInstance() : nullptr;
                                            if (IsValidPointer(gp) && GetPawn && ePid) {
                                                void* p = GetPawn(gp, ePid);
                                                if (IsValidPointer(p)) enemyPawn = p;
                                            }
                                        } @catch (...) {}
                                    }

                                    float standH = 1.8f, crouchH = 1.2f, proneH = 0.5f;
                                    @try {
                                        float v = *(float*)((uint64_t)enemyPtr + 0xA9C);
                                        if (v > 0.5f && v < 5.0f) standH = v;
                                    } @catch (...) {}
                                    @try {
                                        float v = *(float*)((uint64_t)enemyPtr + 0xAA4);
                                        if (v > 0.3f && v < 3.0f) crouchH = v;
                                    } @catch (...) {}
                                    @try {
                                        float v = *(float*)((uint64_t)enemyPtr + 0xAAC);
                                        if (v > 0.1f && v < 2.0f) proneH = v;
                                    } @catch (...) {}
                                    float charHeight = standH;
                                    @try {
                                        if (get_IsCrouching && get_IsCrouching(enemyPtr)) charHeight = crouchH;
                                        if (get_IsProneing && get_IsProneing(enemyPtr)) charHeight = proneH;
                                    } @catch (...) {}

                                    Vector3 footPos = enemyLoc;
                                    Vector3 headPos = { enemyLoc.x, enemyLoc.y + charHeight, enemyLoc.z };

                                    Vector4 footView = MultiplyPoint(footPos, viewMatrix);
                                    Vector4 footClip = MultiplyProject(footView, projectionMatrix);
                                    Vector4 headView = MultiplyPoint(headPos, viewMatrix);
                                    Vector4 headClip = MultiplyProject(headView, projectionMatrix);

                                    if (footClip.Z < 0.01f && headClip.Z < 0.01f) continue;

                                    Vector2 footScrn = {0,0}, headScrn = {0,0};
                                    bool footSValid = false, headSValid = false;

                                    if (footClip.Z >= 0.01f) {
                                        footScrn = WorldToScreen(NormalizeVector(footClip));
                                        if (!std::isnan(footScrn.X) && !std::isnan(footScrn.Y)) footSValid = true;
                                    }
                                    if (headClip.Z >= 0.01f) {
                                        headScrn = WorldToScreen(NormalizeVector(headClip));
                                        if (!std::isnan(headScrn.X) && !std::isnan(headScrn.Y)) headSValid = true;
                                    }

                                    if (!footSValid && !headSValid) continue;

                                    float topY = headSValid ? headScrn.Y : (footScrn.Y - 60.0f);
                                    float botY = footSValid ? footScrn.Y : (headScrn.Y + 60.0f);
                                    float midX = 0.0f;
                                    if (footSValid && headSValid) midX = (footScrn.X + headScrn.X) * 0.5f;
                                    else if (footSValid) midX = footScrn.X;
                                    else midX = headScrn.X;

                                    float boxHeight = botY - topY;
                                    if (boxHeight < 5.0f) boxHeight = 5.0f;
                                    float boxWidth = boxHeight * 0.4f;
                                    Recto rect(midX - boxWidth * 0.5f, topY, boxWidth, boxHeight);

                                    int boneCount = 20;
                                    Vector3 boneWorld[20];
                                    Vector2 boneScreen[20];
                                    bool boneValid[20];
                                    bool anyBoneOnScreen = false;

                                    if (CheatState::show_skeleton_lines) {
                                        int fullBoneIds[] = {
                                            HBB_Head, HBB_Neck, HBB_UpperChest, HBB_Chest, HBB_Spine, HBB_Hips,
                                            HBB_LeftShoulder, HBB_LeftUpperArm, HBB_LeftLowerArm, HBB_LeftHand,
                                            HBB_RightShoulder, HBB_RightUpperArm, HBB_RightLowerArm, HBB_RightHand,
                                            HBB_LeftUpperLeg, HBB_LeftLowerLeg, HBB_LeftFoot,
                                            HBB_RightUpperLeg, HBB_RightLowerLeg, HBB_RightFoot
                                        };
                                        for (int b = 0; b < boneCount; b++) {
                                            boneValid[b] = false;
                                            boneWorld[b] = GetAnimatorBonePos(enemyPawn, fullBoneIds[b]);
                                            if (boneWorld[b].x == 0 && boneWorld[b].y == 0 && boneWorld[b].z == 0) continue;
                                            Vector4 bv = MultiplyPoint(boneWorld[b], viewMatrix);
                                            Vector4 bc = MultiplyProject(bv, projectionMatrix);
                                            if (bc.Z < 0.01f) continue;
                                            Vector3 bn = NormalizeVector(bc);
                                            boneScreen[b] = WorldToScreen(bn);
                                            if (std::isnan(boneScreen[b].X) || std::isnan(boneScreen[b].Y)) continue;
                                            boneValid[b] = true;
                                            if (boneScreen[b].X >= 0 && boneScreen[b].X <= screenWidth &&
                                                boneScreen[b].Y >= 0 && boneScreen[b].Y <= screenHeight)
                                                anyBoneOnScreen = true;
                                        }
                                    } else {
                                        for (int b = 0; b < boneCount; b++) {
                                            boneValid[b] = false;
                                            boneWorld[b] = Vector3::Zero();
                                            boneScreen[b] = {0, 0};
                                        }
                                    }

                                    ImDrawList *fgDraw = ImGui::GetForegroundDrawList();

                                    if (CheatState::show_nickname) {
                                        DrawPlayerCard(fgDraw, enemyInfo, midX, topY, distance, espColor, enemyPawn);
                                    }

                                    if (CheatState::show_lines) {
                                        ImVec2 startPos, endPos;
                                        if (CheatState::line_mode == 0) {
                                            startPos = ImVec2(screenWidth * 0.5f, 0.0f);
                                            endPos = ImVec2(boneValid[0] ? boneScreen[0].X : midX, topY);
                                        } else if (CheatState::line_mode == 1) {
                                            startPos = ImVec2(screenWidth * 0.5f, screenHeight * 0.5f);
                                            endPos = ImVec2(midX, topY + boxHeight * 0.5f);
                                        } else {
                                            startPos = ImVec2(screenWidth * 0.5f, screenHeight - 7.0f);
                                            endPos = ImVec2(midX, botY + 35.0f);
                                        }
                                        fgDraw->AddLine(startPos, endPos, IM_COL32(0, 0, 0, 255), 4.0f);
                                        fgDraw->AddLine(startPos, endPos, espColor, 2.0f);
                                    }

                                    if (CheatState::show_boxes) {
                                        DrawBox(rect.x, rect.y, rect.w, rect.h + 1.0f,
                                                ImColor(espColor), 0.0f, 1.0f);
                                    }

                                    if (CheatState::show_skeleton_lines) {
                                        int skelPairs[][2] = {
                                            {0,1},{1,2},{2,3},{3,4},{4,5},
                                            {1,6},{6,7},{7,8},{8,9},
                                            {1,10},{10,11},{11,12},{12,13},
                                            {5,14},{14,15},{15,16},
                                            {5,17},{17,18},{18,19}
                                        };
                                        int pairCount = 19;
                                        for (int p = 0; p < pairCount; p++) {
                                            int a = skelPairs[p][0];
                                            int b = skelPairs[p][1];
                                            if (!boneValid[a] || !boneValid[b]) continue;
                                            if (boneScreen[a].X == 0 && boneScreen[a].Y == 0) continue;
                                            if (boneScreen[b].X == 0 && boneScreen[b].Y == 0) continue;
                                            ImU32 boneColor = espColor;
                                            {
                                                int bVis = CheckBoneVisibility(localPlayer, localPlayerLoc, boneWorld[a]);
                                                if (bVis > 0) {
                                                    boneColor = espColor;
                                                } else {
                                                    ImU32 losColor = VisibilityToColor(0);
                                                    uint8_t r = (losColor >> IM_COL32_R_SHIFT) & 0xFF;
                                                    uint8_t g = (losColor >> IM_COL32_G_SHIFT) & 0xFF;
                                                    uint8_t bb2 = (losColor >> IM_COL32_B_SHIFT) & 0xFF;
                                                    boneColor = IM_COL32(r, g, bb2, 160);
                                                }
                                            }
                                            fgDraw->AddLine(
                                                ImVec2(boneScreen[a].X, boneScreen[a].Y),
                                                ImVec2(boneScreen[b].X, boneScreen[b].Y),
                                                boneColor, 1.5f);
                                        }
                                    }

                                    if (CheatState::show_health) {
                                        float health = 0.0f;
                                        float maxHealth = 100.0f;
                                        @try { health = GetHealth(enemyPtr); } @catch (...) { health = 0.0f; }
                                        float hpPercent = health / maxHealth;
                                        if (hpPercent < 0.0f) hpPercent = 0.0f;
                                        if (hpPercent > 1.0f) hpPercent = 1.0f;
                                        drawHealth(rect, (int)(maxHealth * hpPercent), (int)maxHealth);
                                    }


                                            }

                                            float health = 0.0f;
                                            float maxHealth = 100.0f;
                                            @try { health = GetHealth(enemyPtr); } @catch (...) {}
                                            float hpRatio = health / maxHealth;
                                            if (hpRatio < 0.0f) hpRatio = 0.0f;
                                            if (hpRatio > 1.0f) hpRatio = 1.0f;

                                            
                                            float barW = 40.0f;
                                            float barH = 4.0f;
                                            float barX = midX - barW * 0.5f;
                                            float barY = topY - barH - 6.0f;  

                                            
                                            fgDraw->AddRectFilled(
                                                ImVec2(barX - 1, barY - 1),
                                                ImVec2(barX + barW + 1, barY + barH + 1),
                                                IM_COL32(0, 0, 0, 180), 2.0f);

                                            
                                            float r = hpRatio < 0.5f ? 1.0f : (2.0f - hpRatio * 2.0f);
                                            float g = hpRatio > 0.5f ? 1.0f : (hpRatio * 2.0f);
                                            ImU32 barCol = IM_COL32(
                                                (uint8_t)(r * 230.0f),
                                                (uint8_t)(g * 220.0f),
                                                20, 240);

                                            fgDraw->AddRectFilled(
                                                ImVec2(barX, barY),
                                                ImVec2(barX + barW * hpRatio, barY + barH),
                                                barCol, 2.0f);

                                            
                                            char hpBuf[8];
                                            snprintf(hpBuf, sizeof(hpBuf), "%d", (int)(hpRatio * maxHealth));
                                            ImU32 shadow = IM_COL32(0, 0, 0, 220);
                                            float tx = barX + barW + 4.0f;
                                            float ty = barY - 1.0f;
                                            fgDraw->AddText(_espFont, 9.0f, ImVec2(tx - 1, ty), shadow, hpBuf);
                                            fgDraw->AddText(_espFont, 9.0f, ImVec2(tx + 1, ty), shadow, hpBuf);
                                            fgDraw->AddText(_espFont, 9.0f, ImVec2(tx,     ty), barCol, hpBuf);
                                        } @catch (...) {}
                                    }
                                } @catch (...) {}
                            }
                        }
                    }
                }
            }
        }
    }

    CheatState::enable_assist      = CheatState::g_aim_master && (CheatState::g_aim_type == 0);
    CheatState::enable_silent_aim   = CheatState::g_aim_master && (CheatState::g_aim_type == 1);

    if (CheatState::enable_assist) {
        AssistLoop();
    }

    if (CheatState::enable_silent_aim) {
        SilentAimLoop();
    }

    if (CheatState::show_radar) {
        DrawRadar(ImGui::GetForegroundDrawList(), screenWidth, screenHeight);
    }

    if (CheatState::show_direction_warning) {
        DrawDirectionWarning(ImGui::GetForegroundDrawList(), screenWidth, screenHeight);
    }

    auto draw = ImGui::GetBackgroundDrawList();
    if (CheatState::enable_fov_circle) {
        ImVec2 center = ImVec2(kWidth / 2, kHeight / 2);
        float radius = CheatState::fov_radius;
        ImColor color = IM_COL32(255, 255, 255, 255);
        draw->AddCircle(center, radius, color, 0, 1.0f);
    }

    
    
    
    
    {
        static int s_cachedPing = -1;
        static uint64_t s_lastPingRead = 0;
        uint64_t nowMs = (uint64_t)([[NSDate date] timeIntervalSince1970] * 1000.0);
        if (nowMs - s_lastPingRead > 1000) { 
            s_lastPingRead = nowMs;
            @try {
                
                Class pingCls = NSClassFromString(@"GSDKPing");
                if (pingCls) {
                    id (*sharedIMP)(id, SEL) = (id (*)(id, SEL))objc_msgSend;
                    id inst = sharedIMP((id)pingCls, NSSelectorFromString(@"sharedInstance"));
                    if (inst) {
                        NSMutableArray *list = [inst valueForKey:@"ping_numList"];
                        if (list && list.count > 0) {
                            s_cachedPing = [[list lastObject] intValue];
                        }
                    }
                }
            } @catch (...) {}
            if (s_cachedPing <= 0) {
                @try {
                    
                    NSNumber *gemPing = [[NSUserDefaults standardUserDefaults] objectForKey:@"GEM_PING"];
                    if (gemPing) s_cachedPing = gemPing.intValue;
                } @catch (...) {}
            }
        }

        if (s_cachedPing > 0) {
            char buf[24];
            snprintf(buf, sizeof(buf), "%d ms", s_cachedPing);
            ImDrawList *fg = ImGui::GetForegroundDrawList();
            float px = screenWidth - 60.0f;
            float py = 10.0f;
            ImU32 shadow = IM_COL32(0, 0, 0, 200);
            ImU32 col = (s_cachedPing < 100) ? IM_COL32(50, 255, 80, 255)
                      : (s_cachedPing < 200) ? IM_COL32(255, 220, 50, 255)
                                             : IM_COL32(255, 60, 60, 255);
            fg->AddText(nullptr, 14.0f, ImVec2(px-1, py),   shadow, buf);
            fg->AddText(nullptr, 14.0f, ImVec2(px+1, py),   shadow, buf);
            fg->AddText(nullptr, 14.0f, ImVec2(px,   py-1), shadow, buf);
            fg->AddText(nullptr, 14.0f, ImVec2(px,   py+1), shadow, buf);
            fg->AddText(nullptr, 14.0f, ImVec2(px,   py),   col,    buf);
        }
    }

    ImGui::Render();
    ImDrawData* drawData = ImGui::GetDrawData();
    id<MTLRenderCommandEncoder> renderEncoder = [commandBuffer renderCommandEncoderWithDescriptor:rpd];
    [renderEncoder pushDebugGroup:@"Dear ImGui rendering"];
    ImGui_ImplMetal_RenderDrawData(drawData, commandBuffer, renderEncoder);
    [renderEncoder popDebugGroup];
    [renderEncoder endEncoding];
    [commandBuffer presentDrawable:view.currentDrawable];
    [commandBuffer commit];
}

-(void)mtkView:(MTKView*)view drawableSizeWillChange:(CGSize)size_ {
}

-(void)updateIOWithTouchEvent:(UIEvent *)event {
    UITouch *anyTouch = event.allTouches.anyObject;
    CGPoint touchLocation = [anyTouch locationInView:self.view];
    ImGuiIO &io = ImGui::GetIO();
    io.AddMousePosEvent(touchLocation.x, touchLocation.y);

    BOOL hasActiveTouch = NO;
    for (UITouch *touch in event.allTouches) {
        if (touch.phase != UITouchPhaseEnded && touch.phase != UITouchPhaseCancelled) {
            hasActiveTouch = YES;
            break;
        }
    }
    io.AddMouseButtonEvent(0, hasActiveTouch);
}


static bool  s_radarDragging   = false;
static float s_radarDragStartX = 0;
static float s_radarDragStartY = 0;
static float s_radarOriginX   = 0;
static float s_radarOriginY   = 0;

static bool TouchOnRadar(CGPoint pt) {
    if (!CheatState::show_radar) return false;
    float sz = 180.0f;
    float rX = CheatState::g_radarOffsetX;
    float rY = (CheatState::g_radarOffsetY < 0) ? (kHeight - sz - 10.0f) : CheatState::g_radarOffsetY;
    return (pt.x >= rX && pt.x <= rX + sz && pt.y >= rY && pt.y <= rY + sz);
}

-(void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    UITouch *t = touches.anyObject;
    if (t && CheatState::show_radar) {
        CGPoint pt = [t locationInView:self.view];
        if (TouchOnRadar(pt)) {
            if (CheatState::g_radarLocked) {
                CheatState::g_radarLocked = false;
            } else {
                s_radarDragging = true;
                s_radarDragStartX = pt.x;
                s_radarDragStartY = pt.y;
                s_radarOriginX = CheatState::g_radarOffsetX;
                s_radarOriginY = (CheatState::g_radarOffsetY < 0) ? (kHeight - 180.0f - 10.0f) : CheatState::g_radarOffsetY;
            }
            return;
        }
    }
    [self updateIOWithTouchEvent:event];
}
-(void)touchesMoved:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    if (s_radarDragging) {
        UITouch *t = touches.anyObject;
        CGPoint pt = [t locationInView:self.view];
        CheatState::g_radarOffsetX = s_radarOriginX + (pt.x - s_radarDragStartX);
        CheatState::g_radarOffsetY = s_radarOriginY + (pt.y - s_radarDragStartY);
        return;
    }
    [self updateIOWithTouchEvent:event];
}
-(void)touchesCancelled:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    s_radarDragging = false;
    [self updateIOWithTouchEvent:event];
}
-(void)touchesEnded:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    if (s_radarDragging) {
        s_radarDragging = false;
        UITouch *t = touches.anyObject;
        if (t && t.tapCount >= 2) {
            CGPoint pt = [t locationInView:self.view];
            if (TouchOnRadar(pt)) CheatState::g_radarLocked = true;
        }
        return;
    }
    [self updateIOWithTouchEvent:event];
}

static void DrawRadar(ImDrawList* dl, float screenW, float screenH) {
    if (!dl) return;

    const float radarSize = 180.0f;
    const float range     = 150.0f;

    if (CheatState::g_radarOffsetY < 0.0f)
        CheatState::g_radarOffsetY = screenH - radarSize - 10.0f;

    float radarX = CheatState::g_radarOffsetX;
    float radarY = CheatState::g_radarOffsetY;

    if (radarX < 0) radarX = CheatState::g_radarOffsetX = 0;
    if (radarY < 0) radarY = CheatState::g_radarOffsetY = 0;
    if (radarX + radarSize > screenW) radarX = CheatState::g_radarOffsetX = screenW - radarSize;
    if (radarY + radarSize > screenH) radarY = CheatState::g_radarOffsetY = screenH - radarSize;

    float cx = radarX + radarSize * 0.5f;
    float cy = radarY + radarSize * 0.5f;
    float radius = radarSize * 0.5f;

    dl->AddCircleFilled(ImVec2(cx, cy), radius, IM_COL32(0, 0, 0, 160), 64);
    dl->AddCircle(ImVec2(cx, cy), radius, IM_COL32(0, 220, 80, 200), 64, 1.5f);
    dl->AddCircle(ImVec2(cx, cy), radius * 0.66f, IM_COL32(0, 150, 60, 80), 64, 0.8f);
    dl->AddCircle(ImVec2(cx, cy), radius * 0.33f, IM_COL32(0, 150, 60, 80), 64, 0.8f);
    dl->AddLine(ImVec2(cx - radius, cy), ImVec2(cx + radius, cy), IM_COL32(0, 180, 60, 100), 0.8f);
    dl->AddLine(ImVec2(cx, cy - radius), ImVec2(cx, cy + radius), IM_COL32(0, 180, 60, 100), 0.8f);

    dl->AddCircleFilled(ImVec2(cx, cy), 4.0f, IM_COL32(0, 255, 100, 255));

    @try {
        NSString* localName = GetLocalDisplayName();
        if (localName && localName.length > 0) {
            std::string nameStorage = PrepareESPName(localName);
            const char* cLocalName = nameStorage.c_str();
            if (cLocalName && cLocalName[0] != '\0')
                dl->AddText(ImVec2(cx + 6, cy - 7), IM_COL32(0, 255, 100, 220), cLocalName);
        }
    } @catch (...) {}

    void* localPlayer = nullptr;
    @try { localPlayer = GetLocalPawn(); } @catch (...) {}
    if (!IsValidPointer(localPlayer)) return;

    Vector3 localPos = GetPlayerLocation(localPlayer);

    void* cam = nullptr;
    @try { cam = GetMainCamera(); } @catch (...) {}

    float camFwdX = 0.0f, camFwdZ = 1.0f;
    float camRightX = 1.0f, camRightZ = 0.0f;
    if (IsValidPointer(cam)) {
        @try {
            Matrix4x4 vm = GetWorldToCameraMatrix(cam);
            camFwdX   = -vm[2][0];
            camFwdZ   = -vm[2][2];
            camRightX =  vm[0][0];
            camRightZ =  vm[0][2];
        } @catch (...) {}
    }

    void* gameplayInstance = nullptr;
    @try { gameplayInstance = GetGameplayInstance(); } @catch (...) {}
    if (!IsValidPointer(gameplayInstance)) return;

    monoList<void **> *enemyList = nullptr;
    @try { enemyList = *(monoList<void **>**)((uint64_t)gameplayInstance + OFFSET_ENEMY_LIST); } @catch (...) {}
    if (!IsValidPointer(enemyList)) return;

    int enemyCount = enemyList->getSize();
    if (enemyCount > 100) enemyCount = 100;

    for (int i = 0; i < enemyCount; i++) {
        void* enemyPtr = enemyList->getItems()[i];
        if (!IsValidPointer(enemyPtr)) continue;

        void* enemyInfo = nullptr;
        @try { enemyInfo = get_PlayerInfo(enemyPtr); } @catch (...) {}
        if (!IsValidPointer(enemyInfo)) continue;

        bool isDead = false;
        @try { if (get_IsDead) isDead = get_IsDead(enemyInfo); } @catch (...) {}
        if (isDead) continue;

        bool isBot = false;
        @try {
            if (get_IsBot) isBot = get_IsBot(enemyInfo);
            if (!isBot && IsRobot) isBot = IsRobot(enemyInfo);
        } @catch (...) {}

        Vector3 enemyPos = GetPlayerLocation(enemyPtr);
        if (enemyPos.x == 0.0f && enemyPos.y == 0.0f && enemyPos.z == 0.0f) continue;

        float dx = enemyPos.x - localPos.x;
        float dz = enemyPos.z - localPos.z;
        float worldDist = sqrtf(dx*dx + dz*dz);
        if (worldDist < 0.5f) continue;
        if (worldDist > range) continue;

        float fwd  = dx * camFwdX + dz * camFwdZ;
        float rght = dx * camRightX + dz * camRightZ;
        float px = cx + (rght / range) * radius;
        float py = cy - (fwd  / range) * radius;

        float arrowAngle = atan2f(py - cy, px - cx);

        float dotDist = sqrtf((px-cx)*(px-cx) + (py-cy)*(py-cy));
        bool isEdge = false;
        if (dotDist > radius - 8.0f) {
            isEdge = true;
            px = cx + (radius - 8.0f) * cosf(arrowAngle);
            py = cy + (radius - 8.0f) * sinf(arrowAngle);
        }

        int vis = CheckEnemyVisibility(localPlayer, enemyPtr, localPos, enemyPos);
        ImU32 arrowColor;
        if (isBot)         arrowColor = IM_COL32(255, 80,  80,  255);
        else if (vis == 1) arrowColor = IM_COL32(0,   255, 80,  255);
        else if (vis == 2) arrowColor = IM_COL32(255, 220, 0,   255);
        else               arrowColor = IM_COL32(255, 50,  50,  255);

        {
            float sz = isEdge ? 9.0f : 7.0f;
            float spread = 2.5f;
            ImVec2 tip(px + sz * cosf(arrowAngle),                   py + sz * sinf(arrowAngle));
            ImVec2 bl (px + sz * 0.45f * cosf(arrowAngle + spread),  py + sz * 0.45f * sinf(arrowAngle + spread));
            ImVec2 br (px + sz * 0.45f * cosf(arrowAngle - spread),  py + sz * 0.45f * sinf(arrowAngle - spread));
            dl->AddTriangleFilled(tip, bl, br, arrowColor);
            if (vis == 0) {
                ImU32 warnCol = (arrowColor & 0x00FFFFFF) | (120u << 24);
                dl->AddTriangle(tip, bl, br, warnCol, 1.5f);
            }
        }

        char distBuf[16];
        snprintf(distBuf, sizeof(distBuf), "%dm", (int)worldDist);
        dl->AddText(ImVec2(px + 10, py - 5), IM_COL32(255, 255, 255, 180), distBuf);
    }

    dl->AddText(_espFont, 10.0f, ImVec2(radarX + 4, radarY + 4), IM_COL32(0, 220, 80, 160), "MAP");

    const char* lockHint = CheatState::g_radarLocked ? "[L]" : "[M]";
    ImU32 lockCol = CheatState::g_radarLocked ? IM_COL32(180,180,180,140) : IM_COL32(255,220,50,220);
    dl->AddText(nullptr, 11.0f, ImVec2(radarX + radarSize - 24, radarY + 4), lockCol, lockHint);
}

static void DrawDirectionWarning(ImDrawList* dl, float screenW, float screenH) {
    if (!dl) return;

    void* localPlayer = nullptr;
    @try { localPlayer = GetLocalPawn(); } @catch (...) {}
    if (!IsValidPointer(localPlayer)) return;

    void* cam = nullptr;
    @try { cam = GetMainCamera(); } @catch (...) {}
    if (!IsValidPointer(cam)) return;

    Matrix4x4 vm;
    @try { vm = GetWorldToCameraMatrix(cam); } @catch (...) { return; }

    Vector3 localPos = GetPlayerLocation(localPlayer);

    float camFwdX  = -vm[2][0], camFwdZ  = -vm[2][2];
    float camRightX =  vm[0][0], camRightZ =  vm[0][2];

    void* gameplayInstance = nullptr;
    @try { gameplayInstance = GetGameplayInstance(); } @catch (...) {}
    if (!IsValidPointer(gameplayInstance)) return;

    monoList<void **> *enemyList = nullptr;
    @try { enemyList = *(monoList<void **>**)((uint64_t)gameplayInstance + OFFSET_ENEMY_LIST); } @catch (...) {}
    if (!IsValidPointer(enemyList)) return;

    int enemyCount = enemyList->getSize();
    if (enemyCount > 100) enemyCount = 100;

    const float ringR   = screenH * 0.38f;
    const float arrowSz = 14.0f;
    const float cx      = screenW * 0.5f;
    const float cy      = screenH * 0.5f;

    for (int i = 0; i < enemyCount; i++) {
        void* enemyPtr = enemyList->getItems()[i];
        if (!IsValidPointer(enemyPtr)) continue;

        void* enemyInfo = nullptr;
        @try { enemyInfo = get_PlayerInfo(enemyPtr); } @catch (...) {}
        if (!IsValidPointer(enemyInfo)) continue;

        bool isDead = false;
        @try { if (get_IsDead) isDead = get_IsDead(enemyInfo); } @catch (...) {}
        if (isDead) continue;

        Vector3 enemyPos = GetPlayerLocation(enemyPtr);
        if (enemyPos.x == 0.0f && enemyPos.y == 0.0f && enemyPos.z == 0.0f) continue;

        float dx = enemyPos.x - localPos.x;
        float dz = enemyPos.z - localPos.z;
        float worldDist = sqrtf(dx*dx + dz*dz);
        if (worldDist < 1.0f || worldDist > CheatState::distanceValue) continue;

        float fwdProj   = dx * camFwdX   + dz * camFwdZ;
        float rightProj = dx * camRightX  + dz * camRightZ;
        float angle = atan2f(rightProj, fwdProj);

        float ax = cx + ringR * sinf(angle);
        float ay = cy - ringR * cosf(angle);

        int vis = CheckEnemyVisibility(localPlayer, enemyPtr, localPos, enemyPos);
        ImU32 col;
        if      (vis == 1) col = IM_COL32(0,   255, 80,  230);
        else if (vis == 2) col = IM_COL32(255, 220, 0,   230);
        else               col = IM_COL32(255, 50,  50,  230);

        float tipX = ax + arrowSz * sinf(angle);
        float tipY = ay - arrowSz * cosf(angle);
        float spread = 0.55f;
        float baseLen = arrowSz * 0.55f;
        ImVec2 tip(tipX, tipY);
        ImVec2 bl(ax + baseLen * sinf(angle + spread + 1.5708f),
                  ay - baseLen * cosf(angle + spread + 1.5708f));
        ImVec2 br(ax + baseLen * sinf(angle - spread + 1.5708f),
                  ay - baseLen * cosf(angle - spread + 1.5708f));
        dl->AddTriangleFilled(tip, bl, br, col);

        if (vis != 1) {
            ImU32 edgeCol = (col & 0x00FFFFFF) | (160u << 24);
            dl->AddTriangle(tip, bl, br, edgeCol, 1.5f);
        }

        char distBuf[16];
        snprintf(distBuf, sizeof(distBuf), "%dm", (int)worldDist);
        float labelX = ax + 16.0f * sinf(angle);
        float labelY = ay - 16.0f * cosf(angle);
        dl->AddText(ImVec2(labelX - 10, labelY - 6), IM_COL32(255, 255, 255, 200), distBuf);
    }
}

static void SilentAimLoop() {
    if (!CheatState::enable_silent_aim) return;
    void* localPawn = nullptr;
    @try { localPawn = GetLocalPawn(); } @catch (...) {}
    if (!IsValidPointer(localPawn)) return;
    void* weapon = nullptr;
    @try {
        if (get_CurrentWeapon) weapon = get_CurrentWeapon(localPawn);
    } @catch (...) {}
    if (!IsValidPointer(weapon)) return;

    Matrix4x4 viewMatrix = GetViewMatrix();
    Matrix4x4 projectionMatrix = GetProjMatrix();
    Vector3 localPos = GetPlayerLocation(localPawn);

    void* gameplayInstance = nullptr;
    @try { gameplayInstance = GetGameplayInstance(); } @catch (...) {}
    if (!IsValidPointer(gameplayInstance)) return;

    monoList<void **> *enemyList = nullptr;
    @try { enemyList = *(monoList<void **>**)((uint64_t)gameplayInstance + OFFSET_ENEMY_LIST); } @catch (...) {}
    if (!IsValidPointer(enemyList)) return;

    int enemyCount = enemyList->getSize();
    if (enemyCount > 100) enemyCount = 100;

    float bestDist = CheatState::fov_radius;
    Vector3 bestTarget = {0,0,0};
    bool found = false;

    for (int i = 0; i < enemyCount; i++) {
        void* enemyPtr = enemyList->getItems()[i];
        if (!IsValidPointer(enemyPtr)) continue;
        bool alive = false;
        @try { alive = IsAlive(enemyPtr); } @catch (...) {}
        if (!alive) continue;

        void* enemyInfo = nullptr;
        @try { enemyInfo = get_PlayerInfo(enemyPtr); } @catch (...) {}
        if (!IsValidPointer(enemyInfo)) continue;

        bool isDead = false;
        @try { if (get_IsDead) isDead = get_IsDead(enemyInfo); } @catch (...) {}
        if (isDead) continue;

        int targetBoneId = HBB_Head;
        switch (CheatState::assist_target_bone) {
            case 1: targetBoneId = HBB_Neck; break;
            case 2: targetBoneId = HBB_Chest; break;
            case 3: targetBoneId = HBB_Spine; break;
            default: targetBoneId = HBB_Head; break;
        }

        void* enemyPawn = enemyPtr;
        @try {
            uint32_t ePid = get_PlayerID(enemyInfo);
            void* gp = GetGameplayInstance();
            if (IsValidPointer(gp) && GetPawn) {
                void* p = GetPawn(gp, ePid);
                if (IsValidPointer(p)) enemyPawn = p;
            }
        } @catch (...) {}

        Vector3 bonePos = GetAnimatorBonePos(enemyPawn, targetBoneId);
        if (bonePos.x == 0 && bonePos.y == 0 && bonePos.z == 0) {
            bonePos = GetPlayerLocation(enemyPtr);
        }

        Vector4 bv = MultiplyPoint(bonePos, viewMatrix);
        Vector4 bc = MultiplyProject(bv, projectionMatrix);
        if (bc.Z < 0.01f) continue;
        Vector3 bn = NormalizeVector(bc);
        Vector2 screenPos = WorldToScreen(bn);

        float cx = kWidth * 0.5f;
        float cy = kHeight * 0.5f;
        float dx = screenPos.X - cx;
        float dy = screenPos.Y - cy;
        float scrDist = sqrtf(dx*dx + dy*dy);

        if (CheatState::silent_aim_fov_check && scrDist > CheatState::fov_radius) continue;

        if (CheatState::g_aim_vis_only) {
            Vector3 enemyLoc2 = GetPlayerLocation(enemyPtr);
            int vis2 = CheckEnemyVisibility(localPawn, enemyPtr, localPos, enemyLoc2);
            if (vis2 == 0) continue;
        }

        float worldDist = Vector3::Distance(localPos, bonePos);
        if (scrDist < bestDist) {
            bestDist = scrDist;
            bestTarget = bonePos;
            found = true;
        }
    }

    if (found && SetFireDir_Pawn && IsValidPointer(localPawn)) {
        Vector3 dir;
        dir.x = bestTarget.x - localPos.x;
        dir.y = bestTarget.y - localPos.y;
        dir.z = bestTarget.z - localPos.z;
        float len = sqrtf(dir.x*dir.x + dir.y*dir.y + dir.z*dir.z);
        if (len > 0.01f) {
            dir.x /= len; dir.y /= len; dir.z /= len;
            @try { SetFireDir_Pawn(localPawn, dir); } @catch (...) {}
        }
    }
}

static bool IsWithinRadius(float ScreenWidth, float ScreenHeight, Vector2 PlayerBone, float FovRadius) {
    Vector2 Cenpoint;
    Cenpoint.X = PlayerBone.X - (ScreenWidth / 2);
    Cenpoint.Y = PlayerBone.Y - (ScreenHeight / 2);
    return (Cenpoint.X * Cenpoint.X + Cenpoint.Y * Cenpoint.Y <= FovRadius * FovRadius);
}

void AssistLoop() {
    if (!CheatState::enable_assist) return;

    Matrix4x4 viewMatrix = GetViewMatrix();
    Matrix4x4 projectionMatrix = GetProjMatrix();
    float closestDistance = std::numeric_limits<float>::infinity();

    void* localPlayer = GetLocalPawn();
    if (!IsValidPointer(localPlayer)) return;

    if (CheatState::assist_trigger == 1) {
        if (!GetIsFiring(localPlayer)) return;
    } else if (CheatState::assist_trigger == 2) {
        if (!GetIsAiming(localPlayer)) return;
    }

    void* gameplayInstance = GetGameplayInstance();
    if (!IsValidPointer(gameplayInstance)) return;

    monoList<void **> *enemyList = *(monoList<void **>**)((uint64_t)gameplayInstance + OFFSET_ENEMY_LIST);
    if (!IsValidPointer(enemyList)) return;

    int enemyCount = enemyList->getSize();
    if (enemyCount > 100) enemyCount = 100;

    for (int i = 0; i < enemyCount; i++) {
        void* enemyPtr = enemyList->getItems()[i];
        if (!IsValidPointer(enemyPtr)) continue;

        bool isEnemyAlive = false;
        @try {
            if (IsAlive(enemyPtr)) isEnemyAlive = true;
        } @catch (...) { isEnemyAlive = false; }

        if (!isEnemyAlive) continue;

        Vector3 enemyLoc = GetPlayerLocation(enemyPtr);
        Vector3 localPlayerLoc = GetPlayerLocation(localPlayer);

        float distance = Vector3::Distance(localPlayerLoc, enemyLoc);
        if (distance > CheatState::max_distance) continue;

        if (CheatState::g_aim_vis_only) {
            Vector3 lLoc = GetPlayerLocation(localPlayer);
            int vis = CheckEnemyVisibility(localPlayer, enemyPtr, lLoc, enemyLoc);
            if (vis == 0) continue;
        }

        void* targetBone = nullptr;
        if (CheatState::assist_target_bone == 0) {
            @try { targetBone = *(void **)((uint64_t)enemyPtr + OFFSET_HEAD_BONE); } @catch (...) {}
        } else if (CheatState::assist_target_bone == 1) {
            @try { targetBone = *(void **)((uint64_t)enemyPtr + OFFSET_SPINE_BONE); } @catch (...) {}
        } else {
            @try { targetBone = *(void **)((uint64_t)enemyPtr + OFFSET_HIPS_BONE); } @catch (...) {}
        }

        if (!IsValidPointer(targetBone)) continue;

        Vector3 targetPosition;
        @try { targetPosition = GetBoneLocation(targetBone); } @catch (...) { continue; }

        Vector4 targetPositionView = MultiplyPoint(targetPosition, viewMatrix);
        Vector4 targetPositionClip = MultiplyProject(targetPositionView, projectionMatrix);
        Vector3 targetPositionNormalized = NormalizeVector(targetPositionClip);
        Vector2 targetPositionScreen = WorldToScreen(targetPositionNormalized);

        void* mainCamera = GetMainCamera();
        if (!IsValidPointer(mainCamera)) continue;

        void* mainView = GetComponentTransform(mainCamera);
        if (!IsValidPointer(mainView)) continue;

        Vector3 mainViewPos;
        @try { mainViewPos = GetBoneLocation(mainView); } @catch (...) { continue; }

        if (GetMainCamera() != nullptr) {
            if (IsWithinRadius(kWidth, kHeight, targetPositionScreen, CheatState::fov_radius)) {
                float tDistance = Vector3::Distance(targetPosition, localPlayerLoc);
                if (closestDistance > tDistance) {
                    bool needAdjustAim = true;
                    if (needAdjustAim) {
                        closestDistance = tDistance;
                        @try {
                            Quaternion currentAimRotation = getAimRotation(localPlayer);
                            Quaternion targetAimRotation = Quaternion::LookRotation(targetPosition - mainViewPos, Vector3::Up());
                            Quaternion finalAimRotation = Quaternion::Lerp(currentAimRotation, targetAimRotation, CheatState::assist_smoothness);
                            setAimRotation(localPlayer, finalAimRotation);
                        } @catch (...) {}
                    }
                }
            }
        }
    }
}
@end

static void (*orig_isEligible)(void);
static void (*orig_requestAgeRange)(void);
static void (*orig_turnOn)(void);
static void (*orig_verifyCredential)(void);
static void (*orig_sigChange)(void);

static void hook_isEligible(void) {}
static void hook_requestAgeRange(void) {}
static void hook_turnOn(void) {}
static void hook_verifyCredential(void) {}
static void hook_sigChange(void) {}

static void noop_v(id self, SEL _cmd) {}
static id noop_timer(id s, SEL c, double i, id t, SEL sel, id u, BOOL r, id q) { return nil; }
static BOOL yes_bool(id self, SEL _cmd, id a) { return YES; }

static int noop_AnoSDKInit(void *p) { return 0; }
static int (*orig_AnoSDKInit)(void*) = NULL;
static void *noop_AnoSDKGetReportData(int *a, int *b) { if(a)*a=0; return NULL; }
static void *(*orig_AnoSDKGetReportData)(int*, int*) = NULL;
static int noop_AnoSDKIoctl(void *p) { return 0; }
static int (*orig_AnoSDKIoctl)(void*) = NULL;

@interface FinalBlocker : NSObject @end
@implementation FinalBlocker

+ (void)load {
    struct rebinding rebs[] = {
        {"MSDKUnity_isEligibleAdapter",               (void*)hook_isEligible,       (void**)&orig_isEligible},
        {"MSDKUnity_requestAgeRangeAdapter",          (void*)hook_requestAgeRange,  (void**)&orig_requestAgeRange},
        {"MSDKUnity_turnOnMinorsAdapter",             (void*)hook_turnOn,           (void**)&orig_turnOn},
        {"MSDKUnity_verifyCredentialMinorsAdapter",   (void*)hook_verifyCredential, (void**)&orig_verifyCredential},
        {"MSDKUnity_requestSignificantChangeAdapter", (void*)hook_sigChange,        (void**)&orig_sigChange},
    };
    rebind_symbols(rebs, 5);

    Class bridge = NSClassFromString(@"MSDKAgeRangeBridge");
    if (bridge) {
        Method m = class_getInstanceMethod(bridge, NSSelectorFromString(@"isEligible:"));
        if (m) method_setImplementation(m, (IMP)yes_bool);
    }

    Class plug = NSClassFromString(@"pesapi_register_MSDKMinorsPlugin_v10");
    if (plug) {
        Method m = class_getClassMethod(plug, NSSelectorFromString(@"initlib:"));
        if (m) method_setImplementation(m, (IMP)noop_v);
    }

    Class timer = NSClassFromString(@"MSWeakTimer");
    if (timer) {
        Method m = class_getClassMethod(timer,
            NSSelectorFromString(@"scheduledTimerWithTimeInterval:target:selector:userInfo:repeats:dispatchQueue:"));
        if (m) method_setImplementation(m, (IMP)noop_timer);
    }

    Class rep = NSClassFromString(@"MGPAReporter");
    if (rep) {
        Method m1 = class_getInstanceMethod(rep, NSSelectorFromString(@"MGPAReport:params:"));
        Method m2 = class_getInstanceMethod(rep, NSSelectorFromString(@"asyncMGPAReport:params:"));
        if (m1) method_setImplementation(m1, (IMP)noop_v);
        if (m2) method_setImplementation(m2, (IMP)noop_v);
    }

    Class beacon = NSClassFromString(@"MGPABeaconReport");
    if (beacon) {
        Method m1 = class_getClassMethod(beacon, NSSelectorFromString(@"reportNow:params:"));
        Method m2 = class_getClassMethod(beacon, NSSelectorFromString(@"reportLater:params:"));
        Method m3 = class_getClassMethod(beacon, NSSelectorFromString(@"reportDataToTDM:params:"));
        if (m1) method_setImplementation(m1, (IMP)noop_v);
        if (m2) method_setImplementation(m2, (IMP)noop_v);
        if (m3) method_setImplementation(m3, (IMP)noop_v);
    }

    Class keepAlive = NSClassFromString(@"MGPAKeepAliveHelper");
    if (keepAlive) {
        Method m = class_getInstanceMethod(keepAlive, NSSelectorFromString(@"startWithMode:"));
        if (m) method_setImplementation(m, (IMP)noop_v);
    }

    Class enqClass = NSClassFromString(@"ENQSDK");
    if (enqClass) {
        Method m1 = class_getClassMethod(enqClass, NSSelectorFromString(@"startMonitorWithArray:callback:"));
        Method m2 = class_getClassMethod(enqClass, NSSelectorFromString(@"reportInitEvent"));
        if (m1) method_setImplementation(m1, (IMP)noop_v);
        if (m2) method_setImplementation(m2, (IMP)noop_v);
    }
    Class beaconENQ = NSClassFromString(@"BeaconBaseInterface");
    if (beaconENQ) {
        Method m3 = class_getClassMethod(beaconENQ, NSSelectorFromString(@"reportNow:params:openID:"));
        if (m3) method_setImplementation(m3, (IMP)noop_v);
    }

    struct rebinding ano_rebs[] = {
        {"AnoSDKInit",                    (void*)noop_AnoSDKInit,          (void**)&orig_AnoSDKInit},
        {"AnoSDKInitEx",                  (void*)noop_AnoSDKInit,          (void**)&orig_AnoSDKInit},
        {"AnoSDKSetUserInfo",             (void*)noop_AnoSDKInit,          (void**)&orig_AnoSDKInit},
        {"AnoSDKSetUserInfoWithLicense",  (void*)noop_AnoSDKInit,          (void**)&orig_AnoSDKInit},
        {"AnoSDKGetReportData",           (void*)noop_AnoSDKGetReportData, (void**)&orig_AnoSDKGetReportData},
        {"AnoSDKGetReportData2",          (void*)noop_AnoSDKGetReportData, (void**)&orig_AnoSDKGetReportData},
        {"AnoSDKGetReportData3",          (void*)noop_AnoSDKGetReportData, (void**)&orig_AnoSDKGetReportData},
        {"AnoSDKGetReportData4",          (void*)noop_AnoSDKGetReportData, (void**)&orig_AnoSDKGetReportData},
        {"AnoSDKDelReportData",           (void*)noop_AnoSDKInit,          (void**)&orig_AnoSDKInit},
        {"AnoSDKDelReportData3",          (void*)noop_AnoSDKInit,          (void**)&orig_AnoSDKInit},
        {"AnoSDKDelReportData4",          (void*)noop_AnoSDKInit,          (void**)&orig_AnoSDKInit},
        {"AnoSDKOnRecvData",              (void*)noop_AnoSDKInit,          (void**)&orig_AnoSDKInit},
        {"AnoSDKOnRecvSignature",         (void*)noop_AnoSDKInit,          (void**)&orig_AnoSDKInit},
        {"AnoSDKIoctl",                   (void*)noop_AnoSDKIoctl,         (void**)&orig_AnoSDKIoctl},
        {"AnoSDKIoctlOld",                (void*)noop_AnoSDKIoctl,         (void**)&orig_AnoSDKIoctl},
        {"AnoSDKOnPause",                 (void*)noop_AnoSDKInit,          (void**)&orig_AnoSDKInit},
        {"AnoSDKOnResume",                (void*)noop_AnoSDKInit,          (void**)&orig_AnoSDKInit},
        {"AnoSDKRegistInfoListener",      (void*)noop_AnoSDKInit,          (void**)&orig_AnoSDKInit},
        {"AnoSDKFree",                    (void*)noop_AnoSDKInit,          (void**)&orig_AnoSDKInit},
    };
    rebind_symbols(ano_rebs, 19);

    Class tss = NSClassFromString(@"PluginTssSDKLifecycle");
    if (tss) {
        Method m1 = class_getInstanceMethod(tss, NSSelectorFromString(@"onResume"));
        Method m2 = class_getInstanceMethod(tss, NSSelectorFromString(@"onPause"));
        Method m3 = class_getInstanceMethod(tss, NSSelectorFromString(@"onApplicationDidBecomeActive:"));
        Method m4 = class_getInstanceMethod(tss, NSSelectorFromString(@"onApplicationWillResignActive:"));
        if (m1) method_setImplementation(m1, (IMP)noop_v);
        if (m2) method_setImplementation(m2, (IMP)noop_v);
        if (m3) method_setImplementation(m3, (IMP)noop_v);
        if (m4) method_setImplementation(m4, (IMP)noop_v);
    }

    Class tdm = NSClassFromString(@"TDataMasterBinEvent");
    if (tdm) {
        Method m1 = class_getInstanceMethod(tdm, NSSelectorFromString(@"report:"));
        Method m2 = class_getInstanceMethod(tdm, NSSelectorFromString(@"reportEvent:"));
        if (m1) method_setImplementation(m1, (IMP)noop_v);
        if (m2) method_setImplementation(m2, (IMP)noop_v);
    }

    Class tdmHttp = NSClassFromString(@"TDMHTTPClient");
    if (tdmHttp) {
        Method m = class_getInstanceMethod(tdmHttp, NSSelectorFromString(@"sendRequest:"));
        if (m) method_setImplementation(m, (IMP)noop_v);
    }

    Class gpm = NSClassFromString(@"PluginGPM");
    if (gpm) {
        Method m1 = class_getInstanceMethod(gpm, NSSelectorFromString(@"reportPayBeacon"));
        Method m2 = class_getInstanceMethod(gpm, NSSelectorFromString(@"gsdkReport:Params:"));
        if (m1) method_setImplementation(m1, (IMP)noop_v);
        if (m2) method_setImplementation(m2, (IMP)noop_v);
    }
}

@end

#define REQUIRED_APP_VERSION  @"1.0.59"
static NSString *const kBanUntilKey = @"__vg_ban_until__";

static NSTimeInterval fetchGlobalTime() {
    __block NSTimeInterval result = 0;
    dispatch_semaphore_t sem = dispatch_semaphore_create(0);
    NSURL *url = [NSURL URLWithString:@"https://worldtimeapi.org/api/timezone/Etc/UTC"];
    NSURLSessionDataTask *task = [[NSURLSession sharedSession]
        dataTaskWithURL:url
      completionHandler:^(NSData *d, NSURLResponse *r, NSError *e) {
          if (d) {
              NSDictionary *json = [NSJSONSerialization JSONObjectWithData:d options:0 error:nil];
              NSNumber *unixtime = json[@"unixtime"];
              if (unixtime) result = unixtime.doubleValue;
          }
          dispatch_semaphore_signal(sem);
      }];
    [task resume];
    dispatch_semaphore_wait(sem, dispatch_time(DISPATCH_TIME_NOW, 5 * NSEC_PER_SEC));
    return result;
}

static BOOL isBanned() {
    NSNumber *banUntil = [[NSUserDefaults standardUserDefaults] objectForKey:kBanUntilKey];
    if (!banUntil) return NO;
    return (NSDate.date.timeIntervalSince1970 < banUntil.doubleValue);
}

static __attribute__((unused)) void applyRandomBan() {
    int days = 3 + arc4random_uniform(8);
    NSTimeInterval until = NSDate.date.timeIntervalSince1970 + (days * 86400.0);
    [[NSUserDefaults standardUserDefaults] setObject:@(until) forKey:kBanUntilKey];
    [[NSUserDefaults standardUserDefaults] synchronize];
}

static __attribute__((unused)) BOOL versionGuardPassed() {
    if (isBanned()) return NO;
    NSString *appVer = [[NSBundle mainBundle] objectForInfoDictionaryKey:@"CFBundleShortVersionString"];
    if (![appVer isEqualToString:REQUIRED_APP_VERSION]) { applyRandomBan(); return NO; }
    NSTimeInterval globalNow = fetchGlobalTime();
    if (globalNow == 0) { applyRandomBan(); return NO; }

    NSTimeInterval expireDate = 1761782400.0 + (60.0 * 86400.0);
    if (globalNow > expireDate) { applyRandomBan(); return NO; }
    return YES;
}

static ModController *modController = nil;

__attribute__((constructor))
static void initialize_mod() {
    InstallObjcReplacements();

    
    if (isBanned()) return;

    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(7 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        if (modController == nil) {
            
            
            
            NSString *appVer = [[NSBundle mainBundle] objectForInfoDictionaryKey:@"CFBundleShortVersionString"];
            if (![appVer isEqualToString:REQUIRED_APP_VERSION]) return;

            NSTimeInterval globalNow = fetchGlobalTime();
            if (globalNow > 0) {
                NSTimeInterval expireDate = 1761782400.0 + (60.0 * 86400.0);
                if (globalNow > expireDate) return;
            }
            

            modController = [[ModController alloc] initWithNibName:nil bundle:nil];
            [modController loadView];
            [modController viewDidLoad];

            invisibleMenuTrigger = [UIButton buttonWithType:UIButtonTypeCustom];
            CGFloat btnSize = 60;

            invisibleMenuTrigger.frame = CGRectMake(0, 0, btnSize, btnSize);
            invisibleMenuTrigger.backgroundColor = [UIColor clearColor];
            [invisibleMenuTrigger setTitle:@"" forState:UIControlStateNormal];
            [invisibleMenuTrigger addTarget:modController action:@selector(toggleMenu) forControlEvents:UIControlEventTouchUpInside];

            UIWindow *mainWindow = [UIApplication sharedApplication].keyWindow;
            [mainWindow addSubview:invisibleMenuTrigger];
            [mainWindow bringSubviewToFront:invisibleMenuTrigger];

            MenDeal = true;
            modController.nativeMenu.hidden = NO;
            noScreenShotView.userInteractionEnabled = MenDeal;
            modController.view.userInteractionEnabled = MenDeal;
        }
    });
}
