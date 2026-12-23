# frozen_string_literal: true

# This is generated code!

module Aws::S3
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
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4,
      5, 8, 16, 18, 19, 22, 35, 36, 6, 7, 8, 14, 9, 10, 11, 12,
      13, 14, 20, 26, 37, 38, 39, 48, 50, 51, 55, 59, 60, 61, 62, 63,
      61, 62, 64, 66, 70, 71, 73, 74, 40, 41, 42, 48, 49, 51, 60, 62,
      63, 62, 64, 66, 69, 70, 72, 49, 51, 60, 62, 63, 62, 64, 66, 68,
      70, 72, 25, 46, 57, 58, 26, 28, 34, 35, 36, 46, 57, 58, 5, 8,
      16, 18, 19, 21, 19, 21, 21, 22, 35, 36, 22, 35, 36, 46, 6, 7,
      8, 14, 21, 26, 37, 38, 39, 48, 50, 40, 41, 42, 48, 52, 65, 21,
      9, 10, 11, 12, 13, 14, 20, 21, 23, 24, 26, 37, 38, 39, 48, 50,
      51, 55, 59, 60, 61, 63, 55, 59, 60, 61, 62, 63, 63, 61, 62, 64,
      66, 70, 64, 66, 70, 71, 73, 74, 40, 41, 42, 48, 49, 51, 60, 62,
      63, 62, 64, 66, 69, 70, 72, 49, 51, 60, 62, 63, 62, 64, 66, 68,
      70, 72, 48, 52, 65, 67, 25, 21, 25, 30, 46, 46, 21, 26, 28, 34,
      35, 36, 46, 17, 20, 21, 33, 44, 45, 8, 16, 18, 19, 20, 21, 8,
      19, 20, 21, 16, 18, 19, 20, 21, 19, 20, 21, 20, 21, 30, 34, 21,
      30, 34, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 20, 26, 37,
      38, 39, 40, 41, 42, 48, 49, 51, 60, 62, 63, 62, 64, 66, 69, 70,
      72, 25, 46, 26, 28, 34, 46, 8, 8, 3, 4, 5, 8, 15, 16, 18,
      19, 22, 35, 36, 46, 6, 7, 8, 14, 26, 37, 38, 39, 40, 41, 42,
      9, 10, 11, 12, 13, 14, 15, 20, 26, 37, 38, 39, 48, 50, 40, 41,
      42, 48, 49, 51, 60, 62, 63, 62, 64, 66, 69, 70, 72, 49, 51, 60,
      62, 63, 62, 64, 66, 68, 70, 72, 48, 52, 25, 46, 15, 26, 28, 34,
      35, 36, 46, 4, 5, 8, 15, 16, 18, 19, 22, 35, 36, 46, 6, 7,
      8, 9, 10, 11, 12, 13, 14, 15, 20, 26, 37, 38, 39, 40, 41, 42,
      48, 49, 51, 60, 62, 63, 62, 64, 66, 69, 70, 72, 25, 46, 15, 26,
      28, 34, 46, 15, 8, 15, 16, 18, 19, 20, 27, 29, 31, 32, 8, 15,
      16, 18, 19, 20, 20, 22, 34, 22, 27, 27, 34, 34, 43, 47, 53, 54,
      56, 2, 3, 4, 5, 8, 16, 18, 19, 22, 35, 36, 46, 57, 58, 6,
      7, 8, 14, 26, 37, 38, 39, 40, 41, 42, 48, 9, 10, 11, 12, 13,
      14, 15, 20, 25, 46, 20, 26, 37, 38, 39, 48, 50, 40, 41, 42, 48,
      48, 52, 26, 28, 34, 35, 36, 4, 5, 8, 16, 18, 19, 22, 35, 36,
      46, 6, 7, 8, 14, 26, 37, 38, 39, 40, 41, 42, 48, 49, 26, 28,
      9, 10, 11, 12, 13, 14, 15, 20, 25, 46, 20, 26, 37, 38, 39, 48,
      50, 40, 41, 42, 48, 49, 51, 60, 62, 63, 60, 62, 63, 62, 64, 66,
      69, 70, 72, 48, 52, 25, 26, 28, 34, 35, 36, 36, 17, 20, 33, 44,
      45, 44, 45,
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
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 424, 272, 233, 85,
      15, 9, 10, 11, 12, 100_000_014, 14, 100_000_103, 271, 270, 19, 501, 20, 21, 22, 23,
      547, 77, 73, 27, 28, 100_000_086, 47, 100_000_058, 32, 33, 100_000_076, 35, 39, 37, 38, 41,
      40, 41, 42, 43, 44, 45, 46, 100_000_078, 48, 100_000_057, 185, 62, 100_000_045, 53, 56, 100_000_055,
      57, 100_000_055, 58, 59, 60, 61, 100_000_064, 100_000_045, 64, 67, 100_000_055, 68, 100_000_055, 69, 70, 100_000_047,
      72, 100_000_050, 74, 100_000_039, 76, 100_000_040, 100_000_088, 100_000_087, 82, 81, 100_000_103, 100_000_097, 84, 100_000_098, 101, 87,
      88, 91, 90, 97, 93, 98, 97, 100_000_014, 96, 100_000_103, 100_000_013, 99, 100_000_101, 100_000_110, 214, 208,
      119, 118, 106, 107, 108, 100_000_086, 112, 100_000_058, 136, 113, 100_000_057, 115, 100_000_056, 117, 100_000_069, 501,
      120, 121, 122, 123, 202, 195, 190, 127, 128, 189, 130, 131, 100_000_086, 159, 100_000_058, 135,
      141, 100_000_076, 138, 100_000_083, 140, 100_000_083, 100_000_076, 143, 148, 145, 147, 150, 153, 149, 153, 151,
      152, 100_000_082, 154, 155, 156, 157, 158, 100_000_077, 160, 100_000_057, 185, 174, 100_000_045, 165, 168, 100_000_055,
      169, 100_000_055, 170, 171, 172, 173, 100_000_063, 100_000_045, 176, 179, 100_000_055, 180, 100_000_055, 181, 182, 100_000_047,
      184, 100_000_048, 100_000_056, 187, 100_000_069, 100_000_070, 100_000_036, 191, 192, 194, 100_000_034, 100_000_033, 196, 100_000_088, 100_000_087, 201,
      200, 100_000_101, 100_000_095, 203, 204, 205, 206, 100_000_016, 100_000_018, 209, 210, 211, 212, 213, 231, 218,
      216, 217, 231, 219, 223, 221, 222, 231, 226, 225, 100_000_009, 230, 228, 229, 100_000_007, 231,
      232, 100_000_007, 100_000_002, 235, 271, 270, 238, 239, 240, 241, 242, 547, 266, 264, 246, 247,
      100_000_086, 249, 250, 100_000_057, 538, 100_000_043, 100_000_045, 255, 258, 100_000_055, 259, 100_000_055, 260, 261, 262, 263,
      100_000_062, 265, 100_000_031, 100_000_088, 100_000_087, 269, 100_000_093, 397, 407, 346, 100_000_003, 284, 276, 100_000_005, 278, 279,
      280, 100_000_014, 282, 100_000_102, 100_000_106, 405, 395, 295, 501, 289, 290, 100_000_086, 292, 293, 100_000_057, 335,
      296, 297, 298, 299, 394, 339, 100_000_005, 337, 304, 305, 100_000_086, 309, 100_000_058, 100_000_074, 310, 100_000_057,
      335, 324, 100_000_045, 315, 318, 100_000_055, 319, 100_000_055, 320, 321, 322, 323, 100_000_061, 100_000_045, 326, 329,
      100_000_055, 330, 100_000_055, 331, 332, 100_000_047, 334, 100_000_049, 100_000_056, 100_000_067, 338, 100_000_027, 100_000_005, 100_000_088, 100_000_087, 345,
      344, 100_000_102, 100_000_091, 100_000_002, 357, 349, 100_000_005, 351, 352, 353, 100_000_014, 355, 100_000_043, 100_000_104, 405, 395,
      360, 361, 362, 363, 364, 394, 389, 100_000_005, 387, 369, 370, 100_000_086, 372, 373, 100_000_057, 538,
      100_000_043, 100_000_045, 378, 381, 100_000_055, 382, 100_000_055, 383, 384, 385, 386, 100_000_060, 388, 100_000_025, 100_000_005, 100_000_088,
      100_000_087, 393, 100_000_089, 100_000_005, 396, 100_000_005, 398, 399, 400, 401, 402, 100_000_011, 100_000_011, 100_000_011, 406, 100_000_005,
      408, 409, 411, 100_000_012, 414, 413, 100_000_010, 416, 419, 418, 100_000_010, 100_000_010, 100_000_011, 100_000_011, 100_000_011, 100_000_011,
      100_000_011, 100_000_001, 478, 100_000_004, 438, 429, 430, 431, 432, 100_000_014, 434, 100_000_044, 100_000_112, 437, 100_000_113, 100_000_006,
      100_000_006, 450, 501, 443, 444, 100_000_086, 446, 447, 100_000_057, 471, 100_000_044, 451, 452, 453, 454, 547,
      473, 460, 458, 459, 100_000_037, 540, 462, 463, 100_000_086, 467, 100_000_058, 100_000_075, 468, 100_000_057, 471, 100_000_044,
      100_000_044, 100_000_068, 100_000_088, 100_000_087, 100_000_100, 477, 100_000_044, 100_000_002, 488, 481, 482, 483, 484, 100_000_014, 486, 100_000_043,
      100_000_108, 100_000_006, 100_000_006, 503, 501, 493, 494, 100_000_086, 496, 497, 100_000_057, 538, 100_000_043, 100_000_045, 100_000_088, 100_000_087,
      504, 505, 506, 507, 547, 541, 513, 511, 512, 100_000_029, 540, 515, 516, 100_000_086, 520, 100_000_058,
      100_000_073, 521, 100_000_057, 538, 100_000_043, 100_000_045, 529, 100_000_055, 100_000_055, 100_000_055, 532, 100_000_055, 533, 100_000_055, 534, 535,
      536, 537, 100_000_059, 100_000_043, 100_000_066, 100_000_024, 100_000_088, 100_000_087, 100_000_100, 546, 100_000_042, 100_000_043, 548, 549, 552, 100_000_017,
      100_000_019, 100_000_015, 100_000_015,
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
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100_000_115, 4, 5, 6, 7,
      8, 100_000_115, 13, 13, 13, 13, 100_000_042, 435, 16, 17, 18, 106, 24, 24, 24, 24,
      24, 25, 26, 78, 100_000_086, 29, 30, 31, 100_000_085, 136, 34, 100_000_084, 36, 100_000_083, 146, 100_000_046,
      100_000_083, 150, 100_000_054, 100_000_053, 100_000_052, 100_000_081, 100_000_080, 100_000_079, 100_000_057, 49, 50, 51, 52, 526, 54, 55,
      100_000_046, 57, 100_000_054, 100_000_053, 100_000_065, 100_000_052, 100_000_051, 63, 526, 65, 66, 100_000_046, 68, 100_000_054, 100_000_053, 71,
      100_000_052, 100_000_051, 100_000_042, 75, 100_000_041, 100_000_041, 78, 79, 80, 545, 100_000_115, 83, 100_000_099, 100_000_099, 86, 100_000_115,
      89, 89, 92, 95, 92, 95, 94, 95, 100_000_042, 100_000_042, 98, 100_000_042, 100, 100_000_111, 102, 103,
      104, 105, 100_000_023, 502, 100_000_086, 109, 110, 111, 100_000_085, 100_000_057, 114, 500, 116, 100_000_072, 100_000_072, 100_000_023,
      124, 124, 124, 124, 124, 125, 126, 100_000_023, 129, 129, 197, 100_000_086, 132, 133, 134, 100_000_085,
      136, 137, 100_000_084, 139, 100_000_083, 100_000_046, 142, 100_000_084, 144, 100_000_083, 146, 100_000_046, 100_000_046, 100_000_083, 150, 100_000_054,
      100_000_053, 100_000_052, 100_000_054, 100_000_053, 100_000_052, 100_000_081, 100_000_080, 100_000_079, 100_000_057, 161, 162, 163, 164, 526, 166, 167,
      100_000_046, 169, 100_000_054, 100_000_053, 100_000_065, 100_000_052, 100_000_051, 175, 526, 177, 178, 100_000_046, 180, 100_000_054, 100_000_053, 183,
      100_000_052, 100_000_051, 186, 100_000_072, 188, 100_000_071, 100_000_042, 100_000_023, 100_000_042, 193, 100_000_036, 100_000_035, 100_000_023, 197, 198, 199,
      545, 100_000_115, 100_000_096, 100_000_022, 100_000_021, 550, 550, 207, 100_000_020, 215, 220, 220, 224, 227, 401, 215,
      100_000_009, 227, 100_000_009, 220, 220, 224, 227, 100_000_012, 224, 100_000_009, 100_000_012, 227, 100_000_009, 100_000_009, 100_000_009, 415,
      100_000_008, 100_000_008, 234, 480, 236, 237, 491, 243, 243, 243, 243, 243, 244, 245, 267, 100_000_086,
      248, 518, 100_000_057, 251, 252, 253, 254, 526, 256, 257, 100_000_046, 259, 100_000_054, 100_000_053, 100_000_065, 100_000_052,
      100_000_051, 100_000_042, 100_000_032, 267, 268, 544, 100_000_094, 100_000_009, 100_000_009, 273, 274, 275, 100_000_115, 277, 281, 281,
      281, 281, 100_000_042, 283, 100_000_107, 285, 286, 287, 288, 502, 100_000_086, 291, 307, 100_000_057, 294, 500,
      300, 300, 300, 300, 300, 301, 302, 303, 341, 100_000_086, 306, 307, 308, 100_000_085, 100_000_057, 311,
      312, 313, 314, 526, 316, 317, 100_000_046, 319, 100_000_054, 100_000_053, 100_000_065, 100_000_052, 100_000_051, 325, 526, 327,
      328, 100_000_046, 330, 100_000_054, 100_000_053, 333, 100_000_052, 100_000_051, 336, 100_000_072, 100_000_042, 100_000_028, 340, 341, 342, 343,
      545, 100_000_115, 100_000_092, 347, 348, 100_000_115, 350, 354, 354, 354, 354, 100_000_042, 356, 100_000_105, 358, 359,
      491, 365, 365, 365, 365, 365, 366, 367, 368, 391, 100_000_086, 371, 518, 100_000_057, 374, 375,
      376, 377, 526, 379, 380, 100_000_046, 382, 100_000_054, 100_000_053, 100_000_065, 100_000_052, 100_000_051, 100_000_042, 100_000_026, 390, 391,
      392, 544, 100_000_090, 547, 100_000_009, 397, 410, 410, 410, 100_000_009, 100_000_012, 403, 404, 422, 100_000_009, 407,
      410, 410, 410, 100_000_009, 412, 100_000_009, 100_000_009, 415, 100_000_012, 417, 100_000_012, 419, 420, 421, 422, 423,
      100_000_012, 425, 426, 427, 428, 100_000_115, 433, 433, 433, 433, 100_000_042, 435, 436, 100_000_114, 100_000_114, 439,
      440, 441, 442, 502, 100_000_086, 445, 465, 100_000_057, 448, 449, 500, 455, 455, 455, 455, 455,
      456, 457, 461, 100_000_042, 100_000_038, 461, 474, 100_000_086, 464, 465, 466, 100_000_085, 100_000_057, 469, 470, 524,
      472, 100_000_072, 474, 475, 476, 545, 100_000_115, 479, 480, 100_000_115, 485, 485, 485, 485, 100_000_042, 487,
      100_000_109, 489, 490, 491, 492, 502, 100_000_086, 495, 518, 100_000_057, 498, 499, 500, 526, 502, 100_000_115,
      508, 508, 508, 508, 508, 509, 510, 514, 100_000_042, 100_000_030, 514, 542, 100_000_086, 517, 518, 519,
      100_000_085, 100_000_057, 522, 523, 524, 525, 526, 527, 528, 100_000_046, 530, 531, 100_000_046, 533, 100_000_054, 100_000_053,
      100_000_065, 100_000_052, 100_000_051, 539, 100_000_072, 100_000_042, 542, 543, 544, 545, 100_000_115, 100_000_115, 100_000_022, 100_000_021, 550, 551,
      100_000_020, 553, 100_000_020,
    ].freeze

    ROOT_REF = 2
    OFFSET = 553

    # Properties and headers that never change. Every endpoint that uses one shares it.
    STATIC_0 = {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3", "signingRegion" => "us-east-1"}.freeze].freeze}.freeze
    STATIC_1 = {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4a", "signingName" => "s3", "signingRegionSet" => ["*"].freeze}.freeze].freeze}.freeze

    # @param [EndpointParameters] parameters
    # @return [Smithy::Client::EndpointRules::Endpoint]
    # @raise [ArgumentError]
    def resolve(parameters)
      partition_result = nil
      access_point_suffix = nil
      region_prefix = nil
      outpost_id_ssa_2 = nil
      hardware_type = nil
      _s3e_ds = nil
      _s3e_fips = nil
      _s3e_auth = nil
      url = nil
      bucket_arn = nil
      s3express_availability_zone_id = nil
      uri_encoded_bucket = nil
      arn_type = nil
      access_point_name_ssa_1 = nil
      bucket_partition = nil
      outpost_id_ssa_1 = nil
      outpost_type = nil
      access_point_name_ssa_2 = nil

      ref = ROOT_REF
      while ref < 100_000_000
        idx = ref + OFFSET
        cond = case CONDS[idx]
               when 0 then !parameters.region.nil?
               when 1 then (parameters.accelerate == true)
               when 2 then (parameters.use_fips == true)
               when 3 then (parameters.use_dual_stack == true)
               when 4 then !parameters.endpoint.nil?
               when 5 then !parameters.bucket.nil?
               when 6 then (parameters.bucket.ascii_only? && parameters.bucket.end_with?("--x-s3"))
               when 7 then (parameters.bucket.ascii_only? && parameters.bucket.end_with?("--xa-s3"))
               when 8 then !!(partition_result = Aws::Core::EndpointRules.partition(parameters.region))
               when 9 then !!(access_point_suffix = Smithy::Client::EndpointRules.substring(parameters.bucket, 0, 7, true))
               when 10 then (access_point_suffix == "--op-s3")
               when 11 then !!(region_prefix = Smithy::Client::EndpointRules.substring(parameters.bucket, 8, 12, true))
               when 12 then !!(outpost_id_ssa_2 = Smithy::Client::EndpointRules.substring(parameters.bucket, 32, 49, true))
               when 13 then !!(hardware_type = Smithy::Client::EndpointRules.substring(parameters.bucket, 49, 50, true))
               when 14 then (parameters.force_path_style == true)
               when 15 then (partition_result["name"] == "aws-cn")
               when 16 then !!(_s3e_ds = (parameters.use_dual_stack ? ".dualstack" : ""))
               when 17 then Smithy::Client::EndpointRules.valid_host_label?(outpost_id_ssa_2, false)
               when 18 then !!(_s3e_fips = (parameters.use_fips ? "-fips" : ""))
               when 19 then !!(_s3e_auth = ((parameters.disable_s3_express_session_auth.nil? ? false : parameters.disable_s3_express_session_auth) ? "sigv4" : "sigv4-s3express"))
               when 20 then Aws::Core::EndpointRules.is_virtual_hostable_s3_bucket?(parameters.bucket, false)
               when 21 then !!(url = Smithy::Client::EndpointRules.parse_url(parameters.endpoint))
               when 22 then ((parameters.use_s3_express_control_endpoint.nil? ? false : parameters.use_s3_express_control_endpoint) == true)
               when 23 then Aws::Core::EndpointRules.is_virtual_hostable_s3_bucket?(parameters.bucket, true)
               when 24 then (url["scheme"] == "http")
               when 25 then Smithy::Client::EndpointRules.valid_host_label?(parameters.region, false)
               when 26 then !!(bucket_arn = Aws::Core::EndpointRules.parse_arn(parameters.bucket))
               when 27 then !!(s3express_availability_zone_id = Smithy::Client::EndpointRules.split(parameters.bucket, "--", 0)[-2])
               when 28 then (parameters.bucket.ascii_only? && parameters.bucket.start_with?("arn:"))
               when 29 then (parameters.bucket.ascii_only? && parameters.bucket[-18, 2] == "--")
               when 30 then (url["isIp"] == true)
               when 31 then (parameters.bucket.ascii_only? && parameters.bucket[-23, 2] == "--")
               when 32 then (parameters.bucket.ascii_only? && parameters.bucket[-29, 2] == "--")
               when 33 then (region_prefix == "beta")
               when 34 then !!(uri_encoded_bucket = Smithy::Client::EndpointRules.uri_encode(parameters.bucket))
               when 35 then Smithy::Client::EndpointRules.valid_host_label?(parameters.region, true)
               when 36 then ((parameters.use_object_lambda_endpoint.nil? ? false : parameters.use_object_lambda_endpoint) == true)
               when 37 then !!(arn_type = bucket_arn["resourceId"][0])
               when 38 then (arn_type == "")
               when 39 then (arn_type == "accesspoint")
               when 40 then !!(access_point_name_ssa_1 = bucket_arn["resourceId"][1])
               when 41 then (access_point_name_ssa_1 == "")
               when 42 then (bucket_arn["region"] == "")
               when 43 then (parameters.bucket.ascii_only? && parameters.bucket[-16, 2] == "--")
               when 44 then (hardware_type == "e")
               when 45 then (hardware_type == "o")
               when 46 then (parameters.region == "aws-global")
               when 47 then (parameters.bucket.ascii_only? && parameters.bucket[-21, 2] == "--")
               when 48 then (bucket_arn["service"] == "s3-object-lambda")
               when 49 then ((parameters.disable_access_points.nil? ? false : parameters.disable_access_points) == true)
               when 50 then (bucket_arn["service"] == "s3-outposts")
               when 51 then !!(bucket_partition = Aws::Core::EndpointRules.partition(bucket_arn["region"]))
               when 52 then Smithy::Client::EndpointRules.valid_host_label?(access_point_name_ssa_1, true)
               when 53 then (parameters.bucket.ascii_only? && parameters.bucket[-28, 2] == "--")
               when 54 then (parameters.bucket.ascii_only? && parameters.bucket[-17, 2] == "--")
               when 55 then bucket_arn["resourceId"][4]
               when 56 then (parameters.bucket.ascii_only? && parameters.bucket[-22, 2] == "--")
               when 57 then (parameters.use_global_endpoint == true)
               when 58 then (parameters.region == "us-east-1")
               when 59 then !!(outpost_id_ssa_1 = bucket_arn["resourceId"][1])
               when 60 then ((parameters.use_arn_region.nil? ? true : parameters.use_arn_region) == true)
               when 61 then Smithy::Client::EndpointRules.valid_host_label?(outpost_id_ssa_1, false)
               when 62 then !!(outpost_type = bucket_arn["resourceId"][2])
               when 63 then (parameters.region == bucket_arn["region"])
               when 64 then (bucket_partition["name"] == partition_result["name"])
               when 65 then (parameters.disable_multi_region_access_points == true)
               when 66 then Smithy::Client::EndpointRules.valid_host_label?(bucket_arn["region"], true)
               when 67 then (bucket_arn["partition"] == partition_result["name"])
               when 68 then (bucket_arn["accountId"] == "")
               when 69 then (bucket_arn["service"] == "s3")
               when 70 then Smithy::Client::EndpointRules.valid_host_label?(bucket_arn["accountId"], false)
               when 71 then !!(access_point_name_ssa_2 = bucket_arn["resourceId"][3])
               when 72 then Smithy::Client::EndpointRules.valid_host_label?(access_point_name_ssa_1, false)
               when 73 then (outpost_type == "accesspoint")
               when 74 then Smithy::Client::EndpointRules.valid_host_label?(access_point_name_ssa_2, false)
               end
        ref = cond ? HIGHS[idx] : LOWS[idx]
      end

      case ref - 100_000_000
      when 0 then raise ArgumentError, "No endpoint rule matched"
      when 1 then raise ArgumentError, "Accelerate cannot be used with FIPS"
      when 2 then raise ArgumentError, "Cannot set dual-stack in combination with a custom endpoint."
      when 3 then raise ArgumentError, "A custom endpoint cannot be combined with FIPS"
      when 4 then raise ArgumentError, "A custom endpoint cannot be combined with S3 Accelerate"
      when 5 then raise ArgumentError, "Partition does not support FIPS"
      when 6 then raise ArgumentError, "S3Express does not support S3 Accelerate."
      when 7 then Smithy::Client::EndpointRules::Endpoint.new("#{url['scheme']}://#{url['authority']}/#{uri_encoded_bucket}#{url['path']}", {"backend" => "S3Express", "authSchemes" => [{"disableDoubleEncoding" => true, "name" => "#{_s3e_auth}", "signingName" => "s3express", "signingRegion" => "#{parameters.region}"}]})
      when 8 then Smithy::Client::EndpointRules::Endpoint.new("#{url['scheme']}://#{parameters.bucket}.#{url['authority']}#{url['path']}", {"backend" => "S3Express", "authSchemes" => [{"disableDoubleEncoding" => true, "name" => "#{_s3e_auth}", "signingName" => "s3express", "signingRegion" => "#{parameters.region}"}]})
      when 9 then raise ArgumentError, "S3Express bucket name is not a valid virtual hostable name."
      when 10 then Smithy::Client::EndpointRules::Endpoint.new("https://s3express-control#{_s3e_fips}#{_s3e_ds}.#{parameters.region}.#{partition_result['dnsSuffix']}/#{uri_encoded_bucket}", {"backend" => "S3Express", "authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3express", "signingRegion" => "#{parameters.region}"}]})
      when 11 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.bucket}.s3express#{_s3e_fips}-#{s3express_availability_zone_id}#{_s3e_ds}.#{parameters.region}.#{partition_result['dnsSuffix']}", {"backend" => "S3Express", "authSchemes" => [{"disableDoubleEncoding" => true, "name" => "#{_s3e_auth}", "signingName" => "s3express", "signingRegion" => "#{parameters.region}"}]})
      when 12 then raise ArgumentError, "Unrecognized S3Express bucket name format."
      when 13 then Smithy::Client::EndpointRules::Endpoint.new("#{url['scheme']}://#{url['authority']}#{url['path']}", {"backend" => "S3Express", "authSchemes" => [{"disableDoubleEncoding" => true, "name" => "#{_s3e_auth}", "signingName" => "s3express", "signingRegion" => "#{parameters.region}"}]})
      when 14 then Smithy::Client::EndpointRules::Endpoint.new("https://s3express-control#{_s3e_fips}#{_s3e_ds}.#{parameters.region}.#{partition_result['dnsSuffix']}", {"backend" => "S3Express", "authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3express", "signingRegion" => "#{parameters.region}"}]})
      when 15 then raise ArgumentError, "Expected a endpoint to be specified but no endpoint was found"
      when 16 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.bucket}.ec2.#{url['authority']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4a", "signingName" => "s3-outposts", "signingRegionSet" => ["*"]}, {"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3-outposts", "signingRegion" => "#{parameters.region}"}]})
      when 17 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.bucket}.ec2.s3-outposts.#{parameters.region}.#{partition_result['dnsSuffix']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4a", "signingName" => "s3-outposts", "signingRegionSet" => ["*"]}, {"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3-outposts", "signingRegion" => "#{parameters.region}"}]})
      when 18 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.bucket}.op-#{outpost_id_ssa_2}.#{url['authority']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4a", "signingName" => "s3-outposts", "signingRegionSet" => ["*"]}, {"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3-outposts", "signingRegion" => "#{parameters.region}"}]})
      when 19 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.bucket}.op-#{outpost_id_ssa_2}.s3-outposts.#{parameters.region}.#{partition_result['dnsSuffix']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4a", "signingName" => "s3-outposts", "signingRegionSet" => ["*"]}, {"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3-outposts", "signingRegion" => "#{parameters.region}"}]})
      when 20 then raise ArgumentError, "Unrecognized hardware type: \"Expected hardware type o or e but got #{hardware_type}\""
      when 21 then raise ArgumentError, "Invalid Outposts Bucket alias - it must be a valid bucket name."
      when 22 then raise ArgumentError, "Invalid ARN: The outpost Id must only contain a-z, A-Z, 0-9 and `-`."
      when 23 then raise ArgumentError, "Custom endpoint `#{parameters.endpoint}` was not a valid URI"
      when 24 then raise ArgumentError, "S3 Accelerate cannot be used in this region"
      when 25 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.bucket}.s3-fips.dualstack.us-east-1.#{partition_result['dnsSuffix']}", STATIC_0)
      when 26 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.bucket}.s3-fips.dualstack.#{parameters.region}.#{partition_result['dnsSuffix']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3", "signingRegion" => "#{parameters.region}"}]})
      when 27 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.bucket}.s3-fips.us-east-1.#{partition_result['dnsSuffix']}", STATIC_0)
      when 28 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.bucket}.s3-fips.#{parameters.region}.#{partition_result['dnsSuffix']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3", "signingRegion" => "#{parameters.region}"}]})
      when 29 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.bucket}.s3-accelerate.dualstack.us-east-1.#{partition_result['dnsSuffix']}", STATIC_0)
      when 30 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.bucket}.s3-accelerate.dualstack.#{partition_result['dnsSuffix']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3", "signingRegion" => "#{parameters.region}"}]})
      when 31 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.bucket}.s3.dualstack.us-east-1.#{partition_result['dnsSuffix']}", STATIC_0)
      when 32 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.bucket}.s3.dualstack.#{parameters.region}.#{partition_result['dnsSuffix']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3", "signingRegion" => "#{parameters.region}"}]})
      when 33 then Smithy::Client::EndpointRules::Endpoint.new("#{url['scheme']}://#{url['authority']}#{url['normalizedPath']}#{parameters.bucket}", STATIC_0)
      when 34 then Smithy::Client::EndpointRules::Endpoint.new("#{url['scheme']}://#{parameters.bucket}.#{url['authority']}#{url['path']}", STATIC_0)
      when 35 then Smithy::Client::EndpointRules::Endpoint.new("#{url['scheme']}://#{url['authority']}#{url['normalizedPath']}#{parameters.bucket}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3", "signingRegion" => "#{parameters.region}"}]})
      when 36 then Smithy::Client::EndpointRules::Endpoint.new("#{url['scheme']}://#{parameters.bucket}.#{url['authority']}#{url['path']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3", "signingRegion" => "#{parameters.region}"}]})
      when 37 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.bucket}.s3-accelerate.#{partition_result['dnsSuffix']}", STATIC_0)
      when 38 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.bucket}.s3-accelerate.#{partition_result['dnsSuffix']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3", "signingRegion" => "#{parameters.region}"}]})
      when 39 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.bucket}.s3.#{partition_result['dnsSuffix']}", STATIC_0)
      when 40 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.bucket}.s3.#{partition_result['dnsSuffix']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3", "signingRegion" => "#{parameters.region}"}]})
      when 41 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.bucket}.s3.#{parameters.region}.#{partition_result['dnsSuffix']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3", "signingRegion" => "#{parameters.region}"}]})
      when 42 then raise ArgumentError, "Invalid region: region was not a valid DNS name."
      when 43 then raise ArgumentError, "S3 Object Lambda does not support Dual-stack"
      when 44 then raise ArgumentError, "S3 Object Lambda does not support S3 Accelerate"
      when 45 then raise ArgumentError, "Access points are not supported for this operation"
      when 46 then raise ArgumentError, "Invalid configuration: region from ARN `#{bucket_arn['region']}` does not match client region `#{parameters.region}` and UseArnRegion is `false`"
      when 47 then raise ArgumentError, "Invalid ARN: Missing account id"
      when 48 then Smithy::Client::EndpointRules::Endpoint.new("#{url['scheme']}://#{access_point_name_ssa_1}-#{bucket_arn['accountId']}.#{url['authority']}#{url['path']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3-object-lambda", "signingRegion" => "#{bucket_arn['region']}"}]})
      when 49 then Smithy::Client::EndpointRules::Endpoint.new("https://#{access_point_name_ssa_1}-#{bucket_arn['accountId']}.s3-object-lambda-fips.#{bucket_arn['region']}.#{bucket_partition['dnsSuffix']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3-object-lambda", "signingRegion" => "#{bucket_arn['region']}"}]})
      when 50 then Smithy::Client::EndpointRules::Endpoint.new("https://#{access_point_name_ssa_1}-#{bucket_arn['accountId']}.s3-object-lambda.#{bucket_arn['region']}.#{bucket_partition['dnsSuffix']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3-object-lambda", "signingRegion" => "#{bucket_arn['region']}"}]})
      when 51 then raise ArgumentError, "Invalid ARN: The access point name may only contain a-z, A-Z, 0-9 and `-`. Found: `#{access_point_name_ssa_1}`"
      when 52 then raise ArgumentError, "Invalid ARN: The account id may only contain a-z, A-Z, 0-9 and `-`. Found: `#{bucket_arn['accountId']}`"
      when 53 then raise ArgumentError, "Invalid region in ARN: `#{bucket_arn['region']}` (invalid DNS name)"
      when 54 then raise ArgumentError, "Client was configured for partition `#{partition_result['name']}` but ARN (`#{parameters.bucket}`) has `#{bucket_partition['name']}`"
      when 55 then raise ArgumentError, "Invalid ARN: The ARN may only contain a single resource component after `accesspoint`."
      when 56 then raise ArgumentError, "Invalid ARN: bucket ARN is missing a region"
      when 57 then raise ArgumentError, "Invalid ARN: Expected a resource of the format `accesspoint:<accesspoint name>` but no name was provided"
      when 58 then raise ArgumentError, "Invalid ARN: Object Lambda ARNs only support `accesspoint` arn types, but found: `#{arn_type}`"
      when 59 then raise ArgumentError, "Access Points do not support S3 Accelerate"
      when 60 then Smithy::Client::EndpointRules::Endpoint.new("https://#{access_point_name_ssa_1}-#{bucket_arn['accountId']}.s3-accesspoint-fips.dualstack.#{bucket_arn['region']}.#{bucket_partition['dnsSuffix']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3", "signingRegion" => "#{bucket_arn['region']}"}]})
      when 61 then Smithy::Client::EndpointRules::Endpoint.new("https://#{access_point_name_ssa_1}-#{bucket_arn['accountId']}.s3-accesspoint-fips.#{bucket_arn['region']}.#{bucket_partition['dnsSuffix']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3", "signingRegion" => "#{bucket_arn['region']}"}]})
      when 62 then Smithy::Client::EndpointRules::Endpoint.new("https://#{access_point_name_ssa_1}-#{bucket_arn['accountId']}.s3-accesspoint.dualstack.#{bucket_arn['region']}.#{bucket_partition['dnsSuffix']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3", "signingRegion" => "#{bucket_arn['region']}"}]})
      when 63 then Smithy::Client::EndpointRules::Endpoint.new("#{url['scheme']}://#{access_point_name_ssa_1}-#{bucket_arn['accountId']}.#{url['authority']}#{url['path']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3", "signingRegion" => "#{bucket_arn['region']}"}]})
      when 64 then Smithy::Client::EndpointRules::Endpoint.new("https://#{access_point_name_ssa_1}-#{bucket_arn['accountId']}.s3-accesspoint.#{bucket_arn['region']}.#{bucket_partition['dnsSuffix']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3", "signingRegion" => "#{bucket_arn['region']}"}]})
      when 65 then raise ArgumentError, "Invalid ARN: The ARN was not for the S3 service, found: #{bucket_arn['service']}"
      when 66 then raise ArgumentError, "S3 MRAP does not support dual-stack"
      when 67 then raise ArgumentError, "S3 MRAP does not support FIPS"
      when 68 then raise ArgumentError, "S3 MRAP does not support S3 Accelerate"
      when 69 then raise ArgumentError, "Invalid configuration: Multi-Region Access Point ARNs are disabled."
      when 70 then Smithy::Client::EndpointRules::Endpoint.new("https://#{access_point_name_ssa_1}.accesspoint.s3-global.#{partition_result['dnsSuffix']}", STATIC_1)
      when 71 then raise ArgumentError, "Client was configured for partition `#{partition_result['name']}` but bucket referred to partition `#{bucket_arn['partition']}`"
      when 72 then raise ArgumentError, "Invalid Access Point Name"
      when 73 then raise ArgumentError, "S3 Outposts does not support Dual-stack"
      when 74 then raise ArgumentError, "S3 Outposts does not support FIPS"
      when 75 then raise ArgumentError, "S3 Outposts does not support S3 Accelerate"
      when 76 then raise ArgumentError, "Invalid Arn: Outpost Access Point ARN contains sub resources"
      when 77 then Smithy::Client::EndpointRules::Endpoint.new("https://#{access_point_name_ssa_2}-#{bucket_arn['accountId']}.#{outpost_id_ssa_1}.#{url['authority']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4a", "signingName" => "s3-outposts", "signingRegionSet" => ["*"]}, {"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3-outposts", "signingRegion" => "#{bucket_arn['region']}"}]})
      when 78 then Smithy::Client::EndpointRules::Endpoint.new("https://#{access_point_name_ssa_2}-#{bucket_arn['accountId']}.#{outpost_id_ssa_1}.s3-outposts.#{bucket_arn['region']}.#{bucket_partition['dnsSuffix']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4a", "signingName" => "s3-outposts", "signingRegionSet" => ["*"]}, {"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3-outposts", "signingRegion" => "#{bucket_arn['region']}"}]})
      when 79 then raise ArgumentError, "Invalid ARN: The access point name may only contain a-z, A-Z, 0-9 and `-`. Found: `#{access_point_name_ssa_2}`"
      when 80 then raise ArgumentError, "Expected an outpost type `accesspoint`, found #{outpost_type}"
      when 81 then raise ArgumentError, "Invalid ARN: expected an access point name"
      when 82 then raise ArgumentError, "Invalid ARN: Expected a 4-component resource"
      when 83 then raise ArgumentError, "Invalid ARN: The outpost Id may only contain a-z, A-Z, 0-9 and `-`. Found: `#{outpost_id_ssa_1}`"
      when 84 then raise ArgumentError, "Invalid ARN: The Outpost Id was not set"
      when 85 then raise ArgumentError, "Invalid ARN: Unrecognized format: #{parameters.bucket} (type: #{arn_type})"
      when 86 then raise ArgumentError, "Invalid ARN: No ARN type specified"
      when 87 then raise ArgumentError, "Invalid ARN: `#{parameters.bucket}` was not a valid ARN"
      when 88 then raise ArgumentError, "Path-style addressing cannot be used with ARN buckets"
      when 89 then Smithy::Client::EndpointRules::Endpoint.new("https://s3-fips.dualstack.us-east-1.#{partition_result['dnsSuffix']}/#{uri_encoded_bucket}", STATIC_0)
      when 90 then Smithy::Client::EndpointRules::Endpoint.new("https://s3-fips.dualstack.#{parameters.region}.#{partition_result['dnsSuffix']}/#{uri_encoded_bucket}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3", "signingRegion" => "#{parameters.region}"}]})
      when 91 then Smithy::Client::EndpointRules::Endpoint.new("https://s3-fips.us-east-1.#{partition_result['dnsSuffix']}/#{uri_encoded_bucket}", STATIC_0)
      when 92 then Smithy::Client::EndpointRules::Endpoint.new("https://s3-fips.#{parameters.region}.#{partition_result['dnsSuffix']}/#{uri_encoded_bucket}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3", "signingRegion" => "#{parameters.region}"}]})
      when 93 then Smithy::Client::EndpointRules::Endpoint.new("https://s3.dualstack.us-east-1.#{partition_result['dnsSuffix']}/#{uri_encoded_bucket}", STATIC_0)
      when 94 then Smithy::Client::EndpointRules::Endpoint.new("https://s3.dualstack.#{parameters.region}.#{partition_result['dnsSuffix']}/#{uri_encoded_bucket}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3", "signingRegion" => "#{parameters.region}"}]})
      when 95 then Smithy::Client::EndpointRules::Endpoint.new("#{url['scheme']}://#{url['authority']}#{url['normalizedPath']}#{uri_encoded_bucket}", STATIC_0)
      when 96 then Smithy::Client::EndpointRules::Endpoint.new("#{url['scheme']}://#{url['authority']}#{url['normalizedPath']}#{uri_encoded_bucket}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3", "signingRegion" => "#{parameters.region}"}]})
      when 97 then Smithy::Client::EndpointRules::Endpoint.new("https://s3.#{partition_result['dnsSuffix']}/#{uri_encoded_bucket}", STATIC_0)
      when 98 then Smithy::Client::EndpointRules::Endpoint.new("https://s3.#{partition_result['dnsSuffix']}/#{uri_encoded_bucket}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3", "signingRegion" => "#{parameters.region}"}]})
      when 99 then Smithy::Client::EndpointRules::Endpoint.new("https://s3.#{parameters.region}.#{partition_result['dnsSuffix']}/#{uri_encoded_bucket}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3", "signingRegion" => "#{parameters.region}"}]})
      when 100 then raise ArgumentError, "Path-style addressing cannot be used with S3 Accelerate"
      when 101 then Smithy::Client::EndpointRules::Endpoint.new("#{url['scheme']}://#{url['authority']}#{url['path']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3-object-lambda", "signingRegion" => "#{parameters.region}"}]})
      when 102 then Smithy::Client::EndpointRules::Endpoint.new("https://s3-object-lambda-fips.#{parameters.region}.#{partition_result['dnsSuffix']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3-object-lambda", "signingRegion" => "#{parameters.region}"}]})
      when 103 then Smithy::Client::EndpointRules::Endpoint.new("https://s3-object-lambda.#{parameters.region}.#{partition_result['dnsSuffix']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3-object-lambda", "signingRegion" => "#{parameters.region}"}]})
      when 104 then Smithy::Client::EndpointRules::Endpoint.new("https://s3-fips.dualstack.us-east-1.#{partition_result['dnsSuffix']}", STATIC_0)
      when 105 then Smithy::Client::EndpointRules::Endpoint.new("https://s3-fips.dualstack.#{parameters.region}.#{partition_result['dnsSuffix']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3", "signingRegion" => "#{parameters.region}"}]})
      when 106 then Smithy::Client::EndpointRules::Endpoint.new("https://s3-fips.us-east-1.#{partition_result['dnsSuffix']}", STATIC_0)
      when 107 then Smithy::Client::EndpointRules::Endpoint.new("https://s3-fips.#{parameters.region}.#{partition_result['dnsSuffix']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3", "signingRegion" => "#{parameters.region}"}]})
      when 108 then Smithy::Client::EndpointRules::Endpoint.new("https://s3.dualstack.us-east-1.#{partition_result['dnsSuffix']}", STATIC_0)
      when 109 then Smithy::Client::EndpointRules::Endpoint.new("https://s3.dualstack.#{parameters.region}.#{partition_result['dnsSuffix']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3", "signingRegion" => "#{parameters.region}"}]})
      when 110 then Smithy::Client::EndpointRules::Endpoint.new("#{url['scheme']}://#{url['authority']}#{url['path']}", STATIC_0)
      when 111 then Smithy::Client::EndpointRules::Endpoint.new("#{url['scheme']}://#{url['authority']}#{url['path']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3", "signingRegion" => "#{parameters.region}"}]})
      when 112 then Smithy::Client::EndpointRules::Endpoint.new("https://s3.#{partition_result['dnsSuffix']}", STATIC_0)
      when 113 then Smithy::Client::EndpointRules::Endpoint.new("https://s3.#{partition_result['dnsSuffix']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3", "signingRegion" => "#{parameters.region}"}]})
      when 114 then Smithy::Client::EndpointRules::Endpoint.new("https://s3.#{parameters.region}.#{partition_result['dnsSuffix']}", {"authSchemes" => [{"disableDoubleEncoding" => true, "name" => "sigv4", "signingName" => "s3", "signingRegion" => "#{parameters.region}"}]})
      when 115 then raise ArgumentError, "A region must be set when sending requests to S3."
      end
    end
  end
end
