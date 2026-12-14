const abi = @import("abi.zig");
const au = @import("au_zig");
const c = @import("au_c");

comptime {
    abi.assertEqual(c.kAUGroupParameterID_Volume, au.au_group_parameter_id.volume);
    abi.assertEqual(c.kAUGroupParameterID_Sustain, au.au_group_parameter_id.sustain);
    abi.assertEqual(c.kAUGroupParameterID_Sostenuto, au.au_group_parameter_id.sostenuto);
    abi.assertEqual(c.kAUGroupParameterID_AllNotesOff, au.au_group_parameter_id.all_notes_off);
    abi.assertEqual(c.kAUGroupParameterID_ModWheel, au.au_group_parameter_id.mod_wheel);
    abi.assertEqual(c.kAUGroupParameterID_PitchBend, au.au_group_parameter_id.pitch_bend);
    abi.assertEqual(c.kAUGroupParameterID_AllSoundOff, au.au_group_parameter_id.all_sound_off);
    abi.assertEqual(c.kAUGroupParameterID_ResetAllControllers, au.au_group_parameter_id.reset_all_controllers);
    abi.assertEqual(c.kAUGroupParameterID_Pan, au.au_group_parameter_id.pan);
    abi.assertEqual(c.kAUGroupParameterID_Foot, au.au_group_parameter_id.foot);
    abi.assertEqual(c.kAUGroupParameterID_ChannelPressure, au.au_group_parameter_id.channel_pressure);
    abi.assertEqual(c.kAUGroupParameterID_KeyPressure, au.au_group_parameter_id.key_pressure);
    abi.assertEqual(c.kAUGroupParameterID_Expression, au.au_group_parameter_id.expression);
    abi.assertEqual(c.kAUGroupParameterID_DataEntry, au.au_group_parameter_id.data_entry);
    abi.assertEqual(c.kAUGroupParameterID_Volume_LSB, au.au_group_parameter_id.volume_lsb);
    abi.assertEqual(c.kAUGroupParameterID_ModWheel_LSB, au.au_group_parameter_id.mod_wheel_lsb);
    abi.assertEqual(c.kAUGroupParameterID_Pan_LSB, au.au_group_parameter_id.pan_lsb);
    abi.assertEqual(c.kAUGroupParameterID_Foot_LSB, au.au_group_parameter_id.foot_lsb);
    abi.assertEqual(c.kAUGroupParameterID_Expression_LSB, au.au_group_parameter_id.expression_lsb);
    abi.assertEqual(c.kAUGroupParameterID_DataEntry_LSB, au.au_group_parameter_id.data_entry_lsb);
    abi.assertEqual(c.kAUGroupParameterID_KeyPressure_FirstKey, au.au_group_parameter_id.key_pressure_first_key);
    abi.assertEqual(c.kAUGroupParameterID_KeyPressure_LastKey, au.au_group_parameter_id.key_pressure_last_key);

    abi.assertEqual(c.kPannerParam_Gain, au.panner_param.gain);
    abi.assertEqual(c.kPannerParam_Azimuth, au.panner_param.azimuth);
    abi.assertEqual(c.kPannerParam_Elevation, au.panner_param.elevation);
    abi.assertEqual(c.kPannerParam_Distance, au.panner_param.distance);
    abi.assertEqual(c.kPannerParam_CoordScale, au.panner_param.coord_scale);
    abi.assertEqual(c.kPannerParam_RefDistance, au.panner_param.ref_distance);
}
