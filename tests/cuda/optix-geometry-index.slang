//TEST:SIMPLE(filecheck=CHECK): -target cuda
//TEST:SIMPLE(filecheck=CHECK_PTX): -target ptx

//CHECK-DAG: optixGetSbtGASIndex()
//CHECK_PTX-DAG: _optix_read_sbt_gas_idx

struct Payload
{
    uint geometryIndex;
};

struct AnyHitPayload
{
    uint geometryIndex;
};

[shader("closesthit")]
void closestHitShader(inout Payload payload, BuiltInTriangleIntersectionAttributes attributes)
{
    payload.geometryIndex = GeometryIndex();
}

[shader("anyhit")]
void anyHitShader(inout AnyHitPayload payload, BuiltInTriangleIntersectionAttributes attributes)
{
    payload.geometryIndex = GeometryIndex();
}
