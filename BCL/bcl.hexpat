struct ScPoint3d {
  float mX;
  float mY;
  float mZ;
};

struct BCLTri {
  u16 first_point_idx;
  ScPoint3d first_point @ (first_point_idx * 12) + 4;
  u16 second_point_idx;
  ScPoint3d second_point @ (second_point_idx * 12) + 4;
  u16 third_point_idx;
  ScPoint3d third_point @ (third_point_idx * 12) + 4;
  u16 material_idx; // indexes into materials SLB
};

struct BCL {
  u16 numtris_offset;
  u16 num_tris @ (numtris_offset * 12) + 4;
  BCLTri tris[num_tris] @ (numtris_offset * 12) + 6;
};

BCL bcl @ 0x00;
