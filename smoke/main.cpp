#include <Jolt/Jolt.h>
#include <Jolt/RegisterTypes.h>
#include <Jolt/Core/Factory.h>
#include <ozz/animation/runtime/skeleton.h>
#include <Recast.h>
#include <meshoptimizer.h>
#include <FastNoise/FastNoise.h>
#include <cstdio>
#include <cmath>
int main() {
    JPH::RegisterDefaultAllocator();
    JPH::Factory::sInstance = new JPH::Factory();
    JPH::RegisterTypes();
    JPH::UnregisterTypes();
    delete JPH::Factory::sInstance;
    JPH::Factory::sInstance = nullptr;
    puts("Jolt OK");
    ozz::animation::Skeleton skeleton;
    if(skeleton.num_joints()!=0) return 2;
    puts("ozz OK");
    float a[3]={}, b[3]={10,2,20};
    int x,y;
    rcCalcGridSize(a,b,0.5f,&x,&y);
    if(x!=20 || y!=40) return 3;
    puts("Recast OK");
    unsigned int remap[3], vertices[]={1,2,1};
    if(meshopt_generateVertexRemap(remap,nullptr,3,vertices,3,sizeof(unsigned int))!=2) return 4;
    puts("meshoptimizer OK");
    auto noise=FastNoise::New<FastNoise::Simplex>();
    if(!std::isfinite(noise->GenSingle2D(0.2f,0.4f,1))) return 5;
    puts("FastNoise OK");
}
