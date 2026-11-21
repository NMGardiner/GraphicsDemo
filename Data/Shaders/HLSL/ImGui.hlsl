struct VertexInput
{
    float2 position : POSITION;
    float2 texCoords : TEXCOORD0;
    float4 colour : COLOR0;
};

struct VertexOutput
{
    float4 position : SV_Position;
    float2 texCoords : TEXCOORD0;
    float4 colour : COLOR0;
};

struct VertexConstants
{
    float2 translation;
    float2 scale;
};

ConstantBuffer<VertexConstants> vertexRootConstants : register(b0, space0);

VertexOutput vsMain(VertexInput input)
{
    VertexOutput output;
    output.position = float4((input.position * vertexRootConstants.scale) + vertexRootConstants.translation, 0.0f, 1.0f);
    output.colour = input.colour;
    output.texCoords = input.texCoords;

    return output;
}



struct FragmentConstants
{
    uint textureIndex;
};

ConstantBuffer<FragmentConstants> fragmentRootConstants : register(b0, space0);

SamplerState textureSampler : register(s0, space0);
Texture2D textures[64] : register(t0, space0);

float4 psMain(VertexOutput input) : SV_Target0
{
    return float4(input.colour * textures[NonUniformResourceIndex(fragmentRootConstants.textureIndex)].Sample(textureSampler, input.texCoords));
}
