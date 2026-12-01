local colors = {
    <* for name, value in colors *>
    {{name}} = "rgb({{value.default.hex_stripped}})",
    {{name}}_rgba = "rgba({{value.default.hex_stripped}}ff)",
    <* endfor *>
}

return colors
