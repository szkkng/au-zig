const abi = @import("abi.zig");
const au = @import("au_zig");
const c = @import("au_c");

comptime {
    abi.assertCompatible(c.AudioUnitConnection, au.AudioUnitConnection);
    abi.assertCompatible(c.AUChannelInfo, au.AUChannelInfo);
    abi.assertCompatible(c.AudioUnitExternalBuffer, au.AudioUnitExternalBuffer);
    abi.assertCompatible(c.AURenderCallbackStruct, au.AURenderCallbackStruct);
    abi.assertCompatible(c.AUPreset, au.AUPreset);

    abi.assertEqual(c.kRenderQuality_Max, au.render_quality.max);
    abi.assertEqual(c.kRenderQuality_High, au.render_quality.high);
    abi.assertEqual(c.kRenderQuality_Medium, au.render_quality.medium);
    abi.assertEqual(c.kRenderQuality_Low, au.render_quality.low);
    abi.assertEqual(c.kRenderQuality_Min, au.render_quality.min);

    abi.assertEqual(c.kNumberOfResponseFrequencies, au.number_of_response_frequencies);

    abi.assertCompatible(c.AudioUnitFrequencyResponseBin, au.AudioUnitFrequencyResponseBin);
    abi.assertCompatible(c.AUDependentParameter, au.AUDependentParameter);
    abi.assertCompatible(c.AudioUnitCocoaViewInfo, au.AudioUnitCocoaViewInfo);
    abi.assertCompatible(c.AUHostVersionIdentifier, au.AUHostVersionIdentifier);
}
