dxc.exe -T vs_6_0 -Fo Data/Shaders/Compiled/ImGuiVert.dxil -E vsMain Data/Shaders/HLSL/ImGui.hlsl
dxc.exe -T ps_6_0 -Fo Data/Shaders/Compiled/ImGuiFrag.dxil -E psMain Data/Shaders/HLSL/ImGui.hlsl

dxc.exe -T vs_6_0 -Fo Data/Shaders/Compiled/TriangleVert.dxil -E vsMain Data/Shaders/HLSL/Triangle.hlsl
dxc.exe -T ps_6_0 -Fo Data/Shaders/Compiled/TriangleFrag.dxil -E psMain Data/Shaders/HLSL/Triangle.hlsl