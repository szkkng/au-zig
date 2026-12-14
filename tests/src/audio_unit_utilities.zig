const abi = @import("abi.zig");
const au = @import("au_zig");
const c = @import("au_c");

comptime {
    abi.assertEqual(c.kAUParameterListener_AnyParameter, au.au_parameter_listener.any_parameter);

    abi.assertEnum(c.AudioUnitEventType, au.AudioUnitEventType, .{
        .parameter_value_change = c.kAudioUnitEvent_ParameterValueChange,
        .begin_parameter_change_gesture = c.kAudioUnitEvent_BeginParameterChangeGesture,
        .end_parameter_change_gesture = c.kAudioUnitEvent_EndParameterChangeGesture,
        .property_change = c.kAudioUnitEvent_PropertyChange,
    });

    abi.assertCompatible(c.AUParameterListenerRef, au.AUParameterListenerRef);
    abi.assertCompatible(c.AUEventListenerRef, au.AUEventListenerRef);
    abi.assertCompatible(c.AudioUnitEvent, au.AudioUnitEvent);
    abi.assertCompatible(c.AUParameterListenerProc, au.AUParameterListenerProc);
    abi.assertCompatible(c.AUEventListenerProc, au.AUEventListenerProc);

    abi.assertCompatible(@TypeOf(c.AUListenerCreate), @TypeOf(au.AUListenerCreate));
    abi.assertCompatible(@TypeOf(c.AUListenerDispose), @TypeOf(au.AUListenerDispose));
    abi.assertCompatible(@TypeOf(c.AUListenerAddParameter), @TypeOf(au.AUListenerAddParameter));
    abi.assertCompatible(@TypeOf(c.AUListenerRemoveParameter), @TypeOf(au.AUListenerRemoveParameter));
    abi.assertCompatible(@TypeOf(c.AUParameterSet), @TypeOf(au.AUParameterSet));
    abi.assertCompatible(@TypeOf(c.AUParameterListenerNotify), @TypeOf(au.AUParameterListenerNotify));
    abi.assertCompatible(@TypeOf(c.AUEventListenerCreate), @TypeOf(au.AUEventListenerCreate));
    abi.assertCompatible(@TypeOf(c.AUEventListenerAddEventType), @TypeOf(au.AUEventListenerAddEventType));
    abi.assertCompatible(@TypeOf(c.AUEventListenerRemoveEventType), @TypeOf(au.AUEventListenerRemoveEventType));
    abi.assertCompatible(@TypeOf(c.AUEventListenerNotify), @TypeOf(au.AUEventListenerNotify));
    abi.assertCompatible(@TypeOf(c.AUParameterValueFromLinear), @TypeOf(au.AUParameterValueFromLinear));
    abi.assertCompatible(@TypeOf(c.AUParameterValueToLinear), @TypeOf(au.AUParameterValueToLinear));
    abi.assertCompatible(@TypeOf(c.AUParameterFormatValue), @TypeOf(au.AUParameterFormatValue));
}
