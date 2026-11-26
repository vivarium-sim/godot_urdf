class_name URDFMaterial

static func parse_material_color(
		parser: XMLParser,
		name: String,
		fallback = Color.TRANSPARENT) -> Variant:
	var material_color = fallback
	if parser.is_empty():
		push_warning("No color set, for '%s' using fallback!" % name)
		return material_color

	while parser.read() == OK:
		var node_type = parser.get_node_type()
		if node_type == XMLParser.NODE_TEXT: continue
		if node_type == XMLParser.NODE_ELEMENT and \
				parser.get_node_name() == "color":
			material_color = XMLHelper.attr_to_color(
				parser, "rgba", fallback)
		elif node_type == XMLParser.NODE_ELEMENT_END:
			if parser.get_node_name() == "material":
				return material_color
	return material_color
