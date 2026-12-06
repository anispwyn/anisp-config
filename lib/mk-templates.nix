lib: names:
lib.genAttrs names (name: {
  path = ../templates + "/${name}";
  description = "anisp's personal ${name} template";
})
