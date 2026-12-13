const abi = @import("abi.zig");
const au = @import("au_zig");
const c = @import("au_c");

comptime {
    abi.assertCompatible(c.AudioComponentFlags, au.AudioComponentFlags);
    abi.assertEqual(c.kAudioComponentFlag_Unsearchable, @backingInt(au.AudioComponentFlags{ .unsearchable = true }));
    abi.assertEqual(c.kAudioComponentFlag_SandboxSafe, @backingInt(au.AudioComponentFlags{ .sandbox_safe = true }));
    abi.assertEqual(c.kAudioComponentFlag_IsV3AudioUnit, @backingInt(au.AudioComponentFlags{ .is_v3_audio_unit = true }));
    abi.assertEqual(c.kAudioComponentFlag_RequiresAsyncInstantiation, @backingInt(au.AudioComponentFlags{ .requires_async_instantiation = true }));
    abi.assertEqual(c.kAudioComponentFlag_CanLoadInProcess, @backingInt(au.AudioComponentFlags{ .can_load_in_process = true }));

    abi.assertCompatible(c.AudioComponentInstantiationOptions, au.AudioComponentInstantiationOptions);
    abi.assertEqual(c.kAudioComponentInstantiation_LoadOutOfProcess, @backingInt(au.AudioComponentInstantiationOptions{ .load_out_of_process = true }));
    abi.assertEqual(c.kAudioComponentInstantiation_LoadInProcess, @backingInt(au.AudioComponentInstantiationOptions{ .load_in_process = true }));

    abi.assertCompatible(c.AudioComponentDescription, au.AudioComponentDescription);
    abi.assertCompatible(c.AudioComponent, au.AudioComponent);
    abi.assertCompatible(c.AudioComponentInstance, au.AudioComponentInstance);
    abi.assertCompatible(c.AudioComponentMethod, au.AudioComponentMethod);
    abi.assertCompatible(c.AudioComponentPlugInInterface, au.AudioComponentPlugInInterface);
    abi.assertCompatible(c.AudioComponentFactoryFunction, au.AudioComponentFactoryFunction);

    abi.assertCompatible(@TypeOf(c.AudioComponentFindNext), @TypeOf(au.AudioComponentFindNext));
    abi.assertCompatible(@TypeOf(c.AudioComponentCount), @TypeOf(au.AudioComponentCount));
    abi.assertCompatible(@TypeOf(c.AudioComponentCopyName), @TypeOf(au.AudioComponentCopyName));
    abi.assertCompatible(@TypeOf(c.AudioComponentGetDescription), @TypeOf(au.AudioComponentGetDescription));
    abi.assertCompatible(@TypeOf(c.AudioComponentGetVersion), @TypeOf(au.AudioComponentGetVersion));
    abi.assertCompatible(@TypeOf(c.AudioComponentInstanceNew), @TypeOf(au.AudioComponentInstanceNew));
    abi.assertCompatible(@TypeOf(c.AudioComponentInstanceDispose), @TypeOf(au.AudioComponentInstanceDispose));
    abi.assertCompatible(@TypeOf(c.AudioComponentInstanceGetComponent), @TypeOf(au.AudioComponentInstanceGetComponent));
    abi.assertCompatible(@TypeOf(c.AudioComponentInstanceCanDo), @TypeOf(au.AudioComponentInstanceCanDo));
    abi.assertCompatible(@TypeOf(c.AudioComponentRegister), @TypeOf(au.AudioComponentRegister));
    abi.assertCompatible(@TypeOf(c.AudioComponentCopyConfigurationInfo), @TypeOf(au.AudioComponentCopyConfigurationInfo));

    abi.assertEnum(c.AudioComponentValidationResult, au.AudioComponentValidationResult, .{
        .unknown = c.kAudioComponentValidationResult_Unknown,
        .passed = c.kAudioComponentValidationResult_Passed,
        .failed = c.kAudioComponentValidationResult_Failed,
        .timed_out = c.kAudioComponentValidationResult_TimedOut,
        .unauthorized_error_open = c.kAudioComponentValidationResult_UnauthorizedError_Open,
        .unauthorized_error_init = c.kAudioComponentValidationResult_UnauthorizedError_Init,
    });

    abi.assertEqualStrings(c.kAudioComponentConfigurationInfo_ValidationResult, au.audio_component_configuration_info.validation_result);

    abi.assertCompatible(@TypeOf(c.AudioComponentValidate), @TypeOf(au.AudioComponentValidate));

    abi.assertEqualStrings(c.kAudioComponentValidationParameter_TimeOut, au.audio_component_validation_parameter.time_out);
    abi.assertEqualStrings(c.kAudioComponentValidationParameter_ForceValidation, au.audio_component_validation_parameter.force_validation);
    abi.assertEqualStrings(c.kAudioComponentValidationParameter_LoadOutOfProcess, au.audio_component_validation_parameter.load_out_of_process);
}
