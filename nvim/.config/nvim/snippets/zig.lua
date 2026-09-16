return {
  s(
    "jsonParse",
    fmta(
      [[
      pub fn jsonParse(
          allocator: std.mem.Allocator,
          source: anytype,
          options: std.json.ParseOptions,
      ) std.json.ParseError(@TypeOf(source.*))!@This() {
          <>
      }
      ]],
      { i(0) }
    )
  ),
  s(
    "jsonParseFromValue",
    fmta(
      [[
      pub fn jsonParseFromValue(
          allocator: std.mem.Allocator,
          value: std.json.Value,
          options: std.json.ParseOptions,
      ) std.json.ParseFromValueError!@This() {
          <>
      }
      ]],
      { i(0) }
    )
  ),
}
