enum NodeType : u8 {
  Branch,
  Leaf
};

struct ScPoint3d {
  float mX;
  float mY;
  float mZ;
};

struct ScVector {
  float mX;
  float mY;
  float mZ;
};

struct ScBoundingBox {
  ScPoint3d min;
  ScPoint3d max;
};

using GcSurfaceOctNode;
struct SurfaceNodePtr {
  u32 ptr;
  if (ptr != 0) {
    GcSurfaceOctNode node @ ptr;
  }
};


struct GcSurfaceOctNode {
  u16 index;
  u16 polync_count;
  u32 polylist_ptr;
  u32 polylist_other_ptr;
  SurfaceNodePtr child_nodes[8];
  u32 adjacent_node_ptrs;
  if (adjacent_node_ptrs != 0) {
    u32 node_ptrs[6] @ adjacent_node_ptrs;
  }
  NodeType type;
  padding[3];
  ScBoundingBox bounding_box;
};

struct BCLFile {
  u32 magic;
  ScBoundingBox bounding_box;
  GcSurfaceOctNode oct_node;
};



BCLFile bcl @ 0x00;