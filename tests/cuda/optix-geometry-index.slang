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

struct ProceduralAttributes
{
    float value;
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

[shader("intersection")]
void intersectionShader()
{
    ProceduralAttributes attrs;
    attrs.value = 0.0f;
    ReportHit(0.5f, GeometryIndex(), attrs);
}
