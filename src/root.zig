const mac_types = @import("mac_types.zig");
pub const OSStatus = mac_types.OSStatus;
pub const FourCharCode = mac_types.FourCharCode;
pub const OSType = mac_types.OSType;
pub const fourCharCode = mac_types.fourCharCode;
pub const Boolean = mac_types.Boolean;

const core_foundation = @import("core_foundation.zig");
pub const CFStringRef = core_foundation.CFStringRef;
pub const CFArrayRef = core_foundation.CFArrayRef;
pub const CFDictionaryRef = core_foundation.CFDictionaryRef;
pub const CFURLRef = core_foundation.CFURLRef;
pub const CFRunLoopRef = core_foundation.CFRunLoopRef;

const core_audio_base_types = @import("core_audio_base_types.zig");
pub const AudioBuffer = core_audio_base_types.AudioBuffer;
pub const AudioBufferList = core_audio_base_types.AudioBufferList;
pub const AudioFormatID = core_audio_base_types.AudioFormatID;
pub const AudioFormatFlags = core_audio_base_types.AudioFormatFlags;
pub const AudioStreamBasicDescription = core_audio_base_types.AudioStreamBasicDescription;
pub const AudioStreamPacketDescription = core_audio_base_types.AudioStreamPacketDescription;
pub const SMPTETimeType = core_audio_base_types.SMPTETimeType;
pub const SMPTETimeFlags = core_audio_base_types.SMPTETimeFlags;
pub const SMPTETime = core_audio_base_types.SMPTETime;
pub const AudioTimeStampFlags = core_audio_base_types.AudioTimeStampFlags;
pub const AudioTimeStamp = core_audio_base_types.AudioTimeStamp;
pub const AudioChannelLabel = core_audio_base_types.AudioChannelLabel;
pub const AudioChannelLayoutTag = core_audio_base_types.AudioChannelLayoutTag;
