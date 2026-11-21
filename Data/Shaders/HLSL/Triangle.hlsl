struct VertexOutput
{
    float4 position : SV_Position;
};

VertexOutput vsMain(uint vertexID : SV_VertexID)
{
    const float4 positions[3] =
    {
        { -0.5f,  0.5f, 1.0f, 1.0f },
        {  0.0f, -0.5f, 1.0f, 1.0f },
        {  0.5f,  0.5f, 1.0f, 1.0f }
    };
    
    VertexOutput output;
    output.position = positions[vertexID];
    return output;
}




float4 psMain(VertexOutput input) : SV_Target0
{
    return float4(0.0f, 0.0f, 0.0f, 1.0f);
}