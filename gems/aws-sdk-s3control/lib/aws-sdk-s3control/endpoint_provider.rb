# frozen_string_literal: true

# This is generated code!

module Aws::S3Control
  # Resolve an endpoint from {EndpointParameters}.
  class EndpointProvider
    # The BDD nodes as three parallel arrays, indexed by a reference plus OFFSET. A complement edge, a negative
    # reference, has its own entry with the high and low references swapped.
    CONDS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1,
      11, 12, 15, 21, 23, 24, 25, 26, 27, 28, 39, 40, 42, 22, 30, 31,
      32, 39, 41, 15, 21, 23, 24, 2, 4, 6, 7, 8, 9, 11, 12, 13,
      13, 15, 16, 21, 23, 24, 25, 26, 27, 28, 33, 38, 39, 40, 42, 40,
      43, 44, 45, 46, 47, 63, 64, 65, 22, 30, 31, 32, 33, 36, 39, 41,
      48, 49, 50, 51, 52, 53, 58, 59, 60, 12, 13, 14, 15, 16, 21, 23,
      24, 33, 35, 34, 35, 37, 37, 25, 26, 27, 28, 33, 38, 39, 40, 42,
      40, 43, 44, 45, 46, 47, 63, 64, 65, 22, 30, 31, 32, 33, 36, 39,
      41, 48, 49, 50, 51, 52, 53, 58, 59, 60, 15, 20, 16, 20, 21, 23,
      24, 25, 26, 27, 28, 33, 38, 39, 40, 42, 40, 43, 44, 45, 46, 47,
      63, 64, 65, 22, 30, 31, 32, 33, 36, 39, 41, 48, 49, 50, 51, 52,
      53, 58, 59, 60, 14, 15, 16, 17, 18, 19, 29, 54, 55, 56, 57, 61,
      62, 13, 14, 15, 16, 21, 23, 24, 33, 35, 34, 35, 37, 37, 10, 11,
      12, 12, 14, 39, 66, 5, 11, 12, 33, 35, 34, 37, 12, 14, 33, 35,
      34, 37, 3, 4, 6, 7, 8, 9, 11, 12, 13, 13, 15, 16, 21, 23,
      24, 25, 26, 27, 28, 33, 38, 39, 40, 42, 40, 43, 44, 45, 46, 47,
      63, 64, 65, 22, 30, 31, 32, 33, 36, 39, 41, 48, 49, 50, 51, 52,
      53, 58, 59, 60, 12, 13, 14, 15, 16, 21, 23, 24, 33, 35, 34, 35,
      37, 37, 15, 20, 16, 20, 21, 23, 24, 33, 35, 34, 35, 37, 37, 25,
      26, 27, 28, 33, 38, 39, 40, 42, 40, 43, 44, 45, 46, 47, 39, 40,
      42, 40, 43, 44, 45, 46, 47, 63, 64, 65, 22, 30, 31, 32, 33, 36,
      39, 41, 48, 49, 50, 51, 52, 53, 39, 41, 48, 48, 49, 50, 51, 52,
      53, 58, 59, 60, 14, 15, 16, 17, 18, 19, 29, 54, 55, 56, 57, 61,
      62, 13, 14, 15, 16, 21, 23, 24, 33, 35, 34, 35, 37, 37, 15, 20,
      16, 20, 21, 23, 24, 33, 35, 37, 34, 37, 37, 25, 26, 27, 28, 40,
      22, 30, 31, 32, 48, 10, 11, 12, 39, 66, 12, 14, 39, 66, 39, 66,
      39, 66, 5, 33, 35, 34, 11, 12, 33, 35, 34, 37, 12, 14, 33, 35,
      34, 37, 33, 35, 34, 37, 33, 35, 34,
    ].freeze

    HIGHS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 27,
      5, 23, 7, 17, 9, 10, 11, 100_000_038, 13, 14, 100_000_051, 16, 100_000_051, 18, 100_000_038, 20,
      21, 100_000_036, 100_000_036, 24, 388, 26, 383, 214, 201, 30, 31, 32, 194, 77, 36, 169,
      100_000_013, 38, 100_000_013, 60, 41, 42, 43, 100_000_038, 45, 46, 47, 48, 51, 50, 52, 52,
      53, 54, 55, 100_000_033, 57, 58, 59, 100_000_043, 61, 100_000_038, 63, 64, 65, 66, 68, 68,
      69, 70, 71, 72, 100_000_033, 74, 75, 76, 100_000_026, 181, 168, 126, 81, 171, 109, 84,
      91, 87, 379, 88, 90, 100_000_061, 100_000_060, 92, 100_000_038, 94, 95, 96, 97, 100, 99, 101,
      101, 102, 103, 104, 100_000_033, 106, 107, 108, 100_000_045, 110, 100_000_038, 112, 113, 114, 115, 117,
      117, 118, 119, 120, 121, 100_000_033, 123, 124, 125, 100_000_028, 128, 100_000_021, 100_000_014, 100_000_021, 151, 132,
      133, 134, 100_000_038, 136, 137, 138, 139, 142, 141, 143, 143, 144, 145, 146, 100_000_033, 148,
      149, 150, 100_000_044, 152, 100_000_038, 154, 155, 156, 157, 159, 159, 160, 161, 162, 163, 100_000_033,
      165, 166, 167, 100_000_027, 100_000_014, 170, 171, 172, 100_000_016, 174, 100_000_016, 176, 100_000_016, 178, 100_000_016, 180,
      100_000_016, 100_000_005, 370, 184, 100_000_005, 388, 187, 383, 190, 379, 191, 193, 100_000_059, 100_000_058, 195, 197,
      396, 404, 402, 100_000_016, 100_000_016, 202, 208, 204, 206, 100_000_002, 207, 100_000_009, 426, 422, 212, 100_000_002,
      213, 100_000_010, 100_000_001, 406, 217, 218, 219, 393, 264, 223, 345, 100_000_013, 225, 100_000_013, 247, 228,
      229, 230, 100_000_038, 232, 233, 234, 235, 238, 237, 239, 239, 240, 241, 242, 100_000_033, 244,
      245, 246, 100_000_041, 248, 100_000_038, 250, 251, 252, 253, 255, 255, 256, 257, 258, 259, 100_000_033,
      261, 262, 263, 100_000_024, 357, 344, 278, 268, 347, 318, 271, 291, 274, 379, 275, 277,
      100_000_057, 100_000_056, 280, 100_000_020, 100_000_014, 100_000_020, 318, 284, 291, 287, 379, 288, 290, 100_000_053, 100_000_052, 292,
      100_000_038, 294, 295, 296, 306, 300, 299, 301, 301, 302, 303, 304, 100_000_033, 100_000_040, 309, 308,
      310, 310, 311, 312, 313, 100_000_033, 315, 316, 317, 100_000_042, 319, 100_000_038, 321, 322, 323, 332,
      326, 326, 327, 328, 329, 330, 100_000_033, 100_000_023, 335, 335, 100_000_022, 336, 337, 338, 339, 100_000_033,
      341, 342, 343, 100_000_025, 100_000_014, 346, 347, 348, 100_000_015, 350, 100_000_015, 352, 100_000_015, 354, 100_000_015, 356,
      100_000_015, 100_000_005, 370, 360, 100_000_005, 388, 363, 383, 366, 379, 367, 369, 100_000_055, 100_000_054, 372, 100_000_019,
      100_000_005, 100_000_019, 388, 376, 383, 380, 379, 100_000_002, 382, 100_000_003, 100_000_005, 384, 100_000_038, 386, 387, 100_000_005,
      389, 100_000_038, 391, 392, 100_000_005, 394, 398, 396, 100_000_013, 100_000_013, 404, 402, 100_000_015, 100_000_015, 100_000_014, 100_000_014,
      100_000_005, 100_000_005, 410, 409, 100_000_002, 100_000_004, 416, 412, 414, 100_000_002, 415, 100_000_007, 426, 422, 420, 100_000_002,
      421, 100_000_008, 424, 100_000_002, 425, 100_000_006, 428, 100_000_002, 100_000_005,
    ].freeze

    LOWS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100_000_062, 4,
      6, 6, 8, 8, 100_000_062, 100_000_062, 100_000_038, 12, 100_000_038, 100_000_037, 15, 100_000_051, 100_000_039, 100_000_038, 19, 100_000_038,
      100_000_037, 22, 334, 25, 25, 100_000_062, 100_000_062, 28, 29, 33, 33, 33, 33, 34, 35, 80,
      37, 40, 39, 40, 188, 188, 100_000_038, 44, 100_000_038, 100_000_037, 48, 297, 49, 100_000_051, 100_000_039, 100_000_051,
      100_000_051, 100_000_050, 100_000_049, 56, 100_000_048, 100_000_031, 100_000_047, 100_000_046, 100_000_038, 62, 100_000_038, 100_000_037, 66, 324, 67, 334,
      100_000_036, 100_000_036, 100_000_035, 100_000_034, 73, 100_000_032, 100_000_031, 100_000_030, 100_000_029, 78, 79, 80, 83, 82, 83, 85,
      85, 86, 89, 381, 89, 100_000_011, 100_000_011, 100_000_038, 93, 100_000_038, 100_000_037, 97, 297, 98, 100_000_051, 100_000_039,
      100_000_051, 100_000_051, 100_000_050, 100_000_049, 105, 100_000_048, 100_000_031, 100_000_047, 100_000_046, 100_000_038, 111, 100_000_038, 100_000_037, 115, 324, 116,
      334, 100_000_036, 100_000_036, 100_000_035, 100_000_034, 122, 100_000_032, 100_000_031, 100_000_030, 100_000_029, 127, 131, 129, 130, 131, 285,
      285, 100_000_038, 135, 100_000_038, 100_000_037, 139, 297, 140, 100_000_051, 100_000_039, 100_000_051, 100_000_051, 100_000_050, 100_000_049, 147, 100_000_048,
      100_000_031, 100_000_047, 100_000_046, 100_000_038, 153, 100_000_038, 100_000_037, 157, 324, 158, 334, 100_000_036, 100_000_036, 100_000_035, 100_000_034, 164,
      100_000_032, 100_000_031, 100_000_030, 100_000_029, 169, 100_000_016, 100_000_016, 173, 173, 175, 175, 177, 177, 179, 179, 100_000_018,
      100_000_018, 182, 183, 186, 185, 186, 188, 188, 189, 192, 381, 192, 100_000_011, 100_000_011, 100_000_017, 196,
      199, 198, 199, 200, 100_000_012, 407, 203, 210, 205, 207, 100_000_003, 100_000_011, 209, 210, 211, 213,
      100_000_003, 100_000_011, 215, 216, 220, 220, 220, 220, 221, 222, 267, 224, 227, 226, 227, 364,
      364, 100_000_038, 231, 100_000_038, 100_000_037, 235, 297, 236, 100_000_051, 100_000_039, 100_000_051, 100_000_051, 100_000_050, 100_000_049, 243, 100_000_048,
      100_000_031, 100_000_047, 100_000_046, 100_000_038, 249, 100_000_038, 100_000_037, 253, 324, 254, 334, 100_000_036, 100_000_036, 100_000_035, 100_000_034, 260,
      100_000_032, 100_000_031, 100_000_030, 100_000_029, 265, 266, 267, 270, 269, 270, 272, 272, 273, 276, 381, 276,
      100_000_011, 100_000_011, 279, 283, 281, 282, 283, 285, 285, 286, 289, 381, 289, 100_000_011, 100_000_011, 100_000_038,
      293, 100_000_038, 100_000_037, 306, 297, 298, 100_000_051, 100_000_039, 100_000_051, 100_000_051, 100_000_050, 100_000_049, 305, 100_000_048, 307, 100_000_051,
      100_000_039, 100_000_051, 100_000_051, 100_000_050, 100_000_049, 314, 100_000_048, 100_000_031, 100_000_047, 100_000_046, 100_000_038, 320, 100_000_038, 100_000_037, 332, 324,
      325, 334, 100_000_036, 100_000_036, 100_000_035, 100_000_034, 331, 100_000_032, 333, 334, 100_000_036, 100_000_036, 100_000_036, 100_000_035, 100_000_034, 340,
      100_000_032, 100_000_031, 100_000_030, 100_000_029, 345, 100_000_015, 100_000_015, 349, 349, 351, 351, 353, 353, 355, 355, 100_000_018,
      100_000_018, 358, 359, 362, 361, 362, 364, 364, 365, 368, 381, 368, 100_000_011, 100_000_011, 371, 375,
      373, 374, 375, 377, 377, 378, 382, 100_000_011, 381, 100_000_011, 100_000_011, 100_000_038, 385, 100_000_038, 100_000_037, 100_000_051,
      100_000_038, 390, 100_000_038, 100_000_037, 100_000_036, 100_000_017, 395, 400, 397, 100_000_012, 399, 400, 401, 100_000_012, 403, 100_000_012,
      405, 100_000_012, 407, 408, 100_000_004, 100_000_003, 411, 418, 413, 415, 100_000_003, 100_000_011, 417, 418, 419, 421,
      100_000_003, 100_000_011, 423, 425, 100_000_003, 100_000_011, 427, 100_000_005, 100_000_003,
    ].freeze

    ROOT_REF = 2
    OFFSET = 428

    # @param [EndpointParameters] parameters
    # @return [Smithy::Client::EndpointRules::Endpoint]
    # @raise [ArgumentError]
    def resolve(parameters)
      partition_result = nil
      resource_arn = nil
      arn_partition_ssa_3 = nil
      url = nil
      access_point_arn = nil
      arn_type_ssa_1 = nil
      bucket_arn = nil
      arn_type_ssa_2 = nil
      outpost_id_ssa_2 = nil
      outpost_id_ssa_1 = nil
      arn_partition_ssa_2 = nil
      arn_partition_ssa_1 = nil
      outpost_type_ssa_1 = nil
      outpost_type_ssa_2 = nil

      ref = ROOT_REF
      while ref < 100_000_000
        idx = ref + OFFSET
        cond = case CONDS[idx]
               when 0 then !parameters.region.nil?
               when 1 then !!(partition_result = Aws::Core::EndpointRules.partition(parameters.region))
               when 2 then (parameters.use_fips == true)
               when 3 then (partition_result["name"] == "aws-cn")
               when 4 then !parameters.outpost_id.nil?
               when 5 then Smithy::Client::EndpointRules.valid_host_label?(parameters.outpost_id, false)
               when 6 then !parameters.resource_arn.nil?
               when 7 then !!(resource_arn = Aws::Core::EndpointRules.parse_arn(parameters.resource_arn))
               when 8 then (resource_arn["service"] == "s3express")
               when 9 then !!(arn_partition_ssa_3 = Aws::Core::EndpointRules.partition(resource_arn["region"]))
               when 10 then (arn_partition_ssa_3["name"] == partition_result["name"])
               when 11 then !parameters.endpoint.nil?
               when 12 then (parameters.use_dual_stack == true)
               when 13 then ((parameters.use_s3_express_control_endpoint.nil? ? false : parameters.use_s3_express_control_endpoint) == true)
               when 14 then !!(url = Smithy::Client::EndpointRules.parse_url(parameters.endpoint))
               when 15 then !parameters.access_point_name.nil?
               when 16 then (parameters.access_point_name.ascii_only? && parameters.access_point_name.end_with?("--xa-s3"))
               when 17 then Smithy::Client::EndpointRules.substring(parameters.access_point_name, 7, 15, true)
               when 18 then (parameters.access_point_name.ascii_only? && parameters.access_point_name[-17, 2] == "--")
               when 19 then Smithy::Client::EndpointRules.substring(parameters.access_point_name, 7, 16, true)
               when 20 then (parameters.region == "snow")
               when 21 then !!(access_point_arn = Aws::Core::EndpointRules.parse_arn(parameters.access_point_name))
               when 22 then !!(arn_type_ssa_1 = access_point_arn["resourceId"][0])
               when 23 then !parameters.bucket.nil?
               when 24 then !!(bucket_arn = Aws::Core::EndpointRules.parse_arn(parameters.bucket))
               when 25 then !!(arn_type_ssa_2 = bucket_arn["resourceId"][0])
               when 26 then (arn_type_ssa_2 == "")
               when 27 then (bucket_arn["service"] == "s3-outposts")
               when 28 then !!(outpost_id_ssa_2 = bucket_arn["resourceId"][1])
               when 29 then (parameters.access_point_name.ascii_only? && parameters.access_point_name[-18, 2] == "--")
               when 30 then (arn_type_ssa_1 == "")
               when 31 then (access_point_arn["service"] == "s3-outposts")
               when 32 then !!(outpost_id_ssa_1 = access_point_arn["resourceId"][1])
               when 33 then !parameters.account_id.nil?
               when 34 then Smithy::Client::EndpointRules.valid_host_label?(parameters.account_id, false)
               when 35 then ((parameters.requires_account_id.nil? ? false : parameters.requires_account_id) == true)
               when 36 then (parameters.account_id == access_point_arn["accountId"])
               when 37 then Smithy::Client::EndpointRules.valid_host_label?(parameters.region, true)
               when 38 then (parameters.account_id == bucket_arn["accountId"])
               when 39 then ((parameters.use_arn_region.nil? ? true : parameters.use_arn_region) == true)
               when 40 then Smithy::Client::EndpointRules.valid_host_label?(outpost_id_ssa_2, false)
               when 41 then (parameters.region == access_point_arn["region"])
               when 42 then (parameters.region == bucket_arn["region"])
               when 43 then !!(arn_partition_ssa_2 = Aws::Core::EndpointRules.partition(bucket_arn["region"]))
               when 44 then (arn_partition_ssa_2["name"] == partition_result["name"])
               when 45 then Smithy::Client::EndpointRules.valid_host_label?(bucket_arn["region"], true)
               when 46 then (bucket_arn["accountId"] == "")
               when 47 then Smithy::Client::EndpointRules.valid_host_label?(bucket_arn["accountId"], false)
               when 48 then Smithy::Client::EndpointRules.valid_host_label?(outpost_id_ssa_1, false)
               when 49 then !!(arn_partition_ssa_1 = Aws::Core::EndpointRules.partition(access_point_arn["region"]))
               when 50 then (arn_partition_ssa_1["name"] == partition_result["name"])
               when 51 then Smithy::Client::EndpointRules.valid_host_label?(access_point_arn["region"], true)
               when 52 then (access_point_arn["accountId"] == "")
               when 53 then Smithy::Client::EndpointRules.valid_host_label?(access_point_arn["accountId"], false)
               when 54 then Smithy::Client::EndpointRules.substring(parameters.access_point_name, 7, 20, true)
               when 55 then (parameters.access_point_name.ascii_only? && parameters.access_point_name[-22, 2] == "--")
               when 56 then Smithy::Client::EndpointRules.substring(parameters.access_point_name, 7, 21, true)
               when 57 then (parameters.access_point_name.ascii_only? && parameters.access_point_name[-23, 2] == "--")
               when 58 then !!(outpost_type_ssa_1 = access_point_arn["resourceId"][2])
               when 59 then access_point_arn["resourceId"][3]
               when 60 then (outpost_type_ssa_1 == "accesspoint")
               when 61 then Smithy::Client::EndpointRules.substring(parameters.access_point_name, 7, 27, true)
               when 62 then (parameters.access_point_name.ascii_only? && parameters.access_point_name[-29, 2] == "--")
               when 63 then !!(outpost_type_ssa_2 = bucket_arn["resourceId"][2])
               when 64 then bucket_arn["resourceId"][3]
               when 65 then (outpost_type_ssa_2 == "bucket")
               when 66 then (parameters.region == resource_arn["region"])
               end
        ref = cond ? HIGHS[idx] : LOWS[idx]
      end

      case ref - 100_000_000
      when 0 then raise ArgumentError, "No endpoint rule matched"
      when 1 then raise ArgumentError, "Partition does not support FIPS"
      when 2 then raise ArgumentError, "AccountId is required but not set"
      when 3 then raise ArgumentError, "AccountId must only contain a-z, A-Z, 0-9 and `-`."
      when 4 then raise ArgumentError, "OutpostId must only contain a-z, A-Z, 0-9 and `-`."
      when 5 then raise ArgumentError, "Invalid Configuration: DualStack and custom endpoint are not supported"
      when 6 then Smithy::Client::EndpointRules::Endpoint.new("#{url['scheme']}://#{url['authority']}#{url['path']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3-outposts", "signingRegion" => "#{parameters.region}"}]})
      when 7 then Smithy::Client::EndpointRules::Endpoint.new("https://s3-outposts-fips.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3-outposts", "signingRegion" => "#{parameters.region}"}]})
      when 8 then Smithy::Client::EndpointRules::Endpoint.new("https://s3-outposts-fips.#{parameters.region}.#{partition_result['dnsSuffix']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3-outposts", "signingRegion" => "#{parameters.region}"}]})
      when 9 then Smithy::Client::EndpointRules::Endpoint.new("https://s3-outposts.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3-outposts", "signingRegion" => "#{parameters.region}"}]})
      when 10 then Smithy::Client::EndpointRules::Endpoint.new("https://s3-outposts.#{parameters.region}.#{partition_result['dnsSuffix']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3-outposts", "signingRegion" => "#{parameters.region}"}]})
      when 11 then raise ArgumentError, "Invalid region: region was not a valid DNS name."
      when 12 then raise ArgumentError, "Invalid configuration: region from ARN `#{resource_arn['region']}` does not match client region `#{parameters.region}` and UseArnRegion is `false`"
      when 13 then raise ArgumentError, "S3Express does not support Dual-stack."
      when 14 then Smithy::Client::EndpointRules::Endpoint.new("#{url['scheme']}://#{url['authority']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3express", "signingRegion" => "#{parameters.region}"}]})
      when 15 then Smithy::Client::EndpointRules::Endpoint.new("https://s3express-control-fips.#{parameters.region}.#{partition_result['dnsSuffix']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3express", "signingRegion" => "#{parameters.region}"}]})
      when 16 then Smithy::Client::EndpointRules::Endpoint.new("https://s3express-control.#{parameters.region}.#{partition_result['dnsSuffix']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3express", "signingRegion" => "#{parameters.region}"}]})
      when 17 then raise ArgumentError, "Client was configured for partition `#{partition_result['name']}` but ARN has `#{arn_partition_ssa_3['name']}`"
      when 18 then raise ArgumentError, "Unrecognized S3Express Access Point name format."
      when 19 then raise ArgumentError, "S3 Snow does not support DualStack"
      when 20 then raise ArgumentError, "S3 Snow does not support FIPS"
      when 21 then Smithy::Client::EndpointRules::Endpoint.new("#{url['scheme']}://#{url['authority']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3", "signingRegion" => "#{parameters.region}"}]})
      when 22 then raise ArgumentError, "Invalid configuration: region from ARN `#{access_point_arn['region']}` does not match client region `#{parameters.region}` and UseArnRegion is `false`"
      when 23 then raise ArgumentError, "Invalid ARN: the accountId specified in the ARN (`#{access_point_arn['accountId']}`) does not match the parameter (`#{parameters.account_id}`)"
      when 24 then Smithy::Client::EndpointRules::Endpoint.new("https://s3-outposts-fips.#{access_point_arn['region']}.#{arn_partition_ssa_1['dualStackDnsSuffix']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3-outposts", "signingRegion" => "#{access_point_arn['region']}"}]}, {"x-amz-account-id" => ["#{access_point_arn['accountId']}"], "x-amz-outpost-id" => ["#{outpost_id_ssa_1}"]})
      when 25 then Smithy::Client::EndpointRules::Endpoint.new("https://s3-outposts-fips.#{access_point_arn['region']}.#{arn_partition_ssa_1['dnsSuffix']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3-outposts", "signingRegion" => "#{access_point_arn['region']}"}]}, {"x-amz-account-id" => ["#{access_point_arn['accountId']}"], "x-amz-outpost-id" => ["#{outpost_id_ssa_1}"]})
      when 26 then Smithy::Client::EndpointRules::Endpoint.new("https://s3-outposts.#{access_point_arn['region']}.#{arn_partition_ssa_1['dualStackDnsSuffix']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3-outposts", "signingRegion" => "#{access_point_arn['region']}"}]}, {"x-amz-account-id" => ["#{access_point_arn['accountId']}"], "x-amz-outpost-id" => ["#{outpost_id_ssa_1}"]})
      when 27 then Smithy::Client::EndpointRules::Endpoint.new("#{url['scheme']}://#{url['authority']}#{url['path']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3-outposts", "signingRegion" => "#{access_point_arn['region']}"}]}, {"x-amz-account-id" => ["#{access_point_arn['accountId']}"], "x-amz-outpost-id" => ["#{outpost_id_ssa_1}"]})
      when 28 then Smithy::Client::EndpointRules::Endpoint.new("https://s3-outposts.#{access_point_arn['region']}.#{arn_partition_ssa_1['dnsSuffix']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3-outposts", "signingRegion" => "#{access_point_arn['region']}"}]}, {"x-amz-account-id" => ["#{access_point_arn['accountId']}"], "x-amz-outpost-id" => ["#{outpost_id_ssa_1}"]})
      when 29 then raise ArgumentError, "Expected an outpost type `accesspoint`, found `#{outpost_type_ssa_1}`"
      when 30 then raise ArgumentError, "Invalid ARN: expected an access point name"
      when 31 then raise ArgumentError, "Invalid ARN: Expected a 4-component resource"
      when 32 then raise ArgumentError, "Invalid ARN: The account id may only contain a-z, A-Z, 0-9 and `-`. Found: `#{access_point_arn['accountId']}`"
      when 33 then raise ArgumentError, "Invalid ARN: missing account ID"
      when 34 then raise ArgumentError, "Invalid region in ARN: `#{access_point_arn['region']}` (invalid DNS name)"
      when 35 then raise ArgumentError, "Client was configured for partition `#{partition_result['name']}` but ARN has `#{arn_partition_ssa_1['name']}`"
      when 36 then raise ArgumentError, "Invalid ARN: The outpost Id must only contain a-z, A-Z, 0-9 and `-`., found: `#{outpost_id_ssa_1}`"
      when 37 then raise ArgumentError, "Invalid ARN: The Outpost Id was not set"
      when 38 then raise ArgumentError, "Invalid ARN: No ARN type specified"
      when 39 then raise ArgumentError, "Invalid configuration: region from ARN `#{bucket_arn['region']}` does not match client region `#{parameters.region}` and UseArnRegion is `false`"
      when 40 then raise ArgumentError, "Invalid ARN: the accountId specified in the ARN (`#{bucket_arn['accountId']}`) does not match the parameter (`#{parameters.account_id}`)"
      when 41 then Smithy::Client::EndpointRules::Endpoint.new("https://s3-outposts-fips.#{bucket_arn['region']}.#{arn_partition_ssa_2['dualStackDnsSuffix']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3-outposts", "signingRegion" => "#{bucket_arn['region']}"}]}, {"x-amz-account-id" => ["#{bucket_arn['accountId']}"], "x-amz-outpost-id" => ["#{outpost_id_ssa_2}"]})
      when 42 then Smithy::Client::EndpointRules::Endpoint.new("https://s3-outposts-fips.#{bucket_arn['region']}.#{arn_partition_ssa_2['dnsSuffix']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3-outposts", "signingRegion" => "#{bucket_arn['region']}"}]}, {"x-amz-account-id" => ["#{bucket_arn['accountId']}"], "x-amz-outpost-id" => ["#{outpost_id_ssa_2}"]})
      when 43 then Smithy::Client::EndpointRules::Endpoint.new("https://s3-outposts.#{bucket_arn['region']}.#{arn_partition_ssa_2['dualStackDnsSuffix']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3-outposts", "signingRegion" => "#{bucket_arn['region']}"}]}, {"x-amz-account-id" => ["#{bucket_arn['accountId']}"], "x-amz-outpost-id" => ["#{outpost_id_ssa_2}"]})
      when 44 then Smithy::Client::EndpointRules::Endpoint.new("#{url['scheme']}://#{url['authority']}#{url['path']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3-outposts", "signingRegion" => "#{bucket_arn['region']}"}]}, {"x-amz-account-id" => ["#{bucket_arn['accountId']}"], "x-amz-outpost-id" => ["#{outpost_id_ssa_2}"]})
      when 45 then Smithy::Client::EndpointRules::Endpoint.new("https://s3-outposts.#{bucket_arn['region']}.#{arn_partition_ssa_2['dnsSuffix']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3-outposts", "signingRegion" => "#{bucket_arn['region']}"}]}, {"x-amz-account-id" => ["#{bucket_arn['accountId']}"], "x-amz-outpost-id" => ["#{outpost_id_ssa_2}"]})
      when 46 then raise ArgumentError, "Invalid ARN: Expected an outpost type `bucket`, found `#{outpost_type_ssa_2}`"
      when 47 then raise ArgumentError, "Invalid ARN: expected a bucket name"
      when 48 then raise ArgumentError, "Invalid ARN: The account id may only contain a-z, A-Z, 0-9 and `-`. Found: `#{bucket_arn['accountId']}`"
      when 49 then raise ArgumentError, "Invalid region in ARN: `#{bucket_arn['region']}` (invalid DNS name)"
      when 50 then raise ArgumentError, "Client was configured for partition `#{partition_result['name']}` but ARN has `#{arn_partition_ssa_2['name']}`"
      when 51 then raise ArgumentError, "Invalid ARN: The outpost Id must only contain a-z, A-Z, 0-9 and `-`., found: `#{outpost_id_ssa_2}`"
      when 52 then Smithy::Client::EndpointRules::Endpoint.new("#{url['scheme']}://#{parameters.account_id}.#{url['authority']}#{url['path']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3", "signingRegion" => "#{parameters.region}"}]})
      when 53 then Smithy::Client::EndpointRules::Endpoint.new("#{url['scheme']}://#{url['authority']}#{url['path']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3", "signingRegion" => "#{parameters.region}"}]})
      when 54 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.account_id}.s3-control-fips.dualstack.#{parameters.region}.#{partition_result['dnsSuffix']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3", "signingRegion" => "#{parameters.region}"}]})
      when 55 then Smithy::Client::EndpointRules::Endpoint.new("https://s3-control-fips.dualstack.#{parameters.region}.#{partition_result['dnsSuffix']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3", "signingRegion" => "#{parameters.region}"}]})
      when 56 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.account_id}.s3-control-fips.#{parameters.region}.#{partition_result['dnsSuffix']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3", "signingRegion" => "#{parameters.region}"}]})
      when 57 then Smithy::Client::EndpointRules::Endpoint.new("https://s3-control-fips.#{parameters.region}.#{partition_result['dnsSuffix']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3", "signingRegion" => "#{parameters.region}"}]})
      when 58 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.account_id}.s3-control.dualstack.#{parameters.region}.#{partition_result['dnsSuffix']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3", "signingRegion" => "#{parameters.region}"}]})
      when 59 then Smithy::Client::EndpointRules::Endpoint.new("https://s3-control.dualstack.#{parameters.region}.#{partition_result['dnsSuffix']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3", "signingRegion" => "#{parameters.region}"}]})
      when 60 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.account_id}.s3-control.#{parameters.region}.#{partition_result['dnsSuffix']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3", "signingRegion" => "#{parameters.region}"}]})
      when 61 then Smithy::Client::EndpointRules::Endpoint.new("https://s3-control.#{parameters.region}.#{partition_result['dnsSuffix']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3", "signingRegion" => "#{parameters.region}"}]})
      when 62 then raise ArgumentError, "Region must be set"
      end
    end
  end
end
