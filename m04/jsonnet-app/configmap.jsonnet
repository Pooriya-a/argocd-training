// Argo CD renders any *.jsonnet file in the path with the built-in Jsonnet tool.
local env = std.extVar('env');   // set in the Application: spec.source.directory.jsonnet.extVars
{
  apiVersion: 'v1',
  kind: 'ConfigMap',
  metadata: { name: 'settings-' + env },
  data: {
    environment: env,
    replicas: std.toString(if env == 'prod' then 3 else 1),
    generatedBy: 'jsonnet',
  },
}
