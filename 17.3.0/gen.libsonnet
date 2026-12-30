{
  auth: {
    // Object containing <user>:<passwords> key-value pairs for each user that will have access via basic authentication
    withBasicAuthUsers(basicAuthUsers): { auth+: { basicAuthUsers: basicAuthUsers } },
    // Object containing <user>:<passwords> key-value pairs for each user that will have access via basic authentication
    //
    // **Note:** This function merges passed data with existing values
    withBasicAuthUsersMixin(basicAuthUsers): { auth+: { basicAuthUsers+: basicAuthUsers } },
  },
  bucketweb: {
    autoscaling: {
      // HPA Behavior
      withBehavior(behavior): { bucketweb+: { autoscaling+: { behavior: behavior } } },
      // HPA Behavior
      //
      // **Note:** This function merges passed data with existing values
      withBehaviorMixin(behavior): { bucketweb+: { autoscaling+: { behavior+: behavior } } },
      // Enable autoscaling for Thanos Bucket Web
      //
      // Default: `false`
      withEnabled(enabled): { bucketweb+: { autoscaling+: { enabled: enabled } } },
      // Maximum number of Thanos Bucket Web replicas
      //
      // Default: `""`
      withMaxReplicas(maxReplicas): { bucketweb+: { autoscaling+: { maxReplicas: maxReplicas } } },
      // Minimum number of Thanos Bucket Web replicas
      //
      // Default: `""`
      withMinReplicas(minReplicas): { bucketweb+: { autoscaling+: { minReplicas: minReplicas } } },
      // Target CPU utilization percentage
      //
      // Default: `""`
      withTargetCPU(targetCPU): { bucketweb+: { autoscaling+: { targetCPU: targetCPU } } },
      // Target Memory utilization percentage
      //
      // Default: `""`
      withTargetMemory(targetMemory): { bucketweb+: { autoscaling+: { targetMemory: targetMemory } } },
    },
    containerPorts: {
      // HTTP container port
      //
      // Default: `8080`
      withHttp(http): { bucketweb+: { containerPorts+: { http: http } } },
    },
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { bucketweb+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        // List of capabilities to be dropped
        withDrop(drop): { bucketweb+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // List of capabilities to be dropped
        //
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { bucketweb+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      seccompProfile: {
        // Set container's Security Context seccomp profile
        //
        // Default: `"RuntimeDefault"`
        withType(type): { bucketweb+: { containerSecurityContext+: { seccompProfile+: { type: type } } } },
      },
      // Set container's Security Context allowPrivilegeEscalation
      //
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { bucketweb+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { bucketweb+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { bucketweb+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Enabled containers' Security Context
      //
      // Default: `true`
      withEnabled(enabled): { bucketweb+: { containerSecurityContext+: { enabled: enabled } } },
      // Set container's Security Context privileged
      //
      // Default: `false`
      withPrivileged(privileged): { bucketweb+: { containerSecurityContext+: { privileged: privileged } } },
      // Set container's Security Context readOnlyRootFilesystem
      //
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { bucketweb+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      // Set containers' Security Context runAsGroup
      //
      // Default: `1001`
      withRunAsGroup(runAsGroup): { bucketweb+: { containerSecurityContext+: { runAsGroup: runAsGroup } } },
      // Set container's Security Context runAsNonRoot
      //
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { bucketweb+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } },
      // Set containers' Security Context runAsUser
      //
      // Default: `1001`
      withRunAsUser(runAsUser): { bucketweb+: { containerSecurityContext+: { runAsUser: runAsUser } } },
      // [object,nullable] Set SELinux options in container
      withSeLinuxOptions(seLinuxOptions): { bucketweb+: { containerSecurityContext+: { seLinuxOptions: seLinuxOptions } } },
      // [object,nullable] Set SELinux options in container
      //
      // **Note:** This function merges passed data with existing values
      withSeLinuxOptionsMixin(seLinuxOptions): { bucketweb+: { containerSecurityContext+: { seLinuxOptions+: seLinuxOptions } } },
      withSeccompProfile(seccompProfile): { bucketweb+: { containerSecurityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { bucketweb+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } },
    },
    ingress: {
      // Transforms each element using the function f.
      mapExtraHosts(f): { bucketweb+: { ingress+: { extraHosts: std.map(f, super.extraHosts) } } },
      // Transforms each element using the function f.
      mapExtraRules(f): { bucketweb+: { ingress+: { extraRules: std.map(f, super.extraRules) } } },
      // Transforms each element using the function f.
      mapExtraTls(f): { bucketweb+: { ingress+: { extraTls: std.map(f, super.extraTls) } } },
      // Transforms each element using the function f.
      mapSecrets(f): { bucketweb+: { ingress+: { secrets: std.map(f, super.secrets) } } },
      // Additional annotations for the Ingress resource. To enable certificate autogeneration, place here your cert-manager annotations.
      withAnnotations(annotations): { bucketweb+: { ingress+: { annotations: annotations } } },
      // Additional annotations for the Ingress resource. To enable certificate autogeneration, place here your cert-manager annotations.
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { bucketweb+: { ingress+: { annotations+: annotations } } },
      // Force Ingress API version (automatically detected if not set)
      //
      // Default: `""`
      withApiVersion(apiVersion): { bucketweb+: { ingress+: { apiVersion: apiVersion } } },
      // Enable ingress controller resource
      //
      // Default: `false`
      withEnabled(enabled): { bucketweb+: { ingress+: { enabled: enabled } } },
      // The list of additional hostnames to be covered with this ingress record.
      withExtraHosts(extraHosts): { bucketweb+: { ingress+: { extraHosts: if std.isArray(v=extraHosts) then extraHosts else [extraHosts] } } },
      // The list of additional hostnames to be covered with this ingress record.
      //
      // **Note:** This function appends passed data to existing values
      withExtraHostsMixin(extraHosts): { bucketweb+: { ingress+: { extraHosts+: if std.isArray(v=extraHosts) then extraHosts else [extraHosts] } } },
      // Additional rules to be covered with this ingress record
      withExtraRules(extraRules): { bucketweb+: { ingress+: { extraRules: if std.isArray(v=extraRules) then extraRules else [extraRules] } } },
      // Additional rules to be covered with this ingress record
      //
      // **Note:** This function appends passed data to existing values
      withExtraRulesMixin(extraRules): { bucketweb+: { ingress+: { extraRules+: if std.isArray(v=extraRules) then extraRules else [extraRules] } } },
      // The tls configuration for additional hostnames to be covered with this ingress record.
      withExtraTls(extraTls): { bucketweb+: { ingress+: { extraTls: if std.isArray(v=extraTls) then extraTls else [extraTls] } } },
      // The tls configuration for additional hostnames to be covered with this ingress record.
      //
      // **Note:** This function appends passed data to existing values
      withExtraTlsMixin(extraTls): { bucketweb+: { ingress+: { extraTls+: if std.isArray(v=extraTls) then extraTls else [extraTls] } } },
      // Default host for the ingress resource
      //
      // Default: `"thanos-bucketweb.local"`
      withHostname(hostname): { bucketweb+: { ingress+: { hostname: hostname } } },
      // IngressClass that will be be used to implement the Ingress (Kubernetes 1.18+)
      //
      // Default: `""`
      withIngressClassName(ingressClassName): { bucketweb+: { ingress+: { ingressClassName: ingressClassName } } },
      // Additional label for the Ingress resource.
      withLabels(labels): { bucketweb+: { ingress+: { labels: labels } } },
      // Additional label for the Ingress resource.
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { bucketweb+: { ingress+: { labels+: labels } } },
      // Ingress path
      //
      // Default: `"/"`
      withPath(path): { bucketweb+: { ingress+: { path: path } } },
      // Ingress path type
      //
      // Default: `"ImplementationSpecific"`
      withPathType(pathType): { bucketweb+: { ingress+: { pathType: pathType } } },
      // If you're providing your own certificates, please use this to add the certificates as secrets
      withSecrets(secrets): { bucketweb+: { ingress+: { secrets: if std.isArray(v=secrets) then secrets else [secrets] } } },
      // If you're providing your own certificates, please use this to add the certificates as secrets
      //
      // **Note:** This function appends passed data to existing values
      withSecretsMixin(secrets): { bucketweb+: { ingress+: { secrets+: if std.isArray(v=secrets) then secrets else [secrets] } } },
      // Create a TLS secret for this ingress record using self-signed certificates generated by Helm
      //
      // Default: `false`
      withSelfSigned(selfSigned): { bucketweb+: { ingress+: { selfSigned: selfSigned } } },
      // Enable TLS configuration for the hostname defined at `bucketweb.ingress.hostname` parameter
      //
      // Default: `false`
      withTls(tls): { bucketweb+: { ingress+: { tls: tls } } },
    },
    livenessProbe: {
      // Enable livenessProbe on Thanos Bucket Web containers
      //
      // Default: `true`
      withEnabled(enabled): { bucketweb+: { livenessProbe+: { enabled: enabled } } },
      // Failure threshold for livenessProbe
      //
      // Default: `6`
      withFailureThreshold(failureThreshold): { bucketweb+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for livenessProbe
      //
      // Default: `30`
      withInitialDelaySeconds(initialDelaySeconds): { bucketweb+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for livenessProbe
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { bucketweb+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for livenessProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { bucketweb+: { livenessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for livenessProbe
      //
      // Default: `30`
      withTimeoutSeconds(timeoutSeconds): { bucketweb+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Transforms each element using the function f.
    mapArgs(f): { bucketweb+: { args: std.map(f, super.args) } },
    // Transforms each element using the function f.
    mapCommand(f): { bucketweb+: { command: std.map(f, super.command) } },
    // Transforms each element using the function f.
    mapExtraEnvVars(f): { bucketweb+: { extraEnvVars: std.map(f, super.extraEnvVars) } },
    // Transforms each element using the function f.
    mapExtraFlags(f): { bucketweb+: { extraFlags: std.map(f, super.extraFlags) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { bucketweb+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { bucketweb+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapHostAliases(f): { bucketweb+: { hostAliases: std.map(f, super.hostAliases) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { bucketweb+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapSidecars(f): { bucketweb+: { sidecars: std.map(f, super.sidecars) } },
    // Transforms each element using the function f.
    mapTolerations(f): { bucketweb+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { bucketweb+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    networkPolicy: {
      // Transforms each element using the function f.
      mapExtraEgress(f): { bucketweb+: { networkPolicy+: { extraEgress: std.map(f, super.extraEgress) } } },
      // Transforms each element using the function f.
      mapExtraIngress(f): { bucketweb+: { networkPolicy+: { extraIngress: std.map(f, super.extraIngress) } } },
      // Don't require client label for connections
      //
      // Default: `true`
      withAllowExternal(allowExternal): { bucketweb+: { networkPolicy+: { allowExternal: allowExternal } } },
      // Allow the pod to access any range of port and all destinations.
      //
      // Default: `true`
      withAllowExternalEgress(allowExternalEgress): { bucketweb+: { networkPolicy+: { allowExternalEgress: allowExternalEgress } } },
      // Specifies whether a NetworkPolicy should be created
      //
      // Default: `true`
      withEnabled(enabled): { bucketweb+: { networkPolicy+: { enabled: enabled } } },
      // [array] Add extra ingress rules to the NetworkPolicy
      withExtraEgress(extraEgress): { bucketweb+: { networkPolicy+: { extraEgress: if std.isArray(v=extraEgress) then extraEgress else [extraEgress] } } },
      // [array] Add extra ingress rules to the NetworkPolicy
      //
      // **Note:** This function appends passed data to existing values
      withExtraEgressMixin(extraEgress): { bucketweb+: { networkPolicy+: { extraEgress+: if std.isArray(v=extraEgress) then extraEgress else [extraEgress] } } },
      // [array] Add extra ingress rules to the NetworkPolicy
      withExtraIngress(extraIngress): { bucketweb+: { networkPolicy+: { extraIngress: if std.isArray(v=extraIngress) then extraIngress else [extraIngress] } } },
      // [array] Add extra ingress rules to the NetworkPolicy
      //
      // **Note:** This function appends passed data to existing values
      withExtraIngressMixin(extraIngress): { bucketweb+: { networkPolicy+: { extraIngress+: if std.isArray(v=extraIngress) then extraIngress else [extraIngress] } } },
      // [object] Labels to match to allow traffic from other namespaces
      withIngressNSMatchLabels(ingressNSMatchLabels): { bucketweb+: { networkPolicy+: { ingressNSMatchLabels: ingressNSMatchLabels } } },
      // [object] Labels to match to allow traffic from other namespaces
      //
      // **Note:** This function merges passed data with existing values
      withIngressNSMatchLabelsMixin(ingressNSMatchLabels): { bucketweb+: { networkPolicy+: { ingressNSMatchLabels+: ingressNSMatchLabels } } },
      // [object] Pod labels to match to allow traffic from other namespaces
      withIngressNSPodMatchLabels(ingressNSPodMatchLabels): { bucketweb+: { networkPolicy+: { ingressNSPodMatchLabels: ingressNSPodMatchLabels } } },
      // [object] Pod labels to match to allow traffic from other namespaces
      //
      // **Note:** This function merges passed data with existing values
      withIngressNSPodMatchLabelsMixin(ingressNSPodMatchLabels): { bucketweb+: { networkPolicy+: { ingressNSPodMatchLabels+: ingressNSPodMatchLabels } } },
    },
    nodeAffinityPreset: {
      // Transforms each element using the function f.
      mapValues(f): { bucketweb+: { nodeAffinityPreset+: { values: std.map(f, super.values) } } },
      // Thanos Bucket Web node label key to match. Ignored if `bucketweb.affinity` is set.
      //
      // Default: `""`
      withKey(key): { bucketweb+: { nodeAffinityPreset+: { key: key } } },
      // Thanos Bucket Web node affinity preset type. Ignored if `bucketweb.affinity` is set. Allowed values: `soft` or `hard`
      //
      // Default: `""`
      withType(type): { bucketweb+: { nodeAffinityPreset+: { type: type } } },
      // Thanos Bucket Web node label values to match. Ignored if `bucketweb.affinity` is set.
      withValues(values): { bucketweb+: { nodeAffinityPreset+: { values: if std.isArray(v=values) then values else [values] } } },
      // Thanos Bucket Web node label values to match. Ignored if `bucketweb.affinity` is set.
      //
      // **Note:** This function appends passed data to existing values
      withValuesMixin(values): { bucketweb+: { nodeAffinityPreset+: { values+: if std.isArray(v=values) then values else [values] } } },
    },
    pdb: {
      // Enable/disable a Pod Disruption Budget creation for Thanos Bucket Web
      //
      // Default: `true`
      withCreate(create): { bucketweb+: { pdb+: { create: create } } },
      // Maximum number/percentage of pods that may be made unavailable
      //
      // Default: `""`
      withMaxUnavailable(maxUnavailable): { bucketweb+: { pdb+: { maxUnavailable: maxUnavailable } } },
      // Minimum number/percentage of pods that should remain scheduled
      //
      // Default: `""`
      withMinAvailable(minAvailable): { bucketweb+: { pdb+: { minAvailable: minAvailable } } },
    },
    podSecurityContext: {
      // Transforms each element using the function f.
      mapSupplementalGroups(f): { bucketweb+: { podSecurityContext+: { supplementalGroups: std.map(f, super.supplementalGroups) } } },
      // Transforms each element using the function f.
      mapSysctls(f): { bucketweb+: { podSecurityContext+: { sysctls: std.map(f, super.sysctls) } } },
      // Enable security context for the Thanos Bucket Web pods
      //
      // Default: `true`
      withEnabled(enabled): { bucketweb+: { podSecurityContext+: { enabled: enabled } } },
      // Group ID for the filesystem used by Thanos Bucket Web pods
      //
      // Default: `1001`
      withFsGroup(fsGroup): { bucketweb+: { podSecurityContext+: { fsGroup: fsGroup } } },
      // Set filesystem group change policy
      //
      // Default: `"Always"`
      withFsGroupChangePolicy(fsGroupChangePolicy): { bucketweb+: { podSecurityContext+: { fsGroupChangePolicy: fsGroupChangePolicy } } },
      // Set filesystem extra groups
      withSupplementalGroups(supplementalGroups): { bucketweb+: { podSecurityContext+: { supplementalGroups: if std.isArray(v=supplementalGroups) then supplementalGroups else [supplementalGroups] } } },
      // Set filesystem extra groups
      //
      // **Note:** This function appends passed data to existing values
      withSupplementalGroupsMixin(supplementalGroups): { bucketweb+: { podSecurityContext+: { supplementalGroups+: if std.isArray(v=supplementalGroups) then supplementalGroups else [supplementalGroups] } } },
      // Set kernel settings using the sysctl interface
      withSysctls(sysctls): { bucketweb+: { podSecurityContext+: { sysctls: if std.isArray(v=sysctls) then sysctls else [sysctls] } } },
      // Set kernel settings using the sysctl interface
      //
      // **Note:** This function appends passed data to existing values
      withSysctlsMixin(sysctls): { bucketweb+: { podSecurityContext+: { sysctls+: if std.isArray(v=sysctls) then sysctls else [sysctls] } } },
    },
    readinessProbe: {
      // Enable readinessProbe on Thanos Bucket Web containers
      //
      // Default: `true`
      withEnabled(enabled): { bucketweb+: { readinessProbe+: { enabled: enabled } } },
      // Failure threshold for readinessProbe
      //
      // Default: `6`
      withFailureThreshold(failureThreshold): { bucketweb+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for readinessProbe
      //
      // Default: `30`
      withInitialDelaySeconds(initialDelaySeconds): { bucketweb+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for readinessProbe
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { bucketweb+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for readinessProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { bucketweb+: { readinessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for readinessProbe
      //
      // Default: `30`
      withTimeoutSeconds(timeoutSeconds): { bucketweb+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    service: {
      // Transforms each element using the function f.
      mapExtraPorts(f): { bucketweb+: { service+: { extraPorts: std.map(f, super.extraPorts) } } },
      // Transforms each element using the function f.
      mapIpFamilies(f): { bucketweb+: { service+: { ipFamilies: std.map(f, super.ipFamilies) } } },
      // Transforms each element using the function f.
      mapLoadBalancerSourceRanges(f): { bucketweb+: { service+: { loadBalancerSourceRanges: std.map(f, super.loadBalancerSourceRanges) } } },
      nodePorts: {
        // Specify the Thanos Bucket Web HTTP nodePort value for the LoadBalancer and NodePort service types
        //
        // Default: `""`
        withHttp(http): { bucketweb+: { service+: { nodePorts+: { http: http } } } },
      },
      ports: {
        // Thanos Bucket Web service HTTP port
        //
        // Default: `8080`
        withHttp(http): { bucketweb+: { service+: { ports+: { http: http } } } },
      },
      // Annotations for Thanos Bucket Web service
      withAnnotations(annotations): { bucketweb+: { service+: { annotations: annotations } } },
      // Annotations for Thanos Bucket Web service
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { bucketweb+: { service+: { annotations+: annotations } } },
      // Thanos Bucket Web service clusterIP IP
      //
      // Default: `""`
      withClusterIP(clusterIP): { bucketweb+: { service+: { clusterIP: clusterIP } } },
      // Thanos Bucket Web service externalTrafficPolicy
      //
      // Default: `"Cluster"`
      withExternalTrafficPolicy(externalTrafficPolicy): { bucketweb+: { service+: { externalTrafficPolicy: externalTrafficPolicy } } },
      // Extra ports to expose in the Thanos Bucket Web service
      withExtraPorts(extraPorts): { bucketweb+: { service+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // Extra ports to expose in the Thanos Bucket Web service
      //
      // **Note:** This function appends passed data to existing values
      withExtraPortsMixin(extraPorts): { bucketweb+: { service+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // A list of IP families for the Service that should be supported, in the order in which they should be applied. Can be "IPv4" and/or "IPv6".
      withIpFamilies(ipFamilies): { bucketweb+: { service+: { ipFamilies: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } } },
      // A list of IP families for the Service that should be supported, in the order in which they should be applied. Can be "IPv4" and/or "IPv6".
      //
      // **Note:** This function appends passed data to existing values
      withIpFamiliesMixin(ipFamilies): { bucketweb+: { service+: { ipFamilies+: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } } },
      // Sets the IP family policy for the Service to be able to configure dual-stack; see [Configure dual-stack](https://kubernetes.io/docs/concepts/services-networking/dual-stack/#services).
      //
      // Default: `""`
      withIpFamilyPolicy(ipFamilyPolicy): { bucketweb+: { service+: { ipFamilyPolicy: ipFamilyPolicy } } },
      // Selector for Thanos Query service
      withLabelSelectorsOverride(labelSelectorsOverride): { bucketweb+: { service+: { labelSelectorsOverride: labelSelectorsOverride } } },
      // Selector for Thanos Query service
      //
      // **Note:** This function merges passed data with existing values
      withLabelSelectorsOverrideMixin(labelSelectorsOverride): { bucketweb+: { service+: { labelSelectorsOverride+: labelSelectorsOverride } } },
      // Extra labels for Thanos Bucket Web service
      withLabels(labels): { bucketweb+: { service+: { labels: labels } } },
      // Extra labels for Thanos Bucket Web service
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { bucketweb+: { service+: { labels+: labels } } },
      // Load balancer IP if service type is `LoadBalancer`
      //
      // Default: `""`
      withLoadBalancerIP(loadBalancerIP): { bucketweb+: { service+: { loadBalancerIP: loadBalancerIP } } },
      // Address that are allowed when service is LoadBalancer
      withLoadBalancerSourceRanges(loadBalancerSourceRanges): { bucketweb+: { service+: { loadBalancerSourceRanges: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } },
      // Address that are allowed when service is LoadBalancer
      //
      // **Note:** This function appends passed data to existing values
      withLoadBalancerSourceRangesMixin(loadBalancerSourceRanges): { bucketweb+: { service+: { loadBalancerSourceRanges+: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } },
      withNodePorts(nodePorts): { bucketweb+: { service+: { nodePorts: nodePorts } } },
      // **Note:** This function merges passed data with existing values
      withNodePortsMixin(nodePorts): { bucketweb+: { service+: { nodePorts+: nodePorts } } },
      withPorts(ports): { bucketweb+: { service+: { ports: ports } } },
      // **Note:** This function merges passed data with existing values
      withPortsMixin(ports): { bucketweb+: { service+: { ports+: ports } } },
      // Kubernetes service type
      //
      // Default: `"ClusterIP"`
      withType(type): { bucketweb+: { service+: { type: type } } },
    },
    serviceAccount: {
      // Annotations for Thanos Bucket Web Service Account
      withAnnotations(annotations): { bucketweb+: { serviceAccount+: { annotations: annotations } } },
      // Annotations for Thanos Bucket Web Service Account
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { bucketweb+: { serviceAccount+: { annotations+: annotations } } },
      // Enable/disable auto mounting of the service account token
      //
      // Default: `false`
      withAutomountServiceAccountToken(automountServiceAccountToken): { bucketweb+: { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } } },
      // Specifies whether a ServiceAccount should be created
      //
      // Default: `true`
      withCreate(create): { bucketweb+: { serviceAccount+: { create: create } } },
      // Name of the service account to use. If not set and create is true, a name is generated using the fullname template.
      //
      // Default: `""`
      withName(name): { bucketweb+: { serviceAccount+: { name: name } } },
    },
    startupProbe: {
      // Enable startupProbe on Thanos Bucket Web containers
      //
      // Default: `false`
      withEnabled(enabled): { bucketweb+: { startupProbe+: { enabled: enabled } } },
      // Failure threshold for startupProbe
      //
      // Default: `15`
      withFailureThreshold(failureThreshold): { bucketweb+: { startupProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for startupProbe
      //
      // Default: `5`
      withInitialDelaySeconds(initialDelaySeconds): { bucketweb+: { startupProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for startupProbe
      //
      // Default: `5`
      withPeriodSeconds(periodSeconds): { bucketweb+: { startupProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for startupProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { bucketweb+: { startupProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for startupProbe
      //
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { bucketweb+: { startupProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    updateStrategy: {
      // Update strategy type for Thanos Bucket Web replicas
      //
      // Default: `"RollingUpdate"`
      withType(type): { bucketweb+: { updateStrategy+: { type: type } } },
    },
    // Thanos Bucket Web affinity for pod assignment
    withAffinity(affinity): { bucketweb+: { affinity: affinity } },
    // Thanos Bucket Web affinity for pod assignment
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { bucketweb+: { affinity+: affinity } },
    // Override default container args (useful when using custom images)
    withArgs(args): { bucketweb+: { args: if std.isArray(v=args) then args else [args] } },
    // Override default container args (useful when using custom images)
    //
    // **Note:** This function appends passed data to existing values
    withArgsMixin(args): { bucketweb+: { args+: if std.isArray(v=args) then args else [args] } },
    // Enable/disable auto mounting of the service account token only for the deployment
    //
    // Default: `true`
    withAutomountServiceAccountToken(automountServiceAccountToken): { bucketweb+: { automountServiceAccountToken: automountServiceAccountToken } },
    withAutoscaling(autoscaling): { bucketweb+: { autoscaling: autoscaling } },
    // **Note:** This function merges passed data with existing values
    withAutoscalingMixin(autoscaling): { bucketweb+: { autoscaling+: autoscaling } },
    // Override default container command (useful when using custom images)
    withCommand(command): { bucketweb+: { command: if std.isArray(v=command) then command else [command] } },
    // Override default container command (useful when using custom images)
    //
    // **Note:** This function appends passed data to existing values
    withCommandMixin(command): { bucketweb+: { command+: if std.isArray(v=command) then command else [command] } },
    withContainerPorts(containerPorts): { bucketweb+: { containerPorts: containerPorts } },
    // **Note:** This function merges passed data with existing values
    withContainerPortsMixin(containerPorts): { bucketweb+: { containerPorts+: containerPorts } },
    withContainerSecurityContext(containerSecurityContext): { bucketweb+: { containerSecurityContext: containerSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { bucketweb+: { containerSecurityContext+: containerSecurityContext } },
    // Custom livenessProbe that overrides the default one
    withCustomLivenessProbe(customLivenessProbe): { bucketweb+: { customLivenessProbe: customLivenessProbe } },
    // Custom livenessProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomLivenessProbeMixin(customLivenessProbe): { bucketweb+: { customLivenessProbe+: customLivenessProbe } },
    // Custom readinessProbe that overrides the default one
    withCustomReadinessProbe(customReadinessProbe): { bucketweb+: { customReadinessProbe: customReadinessProbe } },
    // Custom readinessProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomReadinessProbeMixin(customReadinessProbe): { bucketweb+: { customReadinessProbe+: customReadinessProbe } },
    // Custom startupProbe that overrides the default one
    withCustomStartupProbe(customStartupProbe): { bucketweb+: { customStartupProbe: customStartupProbe } },
    // Custom startupProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomStartupProbeMixin(customStartupProbe): { bucketweb+: { customStartupProbe+: customStartupProbe } },
    // Deployment pod DNS config
    withDnsConfig(dnsConfig): { bucketweb+: { dnsConfig: dnsConfig } },
    // Deployment pod DNS config
    //
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { bucketweb+: { dnsConfig+: dnsConfig } },
    // Deployment pod DNS policy
    //
    // Default: `""`
    withDnsPolicy(dnsPolicy): { bucketweb+: { dnsPolicy: dnsPolicy } },
    // Enable/disable Thanos Bucket Web component
    //
    // Default: `false`
    withEnabled(enabled): { bucketweb+: { enabled: enabled } },
    // Specifies whether the Thanos Bucket Web deployment is scaled by an external autoscaler
    //
    // Default: `false`
    withExternalAutoscaler(externalAutoscaler): { bucketweb+: { externalAutoscaler: externalAutoscaler } },
    // Extra environment variables for Thanos Bucket Web container
    withExtraEnvVars(extraEnvVars): { bucketweb+: { extraEnvVars: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Name of existing ConfigMap containing extra env vars for Thanos Bucket Web nodes
    //
    // Default: `""`
    withExtraEnvVarsCM(extraEnvVarsCM): { bucketweb+: { extraEnvVarsCM: extraEnvVarsCM } },
    // Extra environment variables for Thanos Bucket Web container
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvVarsMixin(extraEnvVars): { bucketweb+: { extraEnvVars+: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Name of existing Secret containing extra env vars for Thanos Bucket Web nodes
    //
    // Default: `""`
    withExtraEnvVarsSecret(extraEnvVarsSecret): { bucketweb+: { extraEnvVarsSecret: extraEnvVarsSecret } },
    // Extra Flags to passed to Thanos Bucket Web
    withExtraFlags(extraFlags): { bucketweb+: { extraFlags: if std.isArray(v=extraFlags) then extraFlags else [extraFlags] } },
    // Extra Flags to passed to Thanos Bucket Web
    //
    // **Note:** This function appends passed data to existing values
    withExtraFlagsMixin(extraFlags): { bucketweb+: { extraFlags+: if std.isArray(v=extraFlags) then extraFlags else [extraFlags] } },
    // Extra volume mounts to add to the bucketweb container
    withExtraVolumeMounts(extraVolumeMounts): { bucketweb+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Extra volume mounts to add to the bucketweb container
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { bucketweb+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Extra volumes to add to Bucket Web
    withExtraVolumes(extraVolumes): { bucketweb+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Extra volumes to add to Bucket Web
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { bucketweb+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Deployment pod host aliases
    withHostAliases(hostAliases): { bucketweb+: { hostAliases: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    // Deployment pod host aliases
    //
    // **Note:** This function appends passed data to existing values
    withHostAliasesMixin(hostAliases): { bucketweb+: { hostAliases+: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    withIngress(ingress): { bucketweb+: { ingress: ingress } },
    // **Note:** This function merges passed data with existing values
    withIngressMixin(ingress): { bucketweb+: { ingress+: ingress } },
    // Add additional init containers to the Thanos Bucket Web pods
    withInitContainers(initContainers): { bucketweb+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Add additional init containers to the Thanos Bucket Web pods
    //
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { bucketweb+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // for the Thanos Bucket Web container(s) to automate configuration before or after startup
    withLifecycleHooks(lifecycleHooks): { bucketweb+: { lifecycleHooks: lifecycleHooks } },
    // for the Thanos Bucket Web container(s) to automate configuration before or after startup
    //
    // **Note:** This function merges passed data with existing values
    withLifecycleHooksMixin(lifecycleHooks): { bucketweb+: { lifecycleHooks+: lifecycleHooks } },
    withLivenessProbe(livenessProbe): { bucketweb+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { bucketweb+: { livenessProbe+: livenessProbe } },
    // Thanos Bucket Web log format
    //
    // Default: `"logfmt"`
    withLogFormat(logFormat): { bucketweb+: { logFormat: logFormat } },
    // Thanos Bucket Web log level
    //
    // Default: `"info"`
    withLogLevel(logLevel): { bucketweb+: { logLevel: logLevel } },
    withNetworkPolicy(networkPolicy): { bucketweb+: { networkPolicy: networkPolicy } },
    // **Note:** This function merges passed data with existing values
    withNetworkPolicyMixin(networkPolicy): { bucketweb+: { networkPolicy+: networkPolicy } },
    withNodeAffinityPreset(nodeAffinityPreset): { bucketweb+: { nodeAffinityPreset: nodeAffinityPreset } },
    // **Note:** This function merges passed data with existing values
    withNodeAffinityPresetMixin(nodeAffinityPreset): { bucketweb+: { nodeAffinityPreset+: nodeAffinityPreset } },
    // Thanos Bucket Web node labels for pod assignment
    withNodeSelector(nodeSelector): { bucketweb+: { nodeSelector: nodeSelector } },
    // Thanos Bucket Web node labels for pod assignment
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { bucketweb+: { nodeSelector+: nodeSelector } },
    withPdb(pdb): { bucketweb+: { pdb: pdb } },
    // **Note:** This function merges passed data with existing values
    withPdbMixin(pdb): { bucketweb+: { pdb+: pdb } },
    // Thanos Bucket Web pod affinity preset
    //
    // Default: `""`
    withPodAffinityPreset(podAffinityPreset): { bucketweb+: { podAffinityPreset: podAffinityPreset } },
    // Annotations for Thanos Bucket Web pods
    withPodAnnotations(podAnnotations): { bucketweb+: { podAnnotations: podAnnotations } },
    // Annotations for Thanos Bucket Web pods
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { bucketweb+: { podAnnotations+: podAnnotations } },
    // Thanos Bucket Web pod anti-affinity preset. Ignored if `bucketweb.affinity` is set. Allowed values: `soft` or `hard`
    //
    // Default: `"soft"`
    withPodAntiAffinityPreset(podAntiAffinityPreset): { bucketweb+: { podAntiAffinityPreset: podAntiAffinityPreset } },
    // Thanos Bucket Web pod labels
    withPodLabels(podLabels): { bucketweb+: { podLabels: podLabels } },
    // Thanos Bucket Web pod labels
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { bucketweb+: { podLabels+: podLabels } },
    withPodSecurityContext(podSecurityContext): { bucketweb+: { podSecurityContext: podSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { bucketweb+: { podSecurityContext+: podSecurityContext } },
    // Thanos Bucket Web priorityClassName
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { bucketweb+: { priorityClassName: priorityClassName } },
    withReadinessProbe(readinessProbe): { bucketweb+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { bucketweb+: { readinessProbe+: readinessProbe } },
    // Refresh interval to download metadata from remote storage
    //
    // Default: `"30m"`
    withRefresh(refresh): { bucketweb+: { refresh: refresh } },
    // Number of Thanos Bucket Web replicas to deploy
    //
    // Default: `1`
    withReplicaCount(replicaCount): { bucketweb+: { replicaCount: replicaCount } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    withResources(resources): { bucketweb+: { resources: resources } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { bucketweb+: { resources+: resources } },
    // Set container resources according to one common preset (allowed values: none, nano, micro, small, medium, large, xlarge, 2xlarge). This is ignored if bucketweb.resources is set (bucketweb.resources is recommended for production).
    //
    // Default: `"nano"`
    withResourcesPreset(resourcesPreset): { bucketweb+: { resourcesPreset: resourcesPreset } },
    // The number of old history to retain to allow rollback
    //
    // Default: `10`
    withRevisionHistoryLimit(revisionHistoryLimit): { bucketweb+: { revisionHistoryLimit: revisionHistoryLimit } },
    // Name of the k8s scheduler (other than default) for Thanos Bucket Web pods
    //
    // Default: `""`
    withSchedulerName(schedulerName): { bucketweb+: { schedulerName: schedulerName } },
    withService(service): { bucketweb+: { service: service } },
    withServiceAccount(serviceAccount): { bucketweb+: { serviceAccount: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { bucketweb+: { serviceAccount+: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { bucketweb+: { service+: service } },
    // Extra containers running as sidecars to Thanos Bucket Web pods
    withSidecars(sidecars): { bucketweb+: { sidecars: if std.isArray(v=sidecars) then sidecars else [sidecars] } },
    // Extra containers running as sidecars to Thanos Bucket Web pods
    //
    // **Note:** This function appends passed data to existing values
    withSidecarsMixin(sidecars): { bucketweb+: { sidecars+: if std.isArray(v=sidecars) then sidecars else [sidecars] } },
    withStartupProbe(startupProbe): { bucketweb+: { startupProbe: startupProbe } },
    // **Note:** This function merges passed data with existing values
    withStartupProbeMixin(startupProbe): { bucketweb+: { startupProbe+: startupProbe } },
    // Timeout to download metadata from remote storage
    //
    // Default: `"5m"`
    withTimeout(timeout): { bucketweb+: { timeout: timeout } },
    // Thanos Bucket Web tolerations for pod assignment
    withTolerations(tolerations): { bucketweb+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Thanos Bucket Web tolerations for pod assignment
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { bucketweb+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Topology Spread Constraints for Thanos Bucket Web pods assignment spread across your cluster among failure-domains
    withTopologySpreadConstraints(topologySpreadConstraints): { bucketweb+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Topology Spread Constraints for Thanos Bucket Web pods assignment spread across your cluster among failure-domains
    //
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { bucketweb+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    withUpdateStrategy(updateStrategy): { bucketweb+: { updateStrategy: updateStrategy } },
    // **Note:** This function merges passed data with existing values
    withUpdateStrategyMixin(updateStrategy): { bucketweb+: { updateStrategy+: updateStrategy } },
  },
  // Values of the `common` subchart.
  common: {
    // Default: `"common-chart"`
    withExampleValue(exampleValue): { common+: { exampleValue: exampleValue } },
  },
  compactor: {
    containerPorts: {
      // HTTP container port
      //
      // Default: `10902`
      withHttp(http): { compactor+: { containerPorts+: { http: http } } },
    },
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { compactor+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        // List of capabilities to be dropped
        withDrop(drop): { compactor+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // List of capabilities to be dropped
        //
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { compactor+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      seccompProfile: {
        // Set container's Security Context seccomp profile
        //
        // Default: `"RuntimeDefault"`
        withType(type): { compactor+: { containerSecurityContext+: { seccompProfile+: { type: type } } } },
      },
      // Set container's Security Context allowPrivilegeEscalation
      //
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { compactor+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { compactor+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { compactor+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Enabled containers' Security Context
      //
      // Default: `true`
      withEnabled(enabled): { compactor+: { containerSecurityContext+: { enabled: enabled } } },
      // Set container's Security Context privileged
      //
      // Default: `false`
      withPrivileged(privileged): { compactor+: { containerSecurityContext+: { privileged: privileged } } },
      // Set container's Security Context readOnlyRootFilesystem
      //
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { compactor+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      // Set containers' Security Context runAsGroup
      //
      // Default: `1001`
      withRunAsGroup(runAsGroup): { compactor+: { containerSecurityContext+: { runAsGroup: runAsGroup } } },
      // Set container's Security Context runAsNonRoot
      //
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { compactor+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } },
      // Set containers' Security Context runAsUser
      //
      // Default: `1001`
      withRunAsUser(runAsUser): { compactor+: { containerSecurityContext+: { runAsUser: runAsUser } } },
      // [object,nullable] Set SELinux options in container
      withSeLinuxOptions(seLinuxOptions): { compactor+: { containerSecurityContext+: { seLinuxOptions: seLinuxOptions } } },
      // [object,nullable] Set SELinux options in container
      //
      // **Note:** This function merges passed data with existing values
      withSeLinuxOptionsMixin(seLinuxOptions): { compactor+: { containerSecurityContext+: { seLinuxOptions+: seLinuxOptions } } },
      withSeccompProfile(seccompProfile): { compactor+: { containerSecurityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { compactor+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } },
    },
    cronJob: {
      // The number of retries before marking this job failed
      //
      // Default: `""`
      withBackoffLimit(backoffLimit): { compactor+: { cronJob+: { backoffLimit: backoffLimit } } },
      // Specifies how to treat concurrent executions of a Job
      //
      // Default: `"Forbid"`
      withConcurrencyPolicy(concurrencyPolicy): { compactor+: { cronJob+: { concurrencyPolicy: concurrencyPolicy } } },
      // Run compactor as a CronJob rather than a Deployment
      //
      // Default: `false`
      withEnabled(enabled): { compactor+: { cronJob+: { enabled: enabled } } },
      // The number of failed finished jobs to retain
      //
      // Default: `""`
      withFailedJobsHistoryLimit(failedJobsHistoryLimit): { compactor+: { cronJob+: { failedJobsHistoryLimit: failedJobsHistoryLimit } } },
      // The schedule in Cron format, see <https://en.wikipedia.org/wiki/Cron>
      //
      // Default: `"0 */6 * * *"`
      withSchedule(schedule): { compactor+: { cronJob+: { schedule: schedule } } },
      // Optional deadline in seconds for starting the job if it misses scheduled time for any reason
      //
      // Default: `""`
      withStartingDeadlineSeconds(startingDeadlineSeconds): { compactor+: { cronJob+: { startingDeadlineSeconds: startingDeadlineSeconds } } },
      // The number of successful finished jobs to retain
      //
      // Default: `""`
      withSuccessfulJobsHistoryLimit(successfulJobsHistoryLimit): { compactor+: { cronJob+: { successfulJobsHistoryLimit: successfulJobsHistoryLimit } } },
      // This flag tells the controller to suspend subsequent executions
      //
      // Default: `""`
      withSuspend(suspend): { compactor+: { cronJob+: { suspend: suspend } } },
      // The time zone name for the given schedule, see <https://en.wikipedia.org/wiki/List_of_tz_database_time_zones>
      //
      // Default: `""`
      withTimeZone(timeZone): { compactor+: { cronJob+: { timeZone: timeZone } } },
      // The maximum retention before removing the job
      //
      // Default: `""`
      withTtlSecondsAfterFinished(ttlSecondsAfterFinished): { compactor+: { cronJob+: { ttlSecondsAfterFinished: ttlSecondsAfterFinished } } },
    },
    ingress: {
      // Transforms each element using the function f.
      mapExtraHosts(f): { compactor+: { ingress+: { extraHosts: std.map(f, super.extraHosts) } } },
      // Transforms each element using the function f.
      mapExtraRules(f): { compactor+: { ingress+: { extraRules: std.map(f, super.extraRules) } } },
      // Transforms each element using the function f.
      mapExtraTls(f): { compactor+: { ingress+: { extraTls: std.map(f, super.extraTls) } } },
      // Transforms each element using the function f.
      mapSecrets(f): { compactor+: { ingress+: { secrets: std.map(f, super.secrets) } } },
      // Additional annotations for the Ingress resource. To enable certificate autogeneration, place here your cert-manager annotations.
      withAnnotations(annotations): { compactor+: { ingress+: { annotations: annotations } } },
      // Additional annotations for the Ingress resource. To enable certificate autogeneration, place here your cert-manager annotations.
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { compactor+: { ingress+: { annotations+: annotations } } },
      // Force Ingress API version (automatically detected if not set)
      //
      // Default: `""`
      withApiVersion(apiVersion): { compactor+: { ingress+: { apiVersion: apiVersion } } },
      // Enable ingress controller resource
      //
      // Default: `false`
      withEnabled(enabled): { compactor+: { ingress+: { enabled: enabled } } },
      // The list of additional hostnames to be covered with this ingress record.
      withExtraHosts(extraHosts): { compactor+: { ingress+: { extraHosts: if std.isArray(v=extraHosts) then extraHosts else [extraHosts] } } },
      // The list of additional hostnames to be covered with this ingress record.
      //
      // **Note:** This function appends passed data to existing values
      withExtraHostsMixin(extraHosts): { compactor+: { ingress+: { extraHosts+: if std.isArray(v=extraHosts) then extraHosts else [extraHosts] } } },
      // Additional rules to be covered with this ingress record
      withExtraRules(extraRules): { compactor+: { ingress+: { extraRules: if std.isArray(v=extraRules) then extraRules else [extraRules] } } },
      // Additional rules to be covered with this ingress record
      //
      // **Note:** This function appends passed data to existing values
      withExtraRulesMixin(extraRules): { compactor+: { ingress+: { extraRules+: if std.isArray(v=extraRules) then extraRules else [extraRules] } } },
      // The tls configuration for additional hostnames to be covered with this ingress record.
      withExtraTls(extraTls): { compactor+: { ingress+: { extraTls: if std.isArray(v=extraTls) then extraTls else [extraTls] } } },
      // The tls configuration for additional hostnames to be covered with this ingress record.
      //
      // **Note:** This function appends passed data to existing values
      withExtraTlsMixin(extraTls): { compactor+: { ingress+: { extraTls+: if std.isArray(v=extraTls) then extraTls else [extraTls] } } },
      // Default host for the ingress resource
      //
      // Default: `"thanos-compactor.local"`
      withHostname(hostname): { compactor+: { ingress+: { hostname: hostname } } },
      // IngressClass that will be be used to implement the Ingress (Kubernetes 1.18+)
      //
      // Default: `""`
      withIngressClassName(ingressClassName): { compactor+: { ingress+: { ingressClassName: ingressClassName } } },
      // Additional label for the Ingress resource.
      withLabels(labels): { compactor+: { ingress+: { labels: labels } } },
      // Additional label for the Ingress resource.
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { compactor+: { ingress+: { labels+: labels } } },
      // Ingress path
      //
      // Default: `"/"`
      withPath(path): { compactor+: { ingress+: { path: path } } },
      // Ingress path type
      //
      // Default: `"ImplementationSpecific"`
      withPathType(pathType): { compactor+: { ingress+: { pathType: pathType } } },
      // If you're providing your own certificates, please use this to add the certificates as secrets
      withSecrets(secrets): { compactor+: { ingress+: { secrets: if std.isArray(v=secrets) then secrets else [secrets] } } },
      // If you're providing your own certificates, please use this to add the certificates as secrets
      //
      // **Note:** This function appends passed data to existing values
      withSecretsMixin(secrets): { compactor+: { ingress+: { secrets+: if std.isArray(v=secrets) then secrets else [secrets] } } },
      // Create a TLS secret for this ingress record using self-signed certificates generated by Helm
      //
      // Default: `false`
      withSelfSigned(selfSigned): { compactor+: { ingress+: { selfSigned: selfSigned } } },
      // Enable TLS configuration for the hostname defined at `compactor.ingress.hostname` parameter
      //
      // Default: `false`
      withTls(tls): { compactor+: { ingress+: { tls: tls } } },
    },
    livenessProbe: {
      // Enable livenessProbe on Thanos Compactor containers
      //
      // Default: `true`
      withEnabled(enabled): { compactor+: { livenessProbe+: { enabled: enabled } } },
      // Failure threshold for livenessProbe
      //
      // Default: `6`
      withFailureThreshold(failureThreshold): { compactor+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for livenessProbe
      //
      // Default: `30`
      withInitialDelaySeconds(initialDelaySeconds): { compactor+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for livenessProbe
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { compactor+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for livenessProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { compactor+: { livenessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for livenessProbe
      //
      // Default: `30`
      withTimeoutSeconds(timeoutSeconds): { compactor+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Transforms each element using the function f.
    mapArgs(f): { compactor+: { args: std.map(f, super.args) } },
    // Transforms each element using the function f.
    mapCommand(f): { compactor+: { command: std.map(f, super.command) } },
    // Transforms each element using the function f.
    mapExtraEnvVars(f): { compactor+: { extraEnvVars: std.map(f, super.extraEnvVars) } },
    // Transforms each element using the function f.
    mapExtraFlags(f): { compactor+: { extraFlags: std.map(f, super.extraFlags) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { compactor+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { compactor+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapHostAliases(f): { compactor+: { hostAliases: std.map(f, super.hostAliases) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { compactor+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapSidecars(f): { compactor+: { sidecars: std.map(f, super.sidecars) } },
    // Transforms each element using the function f.
    mapTolerations(f): { compactor+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { compactor+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    networkPolicy: {
      // Transforms each element using the function f.
      mapExtraEgress(f): { compactor+: { networkPolicy+: { extraEgress: std.map(f, super.extraEgress) } } },
      // Transforms each element using the function f.
      mapExtraIngress(f): { compactor+: { networkPolicy+: { extraIngress: std.map(f, super.extraIngress) } } },
      // Don't require client label for connections
      //
      // Default: `true`
      withAllowExternal(allowExternal): { compactor+: { networkPolicy+: { allowExternal: allowExternal } } },
      // Allow the pod to access any range of port and all destinations.
      //
      // Default: `true`
      withAllowExternalEgress(allowExternalEgress): { compactor+: { networkPolicy+: { allowExternalEgress: allowExternalEgress } } },
      // Specifies whether a NetworkPolicy should be created
      //
      // Default: `true`
      withEnabled(enabled): { compactor+: { networkPolicy+: { enabled: enabled } } },
      // [array] Add extra ingress rules to the NetworkPolicy
      withExtraEgress(extraEgress): { compactor+: { networkPolicy+: { extraEgress: if std.isArray(v=extraEgress) then extraEgress else [extraEgress] } } },
      // [array] Add extra ingress rules to the NetworkPolicy
      //
      // **Note:** This function appends passed data to existing values
      withExtraEgressMixin(extraEgress): { compactor+: { networkPolicy+: { extraEgress+: if std.isArray(v=extraEgress) then extraEgress else [extraEgress] } } },
      // [array] Add extra ingress rules to the NetworkPolicy
      withExtraIngress(extraIngress): { compactor+: { networkPolicy+: { extraIngress: if std.isArray(v=extraIngress) then extraIngress else [extraIngress] } } },
      // [array] Add extra ingress rules to the NetworkPolicy
      //
      // **Note:** This function appends passed data to existing values
      withExtraIngressMixin(extraIngress): { compactor+: { networkPolicy+: { extraIngress+: if std.isArray(v=extraIngress) then extraIngress else [extraIngress] } } },
      // [object] Labels to match to allow traffic from other namespaces
      withIngressNSMatchLabels(ingressNSMatchLabels): { compactor+: { networkPolicy+: { ingressNSMatchLabels: ingressNSMatchLabels } } },
      // [object] Labels to match to allow traffic from other namespaces
      //
      // **Note:** This function merges passed data with existing values
      withIngressNSMatchLabelsMixin(ingressNSMatchLabels): { compactor+: { networkPolicy+: { ingressNSMatchLabels+: ingressNSMatchLabels } } },
      // [object] Pod labels to match to allow traffic from other namespaces
      withIngressNSPodMatchLabels(ingressNSPodMatchLabels): { compactor+: { networkPolicy+: { ingressNSPodMatchLabels: ingressNSPodMatchLabels } } },
      // [object] Pod labels to match to allow traffic from other namespaces
      //
      // **Note:** This function merges passed data with existing values
      withIngressNSPodMatchLabelsMixin(ingressNSPodMatchLabels): { compactor+: { networkPolicy+: { ingressNSPodMatchLabels+: ingressNSPodMatchLabels } } },
    },
    nodeAffinityPreset: {
      // Transforms each element using the function f.
      mapValues(f): { compactor+: { nodeAffinityPreset+: { values: std.map(f, super.values) } } },
      // Thanos Compactor node label key to match. Ignored if `compactor.affinity` is set.
      //
      // Default: `""`
      withKey(key): { compactor+: { nodeAffinityPreset+: { key: key } } },
      // Thanos Compactor node affinity preset type. Ignored if `compactor.affinity` is set. Allowed values: `soft` or `hard`
      //
      // Default: `""`
      withType(type): { compactor+: { nodeAffinityPreset+: { type: type } } },
      // Thanos Compactor node label values to match. Ignored if `compactor.affinity` is set.
      withValues(values): { compactor+: { nodeAffinityPreset+: { values: if std.isArray(v=values) then values else [values] } } },
      // Thanos Compactor node label values to match. Ignored if `compactor.affinity` is set.
      //
      // **Note:** This function appends passed data to existing values
      withValuesMixin(values): { compactor+: { nodeAffinityPreset+: { values+: if std.isArray(v=values) then values else [values] } } },
    },
    persistence: {
      // Transforms each element using the function f.
      mapAccessModes(f): { compactor+: { persistence+: { accessModes: std.map(f, super.accessModes) } } },
      // PVC Access Modes for data volume
      withAccessModes(accessModes): { compactor+: { persistence+: { accessModes: if std.isArray(v=accessModes) then accessModes else [accessModes] } } },
      // PVC Access Modes for data volume
      //
      // **Note:** This function appends passed data to existing values
      withAccessModesMixin(accessModes): { compactor+: { persistence+: { accessModes+: if std.isArray(v=accessModes) then accessModes else [accessModes] } } },
      // Annotations for the PVC
      withAnnotations(annotations): { compactor+: { persistence+: { annotations: annotations } } },
      // Annotations for the PVC
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { compactor+: { persistence+: { annotations+: annotations } } },
      // Defaults to emptyDir if persistence is disabled.
      //
      // Default: `true`
      withDefaultEmptyDir(defaultEmptyDir): { compactor+: { persistence+: { defaultEmptyDir: defaultEmptyDir } } },
      // Enable data persistence using PVC(s) on Thanos Compactor pods
      //
      // Default: `true`
      withEnabled(enabled): { compactor+: { persistence+: { enabled: enabled } } },
      // Use ephemeral volume for data persistence using PVC(s) on Thanos Compactor pods
      //
      // Default: `false`
      withEphemeral(ephemeral): { compactor+: { persistence+: { ephemeral: ephemeral } } },
      // Name of an existing PVC to use
      //
      // Default: `""`
      withExistingClaim(existingClaim): { compactor+: { persistence+: { existingClaim: existingClaim } } },
      // Labels for the PVC
      withLabels(labels): { compactor+: { persistence+: { labels: labels } } },
      // Labels for the PVC
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { compactor+: { persistence+: { labels+: labels } } },
      // PVC Storage Request for data volume
      //
      // Default: `"8Gi"`
      withSize(size): { compactor+: { persistence+: { size: size } } },
      // Specify the `storageClass` used to provision the volume
      //
      // Default: `""`
      withStorageClass(storageClass): { compactor+: { persistence+: { storageClass: storageClass } } },
    },
    podSecurityContext: {
      // Transforms each element using the function f.
      mapSupplementalGroups(f): { compactor+: { podSecurityContext+: { supplementalGroups: std.map(f, super.supplementalGroups) } } },
      // Transforms each element using the function f.
      mapSysctls(f): { compactor+: { podSecurityContext+: { sysctls: std.map(f, super.sysctls) } } },
      // Enable security context for the Thanos Compactor pods
      //
      // Default: `true`
      withEnabled(enabled): { compactor+: { podSecurityContext+: { enabled: enabled } } },
      // Group ID for the filesystem used by Thanos Compactor pods
      //
      // Default: `1001`
      withFsGroup(fsGroup): { compactor+: { podSecurityContext+: { fsGroup: fsGroup } } },
      // Set filesystem group change policy
      //
      // Default: `"Always"`
      withFsGroupChangePolicy(fsGroupChangePolicy): { compactor+: { podSecurityContext+: { fsGroupChangePolicy: fsGroupChangePolicy } } },
      // Set filesystem extra groups
      withSupplementalGroups(supplementalGroups): { compactor+: { podSecurityContext+: { supplementalGroups: if std.isArray(v=supplementalGroups) then supplementalGroups else [supplementalGroups] } } },
      // Set filesystem extra groups
      //
      // **Note:** This function appends passed data to existing values
      withSupplementalGroupsMixin(supplementalGroups): { compactor+: { podSecurityContext+: { supplementalGroups+: if std.isArray(v=supplementalGroups) then supplementalGroups else [supplementalGroups] } } },
      // Set kernel settings using the sysctl interface
      withSysctls(sysctls): { compactor+: { podSecurityContext+: { sysctls: if std.isArray(v=sysctls) then sysctls else [sysctls] } } },
      // Set kernel settings using the sysctl interface
      //
      // **Note:** This function appends passed data to existing values
      withSysctlsMixin(sysctls): { compactor+: { podSecurityContext+: { sysctls+: if std.isArray(v=sysctls) then sysctls else [sysctls] } } },
    },
    readinessProbe: {
      // Enable readinessProbe on Thanos Compactor containers
      //
      // Default: `true`
      withEnabled(enabled): { compactor+: { readinessProbe+: { enabled: enabled } } },
      // Failure threshold for readinessProbe
      //
      // Default: `6`
      withFailureThreshold(failureThreshold): { compactor+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for readinessProbe
      //
      // Default: `30`
      withInitialDelaySeconds(initialDelaySeconds): { compactor+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for readinessProbe
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { compactor+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for readinessProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { compactor+: { readinessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for readinessProbe
      //
      // Default: `30`
      withTimeoutSeconds(timeoutSeconds): { compactor+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    service: {
      // Transforms each element using the function f.
      mapExtraPorts(f): { compactor+: { service+: { extraPorts: std.map(f, super.extraPorts) } } },
      // Transforms each element using the function f.
      mapIpFamilies(f): { compactor+: { service+: { ipFamilies: std.map(f, super.ipFamilies) } } },
      // Transforms each element using the function f.
      mapLoadBalancerSourceRanges(f): { compactor+: { service+: { loadBalancerSourceRanges: std.map(f, super.loadBalancerSourceRanges) } } },
      nodePorts: {
        // Specify the Thanos Compactor HTTP nodePort value for the LoadBalancer and NodePort service types
        //
        // Default: `""`
        withHttp(http): { compactor+: { service+: { nodePorts+: { http: http } } } },
      },
      ports: {
        // Thanos Compactor service HTTP port
        //
        // Default: `9090`
        withHttp(http): { compactor+: { service+: { ports+: { http: http } } } },
      },
      // Annotations for Thanos Compactor service
      withAnnotations(annotations): { compactor+: { service+: { annotations: annotations } } },
      // Annotations for Thanos Compactor service
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { compactor+: { service+: { annotations+: annotations } } },
      // Thanos Compactor service clusterIP IP
      //
      // Default: `""`
      withClusterIP(clusterIP): { compactor+: { service+: { clusterIP: clusterIP } } },
      // Thanos Compactor service externalTrafficPolicy
      //
      // Default: `"Cluster"`
      withExternalTrafficPolicy(externalTrafficPolicy): { compactor+: { service+: { externalTrafficPolicy: externalTrafficPolicy } } },
      // Extra ports to expose in the Thanos Compactor service
      withExtraPorts(extraPorts): { compactor+: { service+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // Extra ports to expose in the Thanos Compactor service
      //
      // **Note:** This function appends passed data to existing values
      withExtraPortsMixin(extraPorts): { compactor+: { service+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // A list of IP families for the Service that should be supported, in the order in which they should be applied. Can be "IPv4" and/or "IPv6".
      withIpFamilies(ipFamilies): { compactor+: { service+: { ipFamilies: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } } },
      // A list of IP families for the Service that should be supported, in the order in which they should be applied. Can be "IPv4" and/or "IPv6".
      //
      // **Note:** This function appends passed data to existing values
      withIpFamiliesMixin(ipFamilies): { compactor+: { service+: { ipFamilies+: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } } },
      // Sets the IP family policy for the Service to be able to configure dual-stack; see [Configure dual-stack](https://kubernetes.io/docs/concepts/services-networking/dual-stack/#services).
      //
      // Default: `""`
      withIpFamilyPolicy(ipFamilyPolicy): { compactor+: { service+: { ipFamilyPolicy: ipFamilyPolicy } } },
      // Selector for Thanos Query service
      withLabelSelectorsOverride(labelSelectorsOverride): { compactor+: { service+: { labelSelectorsOverride: labelSelectorsOverride } } },
      // Selector for Thanos Query service
      //
      // **Note:** This function merges passed data with existing values
      withLabelSelectorsOverrideMixin(labelSelectorsOverride): { compactor+: { service+: { labelSelectorsOverride+: labelSelectorsOverride } } },
      // Labels for Thanos Compactor service
      withLabels(labels): { compactor+: { service+: { labels: labels } } },
      // Labels for Thanos Compactor service
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { compactor+: { service+: { labels+: labels } } },
      // Load balancer IP if service type is `LoadBalancer`
      //
      // Default: `""`
      withLoadBalancerIP(loadBalancerIP): { compactor+: { service+: { loadBalancerIP: loadBalancerIP } } },
      // Addresses that are allowed when service is LoadBalancer
      withLoadBalancerSourceRanges(loadBalancerSourceRanges): { compactor+: { service+: { loadBalancerSourceRanges: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } },
      // Addresses that are allowed when service is LoadBalancer
      //
      // **Note:** This function appends passed data to existing values
      withLoadBalancerSourceRangesMixin(loadBalancerSourceRanges): { compactor+: { service+: { loadBalancerSourceRanges+: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } },
      withNodePorts(nodePorts): { compactor+: { service+: { nodePorts: nodePorts } } },
      // **Note:** This function merges passed data with existing values
      withNodePortsMixin(nodePorts): { compactor+: { service+: { nodePorts+: nodePorts } } },
      withPorts(ports): { compactor+: { service+: { ports: ports } } },
      // **Note:** This function merges passed data with existing values
      withPortsMixin(ports): { compactor+: { service+: { ports+: ports } } },
      // Kubernetes service type
      //
      // Default: `"ClusterIP"`
      withType(type): { compactor+: { service+: { type: type } } },
    },
    serviceAccount: {
      // Annotations for Thanos Compactor Service Account
      withAnnotations(annotations): { compactor+: { serviceAccount+: { annotations: annotations } } },
      // Annotations for Thanos Compactor Service Account
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { compactor+: { serviceAccount+: { annotations+: annotations } } },
      // Enable/disable auto mounting of the service account token
      //
      // Default: `false`
      withAutomountServiceAccountToken(automountServiceAccountToken): { compactor+: { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } } },
      // Specifies whether a ServiceAccount should be created
      //
      // Default: `true`
      withCreate(create): { compactor+: { serviceAccount+: { create: create } } },
      // Name of the service account to use. If not set and create is true, a name is generated using the fullname template.
      //
      // Default: `""`
      withName(name): { compactor+: { serviceAccount+: { name: name } } },
    },
    startupProbe: {
      // Enable startupProbe on Thanos Compactor containers
      //
      // Default: `false`
      withEnabled(enabled): { compactor+: { startupProbe+: { enabled: enabled } } },
      // Failure threshold for startupProbe
      //
      // Default: `15`
      withFailureThreshold(failureThreshold): { compactor+: { startupProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for startupProbe
      //
      // Default: `5`
      withInitialDelaySeconds(initialDelaySeconds): { compactor+: { startupProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for startupProbe
      //
      // Default: `5`
      withPeriodSeconds(periodSeconds): { compactor+: { startupProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for startupProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { compactor+: { startupProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for startupProbe
      //
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { compactor+: { startupProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    updateStrategy: {
      // Update strategy type for Thanos Compactor replicas
      //
      // Default: `"Recreate"`
      withType(type): { compactor+: { updateStrategy+: { type: type } } },
    },
    // Thanos Compactor affinity for pod assignment
    withAffinity(affinity): { compactor+: { affinity: affinity } },
    // Thanos Compactor affinity for pod assignment
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { compactor+: { affinity+: affinity } },
    // Override default container args (useful when using custom images)
    withArgs(args): { compactor+: { args: if std.isArray(v=args) then args else [args] } },
    // Override default container args (useful when using custom images)
    //
    // **Note:** This function appends passed data to existing values
    withArgsMixin(args): { compactor+: { args+: if std.isArray(v=args) then args else [args] } },
    // Enable/disable auto mounting of the service account token only for the deployment
    //
    // Default: `true`
    withAutomountServiceAccountToken(automountServiceAccountToken): { compactor+: { automountServiceAccountToken: automountServiceAccountToken } },
    // Override default container command (useful when using custom images)
    withCommand(command): { compactor+: { command: if std.isArray(v=command) then command else [command] } },
    // Override default container command (useful when using custom images)
    //
    // **Note:** This function appends passed data to existing values
    withCommandMixin(command): { compactor+: { command+: if std.isArray(v=command) then command else [command] } },
    // Number of goroutines to use when compacting groups.
    //
    // Default: `1`
    withConcurrency(concurrency): { compactor+: { concurrency: concurrency } },
    // Minimum age of fresh (non-compacted) blocks before they are being processed
    //
    // Default: `"30m"`
    withConsistencyDelay(consistencyDelay): { compactor+: { consistencyDelay: consistencyDelay } },
    withContainerPorts(containerPorts): { compactor+: { containerPorts: containerPorts } },
    // **Note:** This function merges passed data with existing values
    withContainerPortsMixin(containerPorts): { compactor+: { containerPorts+: containerPorts } },
    withContainerSecurityContext(containerSecurityContext): { compactor+: { containerSecurityContext: containerSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { compactor+: { containerSecurityContext+: containerSecurityContext } },
    withCronJob(cronJob): { compactor+: { cronJob: cronJob } },
    // **Note:** This function merges passed data with existing values
    withCronJobMixin(cronJob): { compactor+: { cronJob+: cronJob } },
    // Custom livenessProbe that overrides the default one
    withCustomLivenessProbe(customLivenessProbe): { compactor+: { customLivenessProbe: customLivenessProbe } },
    // Custom livenessProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomLivenessProbeMixin(customLivenessProbe): { compactor+: { customLivenessProbe+: customLivenessProbe } },
    // Custom readinessProbe that overrides the default one
    withCustomReadinessProbe(customReadinessProbe): { compactor+: { customReadinessProbe: customReadinessProbe } },
    // Custom readinessProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomReadinessProbeMixin(customReadinessProbe): { compactor+: { customReadinessProbe+: customReadinessProbe } },
    // Custom startupProbe that overrides the default one
    withCustomStartupProbe(customStartupProbe): { compactor+: { customStartupProbe: customStartupProbe } },
    // Custom startupProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomStartupProbeMixin(customStartupProbe): { compactor+: { customStartupProbe+: customStartupProbe } },
    // Thanos Compactor data directory
    //
    // Default: `"/data"`
    withDataDir(dataDir): { compactor+: { dataDir: dataDir } },
    // Deployment pod DNS config
    withDnsConfig(dnsConfig): { compactor+: { dnsConfig: dnsConfig } },
    // Deployment pod DNS config
    //
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { compactor+: { dnsConfig+: dnsConfig } },
    // Deployment pod DNS policy
    //
    // Default: `""`
    withDnsPolicy(dnsPolicy): { compactor+: { dnsPolicy: dnsPolicy } },
    // Enable/disable Thanos Compactor component
    //
    // Default: `false`
    withEnabled(enabled): { compactor+: { enabled: enabled } },
    // Extra environment variables for Thanos Compactor container
    withExtraEnvVars(extraEnvVars): { compactor+: { extraEnvVars: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Name of existing ConfigMap containing extra env vars for Thanos Compactor nodes
    //
    // Default: `""`
    withExtraEnvVarsCM(extraEnvVarsCM): { compactor+: { extraEnvVarsCM: extraEnvVarsCM } },
    // Extra environment variables for Thanos Compactor container
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvVarsMixin(extraEnvVars): { compactor+: { extraEnvVars+: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Name of existing Secret containing extra env vars for Thanos Compactor nodes
    //
    // Default: `""`
    withExtraEnvVarsSecret(extraEnvVarsSecret): { compactor+: { extraEnvVarsSecret: extraEnvVarsSecret } },
    // Extra Flags to passed to Thanos Compactor
    withExtraFlags(extraFlags): { compactor+: { extraFlags: if std.isArray(v=extraFlags) then extraFlags else [extraFlags] } },
    // Extra Flags to passed to Thanos Compactor
    //
    // **Note:** This function appends passed data to existing values
    withExtraFlagsMixin(extraFlags): { compactor+: { extraFlags+: if std.isArray(v=extraFlags) then extraFlags else [extraFlags] } },
    // Extra volume mounts to add to the compactor container
    withExtraVolumeMounts(extraVolumeMounts): { compactor+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Extra volume mounts to add to the compactor container
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { compactor+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Extra volumes to add to Thanos Compactor
    withExtraVolumes(extraVolumes): { compactor+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Extra volumes to add to Thanos Compactor
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { compactor+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Deployment pod host aliases
    withHostAliases(hostAliases): { compactor+: { hostAliases: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    // Deployment pod host aliases
    //
    // **Note:** This function appends passed data to existing values
    withHostAliasesMixin(hostAliases): { compactor+: { hostAliases+: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    withIngress(ingress): { compactor+: { ingress: ingress } },
    // **Note:** This function merges passed data with existing values
    withIngressMixin(ingress): { compactor+: { ingress+: ingress } },
    // Add additional init containers to the Thanos Compactor pods
    withInitContainers(initContainers): { compactor+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Add additional init containers to the Thanos Compactor pods
    //
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { compactor+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // for the Thanos Compactor container(s) to automate configuration before or after startup
    withLifecycleHooks(lifecycleHooks): { compactor+: { lifecycleHooks: lifecycleHooks } },
    // for the Thanos Compactor container(s) to automate configuration before or after startup
    //
    // **Note:** This function merges passed data with existing values
    withLifecycleHooksMixin(lifecycleHooks): { compactor+: { lifecycleHooks+: lifecycleHooks } },
    withLivenessProbe(livenessProbe): { compactor+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { compactor+: { livenessProbe+: livenessProbe } },
    // Thanos Compactor log format
    //
    // Default: `"logfmt"`
    withLogFormat(logFormat): { compactor+: { logFormat: logFormat } },
    // Thanos Compactor log level
    //
    // Default: `"info"`
    withLogLevel(logLevel): { compactor+: { logLevel: logLevel } },
    withNetworkPolicy(networkPolicy): { compactor+: { networkPolicy: networkPolicy } },
    // **Note:** This function merges passed data with existing values
    withNetworkPolicyMixin(networkPolicy): { compactor+: { networkPolicy+: networkPolicy } },
    withNodeAffinityPreset(nodeAffinityPreset): { compactor+: { nodeAffinityPreset: nodeAffinityPreset } },
    // **Note:** This function merges passed data with existing values
    withNodeAffinityPresetMixin(nodeAffinityPreset): { compactor+: { nodeAffinityPreset+: nodeAffinityPreset } },
    // Thanos Compactor node labels for pod assignment
    withNodeSelector(nodeSelector): { compactor+: { nodeSelector: nodeSelector } },
    // Thanos Compactor node labels for pod assignment
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { compactor+: { nodeSelector+: nodeSelector } },
    withPersistence(persistence): { compactor+: { persistence: persistence } },
    // **Note:** This function merges passed data with existing values
    withPersistenceMixin(persistence): { compactor+: { persistence+: persistence } },
    // Thanos Compactor pod affinity preset
    //
    // Default: `""`
    withPodAffinityPreset(podAffinityPreset): { compactor+: { podAffinityPreset: podAffinityPreset } },
    // Annotations for Thanos Compactor pods
    withPodAnnotations(podAnnotations): { compactor+: { podAnnotations: podAnnotations } },
    // Annotations for Thanos Compactor pods
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { compactor+: { podAnnotations+: podAnnotations } },
    // Thanos Compactor pod anti-affinity preset. Ignored if `compactor.affinity` is set. Allowed values: `soft` or `hard`
    //
    // Default: `"soft"`
    withPodAntiAffinityPreset(podAntiAffinityPreset): { compactor+: { podAntiAffinityPreset: podAntiAffinityPreset } },
    // Thanos Compactor pod labels
    withPodLabels(podLabels): { compactor+: { podLabels: podLabels } },
    // Thanos Compactor pod labels
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { compactor+: { podLabels+: podLabels } },
    withPodSecurityContext(podSecurityContext): { compactor+: { podSecurityContext: podSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { compactor+: { podSecurityContext+: podSecurityContext } },
    // Thanos Compactor priorityClassName
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { compactor+: { priorityClassName: priorityClassName } },
    withReadinessProbe(readinessProbe): { compactor+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { compactor+: { readinessProbe+: readinessProbe } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    withResources(resources): { compactor+: { resources: resources } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { compactor+: { resources+: resources } },
    // Set container resources according to one common preset (allowed values: none, nano, micro, small, medium, large, xlarge, 2xlarge). This is ignored if compactor.resources is set (compactor.resources is recommended for production).
    //
    // Default: `"nano"`
    withResourcesPreset(resourcesPreset): { compactor+: { resourcesPreset: resourcesPreset } },
    // Compactor container restart policy.
    //
    // Default: `""`
    withRestartPolicy(restartPolicy): { compactor+: { restartPolicy: restartPolicy } },
    // Resolution and Retention flag
    //
    // Default: `"10y"`
    withRetentionResolution1h(retentionResolution1h): { compactor+: { retentionResolution1h: retentionResolution1h } },
    // Resolution and Retention flag
    //
    // Default: `"30d"`
    withRetentionResolution5m(retentionResolution5m): { compactor+: { retentionResolution5m: retentionResolution5m } },
    // Resolution and Retention flag
    //
    // Default: `"30d"`
    withRetentionResolutionRaw(retentionResolutionRaw): { compactor+: { retentionResolutionRaw: retentionResolutionRaw } },
    // The number of old history to retain to allow rollback
    //
    // Default: `10`
    withRevisionHistoryLimit(revisionHistoryLimit): { compactor+: { revisionHistoryLimit: revisionHistoryLimit } },
    // Name of the k8s scheduler (other than default) for Thanos Compactor pods
    //
    // Default: `""`
    withSchedulerName(schedulerName): { compactor+: { schedulerName: schedulerName } },
    withService(service): { compactor+: { service: service } },
    withServiceAccount(serviceAccount): { compactor+: { serviceAccount: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { compactor+: { serviceAccount+: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { compactor+: { service+: service } },
    // Extra containers running as sidecars to Thanos Compactor pods
    withSidecars(sidecars): { compactor+: { sidecars: if std.isArray(v=sidecars) then sidecars else [sidecars] } },
    // Extra containers running as sidecars to Thanos Compactor pods
    //
    // **Note:** This function appends passed data to existing values
    withSidecarsMixin(sidecars): { compactor+: { sidecars+: if std.isArray(v=sidecars) then sidecars else [sidecars] } },
    withStartupProbe(startupProbe): { compactor+: { startupProbe: startupProbe } },
    // **Note:** This function merges passed data with existing values
    withStartupProbeMixin(startupProbe): { compactor+: { startupProbe+: startupProbe } },
    // Thanos Compactor tolerations for pod assignment
    withTolerations(tolerations): { compactor+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Thanos Compactor tolerations for pod assignment
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { compactor+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Topology Spread Constraints for Thanos Compactor pods assignment spread across your cluster among failure-domains
    withTopologySpreadConstraints(topologySpreadConstraints): { compactor+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Topology Spread Constraints for Thanos Compactor pods assignment spread across your cluster among failure-domains
    //
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { compactor+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    withUpdateStrategy(updateStrategy): { compactor+: { updateStrategy: updateStrategy } },
    // **Note:** This function merges passed data with existing values
    withUpdateStrategyMixin(updateStrategy): { compactor+: { updateStrategy+: updateStrategy } },
  },
  global: {
    compatibility: {
      openshift: {
        // Adapt the securityContext sections of the deployment to make them compatible with Openshift restricted-v2 SCC: remove runAsUser, runAsGroup and fsGroup and let the platform use their allowed default IDs. Possible values: auto (apply if the detected running cluster is Openshift), force (perform the adaptation always), disabled (do not perform adaptation)
        //
        // Default: `"auto"`
        withAdaptSecurityContext(adaptSecurityContext): { global+: { compatibility+: { openshift+: { adaptSecurityContext: adaptSecurityContext } } } },
      },
      withOpenshift(openshift): { global+: { compatibility+: { openshift: openshift } } },
      // **Note:** This function merges passed data with existing values
      withOpenshiftMixin(openshift): { global+: { compatibility+: { openshift+: openshift } } },
    },
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { global+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    security: {
      // Allows skipping image verification
      //
      // Default: `false`
      withAllowInsecureImages(allowInsecureImages): { global+: { security+: { allowInsecureImages: allowInsecureImages } } },
    },
    withCompatibility(compatibility): { global+: { compatibility: compatibility } },
    // **Note:** This function merges passed data with existing values
    withCompatibilityMixin(compatibility): { global+: { compatibility+: compatibility } },
    // Global default StorageClass for Persistent Volume(s)
    //
    // Default: `""`
    withDefaultStorageClass(defaultStorageClass): { global+: { defaultStorageClass: defaultStorageClass } },
    // Global Docker registry secret names as an array
    withImagePullSecrets(imagePullSecrets): { global+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Global Docker registry secret names as an array
    //
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { global+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Global Docker image registry
    //
    // Default: `""`
    withImageRegistry(imageRegistry): { global+: { imageRegistry: imageRegistry } },
    withSecurity(security): { global+: { security: security } },
    // **Note:** This function merges passed data with existing values
    withSecurityMixin(security): { global+: { security+: security } },
  },
  https: {
    // Create self-signed TLS certificates.
    //
    // Default: `false`
    withAutoGenerated(autoGenerated): { https+: { autoGenerated: autoGenerated } },
    // (Optional, used for client) CA Certificate for Thanos HTTPS - ignored if existingSecret is provided
    //
    // Default: `""`
    withCa(ca): { https+: { ca: ca } },
    // ##
    //
    // Default: `"ca.crt"`
    withCaFilename(caFilename): { https+: { caFilename: caFilename } },
    // TLS Certificate for Thanos HTTPS - ignored if existingSecret is provided
    //
    // Default: `""`
    withCert(cert): { https+: { cert: cert } },
    // ##
    //
    // Default: `"tls.crt"`
    withCertFilename(certFilename): { https+: { certFilename: certFilename } },
    // Server policy for client authentication using certificates. Maps to ClientAuth Policies.
    //
    // Default: `""`
    withClientAuthType(clientAuthType): { https+: { clientAuthType: clientAuthType } },
    // Set to true to enable HTTPS. Requires a secret containing the certificate and key.
    //
    // Default: `false`
    withEnabled(enabled): { https+: { enabled: enabled } },
    // Existing secret containing your own server key and certificate
    //
    // Default: `""`
    withExistingSecret(existingSecret): { https+: { existingSecret: existingSecret } },
    // Extra tls_server_config options
    withExtraTlsServerConfig(extraTlsServerConfig): { https+: { extraTlsServerConfig: extraTlsServerConfig } },
    // Extra tls_server_config options
    //
    // **Note:** This function merges passed data with existing values
    withExtraTlsServerConfigMixin(extraTlsServerConfig): { https+: { extraTlsServerConfig+: extraTlsServerConfig } },
    // TLS Key for Thanos HTTPS - ignored if existingSecret is provided
    //
    // Default: `""`
    withKey(key): { https+: { key: key } },
    // ##
    //
    // Default: `"tls.key"`
    withKeyFilename(keyFilename): { https+: { keyFilename: keyFilename } },
  },
  image: {
    // Transforms each element using the function f.
    mapPullSecrets(f): { image+: { pullSecrets: std.map(f, super.pullSecrets) } },
    // Thanos image digest in the way sha256:aa.... Please note this parameter, if set, will override the tag
    //
    // Default: `""`
    withDigest(digest): { image+: { digest: digest } },
    // Thanos image pull policy
    //
    // Default: `"IfNotPresent"`
    withPullPolicy(pullPolicy): { image+: { pullPolicy: pullPolicy } },
    // Specify docker-registry secret names as an array
    withPullSecrets(pullSecrets): { image+: { pullSecrets: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } },
    // Specify docker-registry secret names as an array
    //
    // **Note:** This function appends passed data to existing values
    withPullSecretsMixin(pullSecrets): { image+: { pullSecrets+: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } },
    // [default: REGISTRY_NAME] Thanos image registry
    //
    // Default: `"docker.io"`
    withRegistry(registry): { image+: { registry: registry } },
    // [default: REPOSITORY_NAME/thanos] Thanos image repository
    //
    // Default: `"bitnami/thanos"`
    withRepository(repository): { image+: { repository: repository } },
    // Default: `"0.39.2-debian-12-r1"`
    withTag(tag): { image+: { tag: tag } },
  },
  // Transforms each element using the function f.
  mapExistingObjstoreSecretItems(f): { existingObjstoreSecretItems: std.map(f, super.existingObjstoreSecretItems) },
  // Transforms each element using the function f.
  mapExtraDeploy(f): { extraDeploy: std.map(f, super.extraDeploy) },
  metrics: {
    prometheusRule: {
      default: {
        // would create all default prometheus alerts
        //
        // Default: `false`
        withCreate(create): { metrics+: { prometheusRule+: { default+: { create: create } } } },
        // disable one specific prometheus alert rule
        withDisabled(disabled): { metrics+: { prometheusRule+: { default+: { disabled: disabled } } } },
        // disable one specific prometheus alert rule
        //
        // **Note:** This function merges passed data with existing values
        withDisabledMixin(disabled): { metrics+: { prometheusRule+: { default+: { disabled+: disabled } } } },
        // Allows the customization of the thanos-sidecar job name to use in the sidecar prometheus alerts
        //
        // Default: `".*thanos-sidecar.*"`
        withSidecarJobRegex(sidecarJobRegex): { metrics+: { prometheusRule+: { default+: { sidecarJobRegex: sidecarJobRegex } } } },
      },
      // Transforms each element using the function f.
      mapGroups(f): { metrics+: { prometheusRule+: { groups: std.map(f, super.groups) } } },
      // Additional labels for the prometheusRule
      withAdditionalLabels(additionalLabels): { metrics+: { prometheusRule+: { additionalLabels: additionalLabels } } },
      // Additional labels for the prometheusRule
      //
      // **Note:** This function merges passed data with existing values
      withAdditionalLabelsMixin(additionalLabels): { metrics+: { prometheusRule+: { additionalLabels+: additionalLabels } } },
      withDefault(default): { metrics+: { prometheusRule+: { default: default } } },
      // **Note:** This function merges passed data with existing values
      withDefaultMixin(default): { metrics+: { prometheusRule+: { default+: default } } },
      // If `true`, creates a Prometheus Operator PrometheusRule (also requires `metrics.enabled` to be `true`)
      //
      // Default: `false`
      withEnabled(enabled): { metrics+: { prometheusRule+: { enabled: enabled } } },
      // Prometheus Rule Groups for Thanos components
      withGroups(groups): { metrics+: { prometheusRule+: { groups: if std.isArray(v=groups) then groups else [groups] } } },
      // Prometheus Rule Groups for Thanos components
      //
      // **Note:** This function appends passed data to existing values
      withGroupsMixin(groups): { metrics+: { prometheusRule+: { groups+: if std.isArray(v=groups) then groups else [groups] } } },
      // Namespace in which the PrometheusRule CRD is created
      //
      // Default: `""`
      withNamespace(namespace): { metrics+: { prometheusRule+: { namespace: namespace } } },
      // Prefix for runbook URLs. Use this to override the first part of the runbookURLs that is common to all rules
      //
      // Default: `"https://github.com/thanos-io/thanos/tree/main/mixin/runbook.md#alert-name-"`
      withRunbookUrl(runbookUrl): { metrics+: { prometheusRule+: { runbookUrl: runbookUrl } } },
    },
    serviceMonitor: {
      // Transforms each element using the function f.
      mapMetricRelabelings(f): { metrics+: { serviceMonitor+: { metricRelabelings: std.map(f, super.metricRelabelings) } } },
      // Transforms each element using the function f.
      mapRelabelings(f): { metrics+: { serviceMonitor+: { relabelings: std.map(f, super.relabelings) } } },
      // Specify if a ServiceMonitor will be deployed for Prometheus Operator
      //
      // Default: `false`
      withEnabled(enabled): { metrics+: { serviceMonitor+: { enabled: enabled } } },
      // Any extra parameter to be added to the endpoint configured in the ServiceMonitor
      withExtraParameters(extraParameters): { metrics+: { serviceMonitor+: { extraParameters: extraParameters } } },
      // Any extra parameter to be added to the endpoint configured in the ServiceMonitor
      //
      // **Note:** This function merges passed data with existing values
      withExtraParametersMixin(extraParameters): { metrics+: { serviceMonitor+: { extraParameters+: extraParameters } } },
      // How frequently to scrape metrics
      //
      // Default: `""`
      withInterval(interval): { metrics+: { serviceMonitor+: { interval: interval } } },
      // The name of the label on the target service to use as the job name in Prometheus
      //
      // Default: `""`
      withJobLabel(jobLabel): { metrics+: { serviceMonitor+: { jobLabel: jobLabel } } },
      // Extra labels for the ServiceMonitor
      withLabels(labels): { metrics+: { serviceMonitor+: { labels: labels } } },
      // Extra labels for the ServiceMonitor
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { metrics+: { serviceMonitor+: { labels+: labels } } },
      // [array] Specify additional relabeling of metrics
      withMetricRelabelings(metricRelabelings): { metrics+: { serviceMonitor+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      // [array] Specify additional relabeling of metrics
      //
      // **Note:** This function appends passed data to existing values
      withMetricRelabelingsMixin(metricRelabelings): { metrics+: { serviceMonitor+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      // Namespace in which Prometheus is running
      //
      // Default: `""`
      withNamespace(namespace): { metrics+: { serviceMonitor+: { namespace: namespace } } },
      // [array] Specify general relabeling
      withRelabelings(relabelings): { metrics+: { serviceMonitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      // [array] Specify general relabeling
      //
      // **Note:** This function appends passed data to existing values
      withRelabelingsMixin(relabelings): { metrics+: { serviceMonitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      // Timeout after which the scrape is ended
      //
      // Default: `""`
      withScrapeTimeout(scrapeTimeout): { metrics+: { serviceMonitor+: { scrapeTimeout: scrapeTimeout } } },
      // Prometheus instance selector labels
      withSelector(selector): { metrics+: { serviceMonitor+: { selector: selector } } },
      // Prometheus instance selector labels
      //
      // **Note:** This function merges passed data with existing values
      withSelectorMixin(selector): { metrics+: { serviceMonitor+: { selector+: selector } } },
    },
    // Enable the export of Prometheus metrics
    //
    // Default: `false`
    withEnabled(enabled): { metrics+: { enabled: enabled } },
    withPrometheusRule(prometheusRule): { metrics+: { prometheusRule: prometheusRule } },
    // **Note:** This function merges passed data with existing values
    withPrometheusRuleMixin(prometheusRule): { metrics+: { prometheusRule+: prometheusRule } },
    withServiceMonitor(serviceMonitor): { metrics+: { serviceMonitor: serviceMonitor } },
    // **Note:** This function merges passed data with existing values
    withServiceMonitorMixin(serviceMonitor): { metrics+: { serviceMonitor+: serviceMonitor } },
  },
  minio: {
    auth: {
      // Password for MinIO&reg; root user
      //
      // Default: `""`
      withRootPassword(rootPassword): { minio+: { auth+: { rootPassword: rootPassword } } },
      // MinIO&reg; root username
      //
      // Default: `"admin"`
      withRootUser(rootUser): { minio+: { auth+: { rootUser: rootUser } } },
    },
    console: {
      // Enable MinIO&reg; Console
      //
      // Default: `false`
      withEnabled(enabled): { minio+: { console+: { enabled: enabled } } },
    },
    withAuth(auth): { minio+: { auth: auth } },
    // **Note:** This function merges passed data with existing values
    withAuthMixin(auth): { minio+: { auth+: auth } },
    withConsole(console): { minio+: { console: console } },
    // **Note:** This function merges passed data with existing values
    withConsoleMixin(console): { minio+: { console+: console } },
    // Comma, semi-colon or space separated list of MinIO&reg; buckets to create
    //
    // Default: `"thanos"`
    withDefaultBuckets(defaultBuckets): { minio+: { defaultBuckets: defaultBuckets } },
    // Enable/disable MinIO&reg; chart installation
    //
    // Default: `false`
    withEnabled(enabled): { minio+: { enabled: enabled } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    withResources(resources): { minio+: { resources: resources } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { minio+: { resources+: resources } },
    // Set container resources according to one common preset (allowed values: none, nano, small, medium, large, xlarge, 2xlarge). This is ignored if resources is set (resources is recommended for production).
    //
    // Default: `"micro"`
    withResourcesPreset(resourcesPreset): { minio+: { resourcesPreset: resourcesPreset } },
  },
  query: {
    autoscaling: {
      // Transforms each element using the function f.
      mapTargetPodMetrics(f): { query+: { autoscaling+: { targetPodMetrics: std.map(f, super.targetPodMetrics) } } },
      // HPA Behavior
      withBehavior(behavior): { query+: { autoscaling+: { behavior: behavior } } },
      // HPA Behavior
      //
      // **Note:** This function merges passed data with existing values
      withBehaviorMixin(behavior): { query+: { autoscaling+: { behavior+: behavior } } },
      // Enable autoscaling for Thanos Query
      //
      // Default: `false`
      withEnabled(enabled): { query+: { autoscaling+: { enabled: enabled } } },
      // Maximum number of Thanos Query replicas
      //
      // Default: `""`
      withMaxReplicas(maxReplicas): { query+: { autoscaling+: { maxReplicas: maxReplicas } } },
      // Minimum number of Thanos Query replicas
      //
      // Default: `""`
      withMinReplicas(minReplicas): { query+: { autoscaling+: { minReplicas: minReplicas } } },
      // Target CPU utilization percentage
      //
      // Default: `""`
      withTargetCPU(targetCPU): { query+: { autoscaling+: { targetCPU: targetCPU } } },
      // Target Memory utilization percentage
      //
      // Default: `""`
      withTargetMemory(targetMemory): { query+: { autoscaling+: { targetMemory: targetMemory } } },
      // [array] List of custom pod metrics name and averageValue to evaluate for scaling
      withTargetPodMetrics(targetPodMetrics): { query+: { autoscaling+: { targetPodMetrics: if std.isArray(v=targetPodMetrics) then targetPodMetrics else [targetPodMetrics] } } },
      // [array] List of custom pod metrics name and averageValue to evaluate for scaling
      //
      // **Note:** This function appends passed data to existing values
      withTargetPodMetricsMixin(targetPodMetrics): { query+: { autoscaling+: { targetPodMetrics+: if std.isArray(v=targetPodMetrics) then targetPodMetrics else [targetPodMetrics] } } },
    },
    containerPorts: {
      // HTTP container port
      //
      // Default: `10901`
      withGrpc(grpc): { query+: { containerPorts+: { grpc: grpc } } },
      // HTTP container port
      //
      // Default: `10902`
      withHttp(http): { query+: { containerPorts+: { http: http } } },
    },
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { query+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        // List of capabilities to be dropped
        withDrop(drop): { query+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // List of capabilities to be dropped
        //
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { query+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      seccompProfile: {
        // Set container's Security Context seccomp profile
        //
        // Default: `"RuntimeDefault"`
        withType(type): { query+: { containerSecurityContext+: { seccompProfile+: { type: type } } } },
      },
      // Set container's Security Context allowPrivilegeEscalation
      //
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { query+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { query+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { query+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Enabled containers' Security Context
      //
      // Default: `true`
      withEnabled(enabled): { query+: { containerSecurityContext+: { enabled: enabled } } },
      // Set container's Security Context privileged
      //
      // Default: `false`
      withPrivileged(privileged): { query+: { containerSecurityContext+: { privileged: privileged } } },
      // Set container's Security Context readOnlyRootFilesystem
      //
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { query+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      // Set containers' Security Context runAsGroup
      //
      // Default: `1001`
      withRunAsGroup(runAsGroup): { query+: { containerSecurityContext+: { runAsGroup: runAsGroup } } },
      // Set container's Security Context runAsNonRoot
      //
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { query+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } },
      // Set containers' Security Context runAsUser
      //
      // Default: `1001`
      withRunAsUser(runAsUser): { query+: { containerSecurityContext+: { runAsUser: runAsUser } } },
      // [object,nullable] Set SELinux options in container
      withSeLinuxOptions(seLinuxOptions): { query+: { containerSecurityContext+: { seLinuxOptions: seLinuxOptions } } },
      // [object,nullable] Set SELinux options in container
      //
      // **Note:** This function merges passed data with existing values
      withSeLinuxOptionsMixin(seLinuxOptions): { query+: { containerSecurityContext+: { seLinuxOptions+: seLinuxOptions } } },
      withSeccompProfile(seccompProfile): { query+: { containerSecurityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { query+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } },
    },
    dnsDiscovery: {
      // Enable store APIs discovery via DNS
      //
      // Default: `true`
      withEnabled(enabled): { query+: { dnsDiscovery+: { enabled: enabled } } },
      // Sidecars namespace to discover them using DNS discovery
      //
      // Default: `""`
      withSidecarsNamespace(sidecarsNamespace): { query+: { dnsDiscovery+: { sidecarsNamespace: sidecarsNamespace } } },
      // Sidecars service name to discover them using DNS discovery
      //
      // Default: `""`
      withSidecarsService(sidecarsService): { query+: { dnsDiscovery+: { sidecarsService: sidecarsService } } },
    },
    grpc: {
      client: {
        tls: {
          // Create self-signed TLS certificates. Currently only supports PEM certificates
          //
          // Default: `false`
          withAutoGenerated(autoGenerated): { query+: { grpc+: { client+: { tls+: { autoGenerated: autoGenerated } } } } },
          // TLS CA to verify clients against - ignored if existingSecret is provided
          //
          // Default: `""`
          withCa(ca): { query+: { grpc+: { client+: { tls+: { ca: ca } } } } },
          // TLS Certificate for GRPC server - ignored if existingSecret is provided
          //
          // Default: `""`
          withCert(cert): { query+: { grpc+: { client+: { tls+: { cert: cert } } } } },
          // Enable TLS encryption in the GRPC server
          //
          // Default: `false`
          withEnabled(enabled): { query+: { grpc+: { client+: { tls+: { enabled: enabled } } } } },
          // Existing secret containing your own TLS certificates
          withExistingSecret(existingSecret): { query+: { grpc+: { client+: { tls+: { existingSecret: existingSecret } } } } },
          // Existing secret containing your own TLS certificates
          //
          // **Note:** This function merges passed data with existing values
          withExistingSecretMixin(existingSecret): { query+: { grpc+: { client+: { tls+: { existingSecret+: existingSecret } } } } },
          // TLS Key for GRPC server - ignored if existingSecret is provided
          //
          // Default: `""`
          withKey(key): { query+: { grpc+: { client+: { tls+: { key: key } } } } },
        },
        // Server name to verify the hostname on the returned GRPC certificates
        //
        // Default: `""`
        withServerName(serverName): { query+: { grpc+: { client+: { serverName: serverName } } } },
        withTls(tls): { query+: { grpc+: { client+: { tls: tls } } } },
        // **Note:** This function merges passed data with existing values
        withTlsMixin(tls): { query+: { grpc+: { client+: { tls+: tls } } } },
      },
      server: {
        tls: {
          // Create self-signed TLS certificates. Currently only supports PEM certificates
          //
          // Default: `false`
          withAutoGenerated(autoGenerated): { query+: { grpc+: { server+: { tls+: { autoGenerated: autoGenerated } } } } },
          // TLS CA to verify clients against - ignored if existingSecret is provided
          //
          // Default: `""`
          withCa(ca): { query+: { grpc+: { server+: { tls+: { ca: ca } } } } },
          // TLS Certificate for GRPC server - ignored if existingSecret is provided
          //
          // Default: `""`
          withCert(cert): { query+: { grpc+: { server+: { tls+: { cert: cert } } } } },
          // Enable TLS client verification against provided CA
          //
          // Default: `true`
          withClientAuthEnabled(clientAuthEnabled): { query+: { grpc+: { server+: { tls+: { clientAuthEnabled: clientAuthEnabled } } } } },
          // Enable TLS encryption in the GRPC server
          //
          // Default: `false`
          withEnabled(enabled): { query+: { grpc+: { server+: { tls+: { enabled: enabled } } } } },
          // Existing secret containing your own TLS certificates
          withExistingSecret(existingSecret): { query+: { grpc+: { server+: { tls+: { existingSecret: existingSecret } } } } },
          // Existing secret containing your own TLS certificates
          //
          // **Note:** This function merges passed data with existing values
          withExistingSecretMixin(existingSecret): { query+: { grpc+: { server+: { tls+: { existingSecret+: existingSecret } } } } },
          // TLS Key for GRPC server - ignored if existingSecret is provided
          //
          // Default: `""`
          withKey(key): { query+: { grpc+: { server+: { tls+: { key: key } } } } },
        },
        withTls(tls): { query+: { grpc+: { server+: { tls: tls } } } },
        // **Note:** This function merges passed data with existing values
        withTlsMixin(tls): { query+: { grpc+: { server+: { tls+: tls } } } },
      },
      withClient(client): { query+: { grpc+: { client: client } } },
      // **Note:** This function merges passed data with existing values
      withClientMixin(client): { query+: { grpc+: { client+: client } } },
      withServer(server): { query+: { grpc+: { server: server } } },
      // **Note:** This function merges passed data with existing values
      withServerMixin(server): { query+: { grpc+: { server+: server } } },
    },
    ingress: {
      grpc: {
        // Transforms each element using the function f.
        mapExtraHosts(f): { query+: { ingress+: { grpc+: { extraHosts: std.map(f, super.extraHosts) } } } },
        // Transforms each element using the function f.
        mapExtraRules(f): { query+: { ingress+: { grpc+: { extraRules: std.map(f, super.extraRules) } } } },
        // Transforms each element using the function f.
        mapExtraTls(f): { query+: { ingress+: { grpc+: { extraTls: std.map(f, super.extraTls) } } } },
        // Transforms each element using the function f.
        mapSecrets(f): { query+: { ingress+: { grpc+: { secrets: std.map(f, super.secrets) } } } },
        // Additional annotations for the Ingress resource (GRPC). To enable certificate autogeneration, place here your cert-manager annotations.
        withAnnotations(annotations): { query+: { ingress+: { grpc+: { annotations: annotations } } } },
        // Additional annotations for the Ingress resource (GRPC). To enable certificate autogeneration, place here your cert-manager annotations.
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { query+: { ingress+: { grpc+: { annotations+: annotations } } } },
        // Override API Version (automatically detected if not set)
        //
        // Default: `""`
        withApiVersion(apiVersion): { query+: { ingress+: { grpc+: { apiVersion: apiVersion } } } },
        // Enable ingress controller resource (GRPC)
        //
        // Default: `false`
        withEnabled(enabled): { query+: { ingress+: { grpc+: { enabled: enabled } } } },
        // The list of additional hostnames to be covered with this ingress record.
        withExtraHosts(extraHosts): { query+: { ingress+: { grpc+: { extraHosts: if std.isArray(v=extraHosts) then extraHosts else [extraHosts] } } } },
        // The list of additional hostnames to be covered with this ingress record.
        //
        // **Note:** This function appends passed data to existing values
        withExtraHostsMixin(extraHosts): { query+: { ingress+: { grpc+: { extraHosts+: if std.isArray(v=extraHosts) then extraHosts else [extraHosts] } } } },
        // Additional rules to be covered with this ingress record
        withExtraRules(extraRules): { query+: { ingress+: { grpc+: { extraRules: if std.isArray(v=extraRules) then extraRules else [extraRules] } } } },
        // Additional rules to be covered with this ingress record
        //
        // **Note:** This function appends passed data to existing values
        withExtraRulesMixin(extraRules): { query+: { ingress+: { grpc+: { extraRules+: if std.isArray(v=extraRules) then extraRules else [extraRules] } } } },
        // The tls configuration for additional hostnames to be covered with this ingress record.
        withExtraTls(extraTls): { query+: { ingress+: { grpc+: { extraTls: if std.isArray(v=extraTls) then extraTls else [extraTls] } } } },
        // The tls configuration for additional hostnames to be covered with this ingress record.
        //
        // **Note:** This function appends passed data to existing values
        withExtraTlsMixin(extraTls): { query+: { ingress+: { grpc+: { extraTls+: if std.isArray(v=extraTls) then extraTls else [extraTls] } } } },
        // Default host for the ingress resource (GRPC)
        //
        // Default: `"thanos-grpc.local"`
        withHostname(hostname): { query+: { ingress+: { grpc+: { hostname: hostname } } } },
        // IngressClass that will be be used to implement the Ingress (Kubernetes 1.18+)
        //
        // Default: `""`
        withIngressClassName(ingressClassName): { query+: { ingress+: { grpc+: { ingressClassName: ingressClassName } } } },
        // Ingress Path
        //
        // Default: `"/"`
        withPath(path): { query+: { ingress+: { grpc+: { path: path } } } },
        // Ingress Path type
        //
        // Default: `"ImplementationSpecific"`
        withPathType(pathType): { query+: { ingress+: { grpc+: { pathType: pathType } } } },
        // Custom secretName for the ingress resource (GRPC)
        //
        // Default: `""`
        withSecretName(secretName): { query+: { ingress+: { grpc+: { secretName: secretName } } } },
        // If you're providing your own certificates, please use this to add the certificates as secrets
        withSecrets(secrets): { query+: { ingress+: { grpc+: { secrets: if std.isArray(v=secrets) then secrets else [secrets] } } } },
        // If you're providing your own certificates, please use this to add the certificates as secrets
        //
        // **Note:** This function appends passed data to existing values
        withSecretsMixin(secrets): { query+: { ingress+: { grpc+: { secrets+: if std.isArray(v=secrets) then secrets else [secrets] } } } },
        // Create a TLS secret for this ingress record using self-signed certificates generated by Helm
        //
        // Default: `false`
        withSelfSigned(selfSigned): { query+: { ingress+: { grpc+: { selfSigned: selfSigned } } } },
        // Enable TLS configuration for the hostname defined at `query.ingress.grpc.hostname` parameter
        //
        // Default: `false`
        withTls(tls): { query+: { ingress+: { grpc+: { tls: tls } } } },
      },
      // Transforms each element using the function f.
      mapExtraHosts(f): { query+: { ingress+: { extraHosts: std.map(f, super.extraHosts) } } },
      // Transforms each element using the function f.
      mapExtraRules(f): { query+: { ingress+: { extraRules: std.map(f, super.extraRules) } } },
      // Transforms each element using the function f.
      mapExtraTls(f): { query+: { ingress+: { extraTls: std.map(f, super.extraTls) } } },
      // Transforms each element using the function f.
      mapSecrets(f): { query+: { ingress+: { secrets: std.map(f, super.secrets) } } },
      // Additional annotations for the Ingress resource. To enable certificate autogeneration, place here your cert-manager annotations.
      withAnnotations(annotations): { query+: { ingress+: { annotations: annotations } } },
      // Additional annotations for the Ingress resource. To enable certificate autogeneration, place here your cert-manager annotations.
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { query+: { ingress+: { annotations+: annotations } } },
      // Force Ingress API version (automatically detected if not set)
      //
      // Default: `""`
      withApiVersion(apiVersion): { query+: { ingress+: { apiVersion: apiVersion } } },
      // Enable ingress controller resource
      //
      // Default: `false`
      withEnabled(enabled): { query+: { ingress+: { enabled: enabled } } },
      // The list of additional hostnames to be covered with this ingress record.
      withExtraHosts(extraHosts): { query+: { ingress+: { extraHosts: if std.isArray(v=extraHosts) then extraHosts else [extraHosts] } } },
      // The list of additional hostnames to be covered with this ingress record.
      //
      // **Note:** This function appends passed data to existing values
      withExtraHostsMixin(extraHosts): { query+: { ingress+: { extraHosts+: if std.isArray(v=extraHosts) then extraHosts else [extraHosts] } } },
      // Additional rules to be covered with this ingress record
      withExtraRules(extraRules): { query+: { ingress+: { extraRules: if std.isArray(v=extraRules) then extraRules else [extraRules] } } },
      // Additional rules to be covered with this ingress record
      //
      // **Note:** This function appends passed data to existing values
      withExtraRulesMixin(extraRules): { query+: { ingress+: { extraRules+: if std.isArray(v=extraRules) then extraRules else [extraRules] } } },
      // The tls configuration for additional hostnames to be covered with this ingress record.
      withExtraTls(extraTls): { query+: { ingress+: { extraTls: if std.isArray(v=extraTls) then extraTls else [extraTls] } } },
      // The tls configuration for additional hostnames to be covered with this ingress record.
      //
      // **Note:** This function appends passed data to existing values
      withExtraTlsMixin(extraTls): { query+: { ingress+: { extraTls+: if std.isArray(v=extraTls) then extraTls else [extraTls] } } },
      withGrpc(grpc): { query+: { ingress+: { grpc: grpc } } },
      // **Note:** This function merges passed data with existing values
      withGrpcMixin(grpc): { query+: { ingress+: { grpc+: grpc } } },
      // Default host for the ingress resource
      //
      // Default: `"thanos.local"`
      withHostname(hostname): { query+: { ingress+: { hostname: hostname } } },
      // IngressClass that will be be used to implement the Ingress (Kubernetes 1.18+)
      //
      // Default: `""`
      withIngressClassName(ingressClassName): { query+: { ingress+: { ingressClassName: ingressClassName } } },
      // Additional label for the Ingress resource.
      withLabels(labels): { query+: { ingress+: { labels: labels } } },
      // Additional label for the Ingress resource.
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { query+: { ingress+: { labels+: labels } } },
      // Ingress path
      //
      // Default: `"/"`
      withPath(path): { query+: { ingress+: { path: path } } },
      // Ingress path type
      //
      // Default: `"ImplementationSpecific"`
      withPathType(pathType): { query+: { ingress+: { pathType: pathType } } },
      // Custom secretName for the ingress resource
      //
      // Default: `""`
      withSecretName(secretName): { query+: { ingress+: { secretName: secretName } } },
      // If you're providing your own certificates, please use this to add the certificates as secrets
      withSecrets(secrets): { query+: { ingress+: { secrets: if std.isArray(v=secrets) then secrets else [secrets] } } },
      // If you're providing your own certificates, please use this to add the certificates as secrets
      //
      // **Note:** This function appends passed data to existing values
      withSecretsMixin(secrets): { query+: { ingress+: { secrets+: if std.isArray(v=secrets) then secrets else [secrets] } } },
      // Create a TLS secret for this ingress record using self-signed certificates generated by Helm
      //
      // Default: `false`
      withSelfSigned(selfSigned): { query+: { ingress+: { selfSigned: selfSigned } } },
      // Enable TLS configuration for the hostname defined at `query.ingress.hostname` parameter
      //
      // Default: `false`
      withTls(tls): { query+: { ingress+: { tls: tls } } },
    },
    livenessProbe: {
      // Enable livenessProbe on Thanos Query containers
      //
      // Default: `true`
      withEnabled(enabled): { query+: { livenessProbe+: { enabled: enabled } } },
      // Failure threshold for livenessProbe
      //
      // Default: `6`
      withFailureThreshold(failureThreshold): { query+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for livenessProbe
      //
      // Default: `30`
      withInitialDelaySeconds(initialDelaySeconds): { query+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for livenessProbe
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { query+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for livenessProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { query+: { livenessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for livenessProbe
      //
      // Default: `30`
      withTimeoutSeconds(timeoutSeconds): { query+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Transforms each element using the function f.
    mapArgs(f): { query+: { args: std.map(f, super.args) } },
    // Transforms each element using the function f.
    mapCommand(f): { query+: { command: std.map(f, super.command) } },
    // Transforms each element using the function f.
    mapExtraEnvVars(f): { query+: { extraEnvVars: std.map(f, super.extraEnvVars) } },
    // Transforms each element using the function f.
    mapExtraFlags(f): { query+: { extraFlags: std.map(f, super.extraFlags) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { query+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { query+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapHostAliases(f): { query+: { hostAliases: std.map(f, super.hostAliases) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { query+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapReplicaLabel(f): { query+: { replicaLabel: std.map(f, super.replicaLabel) } },
    // Transforms each element using the function f.
    mapSidecars(f): { query+: { sidecars: std.map(f, super.sidecars) } },
    // Transforms each element using the function f.
    mapStores(f): { query+: { stores: std.map(f, super.stores) } },
    // Transforms each element using the function f.
    mapTolerations(f): { query+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { query+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    networkPolicy: {
      // Transforms each element using the function f.
      mapExtraEgress(f): { query+: { networkPolicy+: { extraEgress: std.map(f, super.extraEgress) } } },
      // Transforms each element using the function f.
      mapExtraIngress(f): { query+: { networkPolicy+: { extraIngress: std.map(f, super.extraIngress) } } },
      // Don't require client label for connections
      //
      // Default: `true`
      withAllowExternal(allowExternal): { query+: { networkPolicy+: { allowExternal: allowExternal } } },
      // Allow the pod to access any range of port and all destinations.
      //
      // Default: `true`
      withAllowExternalEgress(allowExternalEgress): { query+: { networkPolicy+: { allowExternalEgress: allowExternalEgress } } },
      // Specifies whether a NetworkPolicy should be created
      //
      // Default: `true`
      withEnabled(enabled): { query+: { networkPolicy+: { enabled: enabled } } },
      // [array] Add extra ingress rules to the NetworkPolicy
      withExtraEgress(extraEgress): { query+: { networkPolicy+: { extraEgress: if std.isArray(v=extraEgress) then extraEgress else [extraEgress] } } },
      // [array] Add extra ingress rules to the NetworkPolicy
      //
      // **Note:** This function appends passed data to existing values
      withExtraEgressMixin(extraEgress): { query+: { networkPolicy+: { extraEgress+: if std.isArray(v=extraEgress) then extraEgress else [extraEgress] } } },
      // [array] Add extra ingress rules to the NetworkPolicy
      withExtraIngress(extraIngress): { query+: { networkPolicy+: { extraIngress: if std.isArray(v=extraIngress) then extraIngress else [extraIngress] } } },
      // [array] Add extra ingress rules to the NetworkPolicy
      //
      // **Note:** This function appends passed data to existing values
      withExtraIngressMixin(extraIngress): { query+: { networkPolicy+: { extraIngress+: if std.isArray(v=extraIngress) then extraIngress else [extraIngress] } } },
      // [object] Labels to match to allow traffic from other namespaces
      withIngressNSMatchLabels(ingressNSMatchLabels): { query+: { networkPolicy+: { ingressNSMatchLabels: ingressNSMatchLabels } } },
      // [object] Labels to match to allow traffic from other namespaces
      //
      // **Note:** This function merges passed data with existing values
      withIngressNSMatchLabelsMixin(ingressNSMatchLabels): { query+: { networkPolicy+: { ingressNSMatchLabels+: ingressNSMatchLabels } } },
      // [object] Pod labels to match to allow traffic from other namespaces
      withIngressNSPodMatchLabels(ingressNSPodMatchLabels): { query+: { networkPolicy+: { ingressNSPodMatchLabels: ingressNSPodMatchLabels } } },
      // [object] Pod labels to match to allow traffic from other namespaces
      //
      // **Note:** This function merges passed data with existing values
      withIngressNSPodMatchLabelsMixin(ingressNSPodMatchLabels): { query+: { networkPolicy+: { ingressNSPodMatchLabels+: ingressNSPodMatchLabels } } },
    },
    nodeAffinityPreset: {
      // Transforms each element using the function f.
      mapValues(f): { query+: { nodeAffinityPreset+: { values: std.map(f, super.values) } } },
      // Thanos Query node label key to match Ignored if `query.affinity` is set.
      //
      // Default: `""`
      withKey(key): { query+: { nodeAffinityPreset+: { key: key } } },
      // Thanos Query node affinity preset type. Ignored if `query.affinity` is set. Allowed values: `soft` or `hard`
      //
      // Default: `""`
      withType(type): { query+: { nodeAffinityPreset+: { type: type } } },
      // Thanos Query node label values to match. Ignored if `query.affinity` is set.
      withValues(values): { query+: { nodeAffinityPreset+: { values: if std.isArray(v=values) then values else [values] } } },
      // Thanos Query node label values to match. Ignored if `query.affinity` is set.
      //
      // **Note:** This function appends passed data to existing values
      withValuesMixin(values): { query+: { nodeAffinityPreset+: { values+: if std.isArray(v=values) then values else [values] } } },
    },
    pdb: {
      // Enable/disable a Pod Disruption Budget creation for Thanos Query
      //
      // Default: `true`
      withCreate(create): { query+: { pdb+: { create: create } } },
      // Maximum number/percentage of pods that may be made unavailable
      //
      // Default: `""`
      withMaxUnavailable(maxUnavailable): { query+: { pdb+: { maxUnavailable: maxUnavailable } } },
      // Minimum number/percentage of pods that should remain scheduled
      //
      // Default: `""`
      withMinAvailable(minAvailable): { query+: { pdb+: { minAvailable: minAvailable } } },
    },
    podSecurityContext: {
      // Transforms each element using the function f.
      mapSupplementalGroups(f): { query+: { podSecurityContext+: { supplementalGroups: std.map(f, super.supplementalGroups) } } },
      // Transforms each element using the function f.
      mapSysctls(f): { query+: { podSecurityContext+: { sysctls: std.map(f, super.sysctls) } } },
      // Enable security context for the Thanos Query pods
      //
      // Default: `true`
      withEnabled(enabled): { query+: { podSecurityContext+: { enabled: enabled } } },
      // Group ID for the filesystem used by Thanos Query pods
      //
      // Default: `1001`
      withFsGroup(fsGroup): { query+: { podSecurityContext+: { fsGroup: fsGroup } } },
      // Set filesystem group change policy
      //
      // Default: `"Always"`
      withFsGroupChangePolicy(fsGroupChangePolicy): { query+: { podSecurityContext+: { fsGroupChangePolicy: fsGroupChangePolicy } } },
      // Set filesystem extra groups
      withSupplementalGroups(supplementalGroups): { query+: { podSecurityContext+: { supplementalGroups: if std.isArray(v=supplementalGroups) then supplementalGroups else [supplementalGroups] } } },
      // Set filesystem extra groups
      //
      // **Note:** This function appends passed data to existing values
      withSupplementalGroupsMixin(supplementalGroups): { query+: { podSecurityContext+: { supplementalGroups+: if std.isArray(v=supplementalGroups) then supplementalGroups else [supplementalGroups] } } },
      // Set kernel settings using the sysctl interface
      withSysctls(sysctls): { query+: { podSecurityContext+: { sysctls: if std.isArray(v=sysctls) then sysctls else [sysctls] } } },
      // Set kernel settings using the sysctl interface
      //
      // **Note:** This function appends passed data to existing values
      withSysctlsMixin(sysctls): { query+: { podSecurityContext+: { sysctls+: if std.isArray(v=sysctls) then sysctls else [sysctls] } } },
    },
    rbac: {
      // Transforms each element using the function f.
      mapRules(f): { query+: { rbac+: { rules: std.map(f, super.rules) } } },
      // Create a ClusterRole and ClusterRoleBinding for the Thanos Query Service Account
      //
      // Default: `false`
      withCreate(create): { query+: { rbac+: { create: create } } },
      // Custom RBAC rules to set
      withRules(rules): { query+: { rbac+: { rules: if std.isArray(v=rules) then rules else [rules] } } },
      // Custom RBAC rules to set
      //
      // **Note:** This function appends passed data to existing values
      withRulesMixin(rules): { query+: { rbac+: { rules+: if std.isArray(v=rules) then rules else [rules] } } },
    },
    readinessProbe: {
      // Enable readinessProbe on Thanos Query containers
      //
      // Default: `true`
      withEnabled(enabled): { query+: { readinessProbe+: { enabled: enabled } } },
      // Failure threshold for readinessProbe
      //
      // Default: `6`
      withFailureThreshold(failureThreshold): { query+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for readinessProbe
      //
      // Default: `30`
      withInitialDelaySeconds(initialDelaySeconds): { query+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for readinessProbe
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { query+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for readinessProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { query+: { readinessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for readinessProbe
      //
      // Default: `30`
      withTimeoutSeconds(timeoutSeconds): { query+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    service: {
      headless: {
        // Annotations for the headless service.
        withAnnotations(annotations): { query+: { service+: { headless+: { annotations: annotations } } } },
        // Annotations for the headless service.
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { query+: { service+: { headless+: { annotations+: annotations } } } },
      },
      // Transforms each element using the function f.
      mapExtraPorts(f): { query+: { service+: { extraPorts: std.map(f, super.extraPorts) } } },
      // Transforms each element using the function f.
      mapIpFamilies(f): { query+: { service+: { ipFamilies: std.map(f, super.ipFamilies) } } },
      // Transforms each element using the function f.
      mapLoadBalancerSourceRanges(f): { query+: { service+: { loadBalancerSourceRanges: std.map(f, super.loadBalancerSourceRanges) } } },
      nodePorts: {
        // Specify the Thanos Query HTTP nodePort value for the LoadBalancer and NodePort service types
        //
        // Default: `""`
        withHttp(http): { query+: { service+: { nodePorts+: { http: http } } } },
      },
      ports: {
        // Thanos Query service HTTP port
        //
        // Default: `9090`
        withHttp(http): { query+: { service+: { ports+: { http: http } } } },
      },
      // Additional Headless service
      //
      // Default: `false`
      withAdditionalHeadless(additionalHeadless): { query+: { service+: { additionalHeadless: additionalHeadless } } },
      // Annotations for Thanos Query service
      withAnnotations(annotations): { query+: { service+: { annotations: annotations } } },
      // Annotations for Thanos Query service
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { query+: { service+: { annotations+: annotations } } },
      // Thanos Query service clusterIP IP
      //
      // Default: `""`
      withClusterIP(clusterIP): { query+: { service+: { clusterIP: clusterIP } } },
      // Thanos Query service externalTrafficPolicy
      //
      // Default: `"Cluster"`
      withExternalTrafficPolicy(externalTrafficPolicy): { query+: { service+: { externalTrafficPolicy: externalTrafficPolicy } } },
      // Extra ports to expose in the Thanos Query service
      withExtraPorts(extraPorts): { query+: { service+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // Extra ports to expose in the Thanos Query service
      //
      // **Note:** This function appends passed data to existing values
      withExtraPortsMixin(extraPorts): { query+: { service+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      withHeadless(headless): { query+: { service+: { headless: headless } } },
      // **Note:** This function merges passed data with existing values
      withHeadlessMixin(headless): { query+: { service+: { headless+: headless } } },
      // A list of IP families for the Service that should be supported, in the order in which they should be applied. Can be "IPv4" and/or "IPv6".
      withIpFamilies(ipFamilies): { query+: { service+: { ipFamilies: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } } },
      // A list of IP families for the Service that should be supported, in the order in which they should be applied. Can be "IPv4" and/or "IPv6".
      //
      // **Note:** This function appends passed data to existing values
      withIpFamiliesMixin(ipFamilies): { query+: { service+: { ipFamilies+: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } } },
      // Sets the IP family policy for the Service to be able to configure dual-stack; see [Configure dual-stack](https://kubernetes.io/docs/concepts/services-networking/dual-stack/#services).
      //
      // Default: `""`
      withIpFamilyPolicy(ipFamilyPolicy): { query+: { service+: { ipFamilyPolicy: ipFamilyPolicy } } },
      // Selector for Thanos Query service
      withLabelSelectorsOverride(labelSelectorsOverride): { query+: { service+: { labelSelectorsOverride: labelSelectorsOverride } } },
      // Selector for Thanos Query service
      //
      // **Note:** This function merges passed data with existing values
      withLabelSelectorsOverrideMixin(labelSelectorsOverride): { query+: { service+: { labelSelectorsOverride+: labelSelectorsOverride } } },
      // Labels for Thanos Query service
      withLabels(labels): { query+: { service+: { labels: labels } } },
      // Labels for Thanos Query service
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { query+: { service+: { labels+: labels } } },
      // Load balancer IP if service type is `LoadBalancer`
      //
      // Default: `""`
      withLoadBalancerIP(loadBalancerIP): { query+: { service+: { loadBalancerIP: loadBalancerIP } } },
      // Address that are allowed when service is LoadBalancer
      withLoadBalancerSourceRanges(loadBalancerSourceRanges): { query+: { service+: { loadBalancerSourceRanges: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } },
      // Address that are allowed when service is LoadBalancer
      //
      // **Note:** This function appends passed data to existing values
      withLoadBalancerSourceRangesMixin(loadBalancerSourceRanges): { query+: { service+: { loadBalancerSourceRanges+: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } },
      withNodePorts(nodePorts): { query+: { service+: { nodePorts: nodePorts } } },
      // **Note:** This function merges passed data with existing values
      withNodePortsMixin(nodePorts): { query+: { service+: { nodePorts+: nodePorts } } },
      withPorts(ports): { query+: { service+: { ports: ports } } },
      // **Note:** This function merges passed data with existing values
      withPortsMixin(ports): { query+: { service+: { ports+: ports } } },
      // Kubernetes service type
      //
      // Default: `"ClusterIP"`
      withType(type): { query+: { service+: { type: type } } },
    },
    serviceAccount: {
      // Annotations for Thanos Query Service Account
      withAnnotations(annotations): { query+: { serviceAccount+: { annotations: annotations } } },
      // Annotations for Thanos Query Service Account
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { query+: { serviceAccount+: { annotations+: annotations } } },
      // Enable/disable auto mounting of the service account token
      //
      // Default: `false`
      withAutomountServiceAccountToken(automountServiceAccountToken): { query+: { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } } },
      // Specifies whether a ServiceAccount should be created
      //
      // Default: `true`
      withCreate(create): { query+: { serviceAccount+: { create: create } } },
      // Name of the service account to use. If not set and create is true, a name is generated using the fullname template.
      //
      // Default: `""`
      withName(name): { query+: { serviceAccount+: { name: name } } },
    },
    serviceGrpc: {
      headless: {
        // Annotations for the headless service.
        withAnnotations(annotations): { query+: { serviceGrpc+: { headless+: { annotations: annotations } } } },
        // Annotations for the headless service.
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { query+: { serviceGrpc+: { headless+: { annotations+: annotations } } } },
      },
      // Transforms each element using the function f.
      mapExtraPorts(f): { query+: { serviceGrpc+: { extraPorts: std.map(f, super.extraPorts) } } },
      // Transforms each element using the function f.
      mapIpFamilies(f): { query+: { serviceGrpc+: { ipFamilies: std.map(f, super.ipFamilies) } } },
      // Transforms each element using the function f.
      mapLoadBalancerSourceRanges(f): { query+: { serviceGrpc+: { loadBalancerSourceRanges: std.map(f, super.loadBalancerSourceRanges) } } },
      nodePorts: {
        // Specify the Thanos Query GRPC nodePort value for the LoadBalancer and NodePort service types
        //
        // Default: `""`
        withGrpc(grpc): { query+: { serviceGrpc+: { nodePorts+: { grpc: grpc } } } },
      },
      ports: {
        // Thanos Query service GRPC port
        //
        // Default: `10901`
        withGrpc(grpc): { query+: { serviceGrpc+: { ports+: { grpc: grpc } } } },
      },
      // Additional Headless service
      //
      // Default: `false`
      withAdditionalHeadless(additionalHeadless): { query+: { serviceGrpc+: { additionalHeadless: additionalHeadless } } },
      // Annotations for Thanos Query service
      withAnnotations(annotations): { query+: { serviceGrpc+: { annotations: annotations } } },
      // Annotations for Thanos Query service
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { query+: { serviceGrpc+: { annotations+: annotations } } },
      // Thanos Query service clusterIP IP
      //
      // Default: `""`
      withClusterIP(clusterIP): { query+: { serviceGrpc+: { clusterIP: clusterIP } } },
      // Thanos Query service externalTrafficPolicy
      //
      // Default: `"Cluster"`
      withExternalTrafficPolicy(externalTrafficPolicy): { query+: { serviceGrpc+: { externalTrafficPolicy: externalTrafficPolicy } } },
      // Extra ports to expose in the Thanos Query service
      withExtraPorts(extraPorts): { query+: { serviceGrpc+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // Extra ports to expose in the Thanos Query service
      //
      // **Note:** This function appends passed data to existing values
      withExtraPortsMixin(extraPorts): { query+: { serviceGrpc+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      withHeadless(headless): { query+: { serviceGrpc+: { headless: headless } } },
      // **Note:** This function merges passed data with existing values
      withHeadlessMixin(headless): { query+: { serviceGrpc+: { headless+: headless } } },
      // A list of IP families for the Service that should be supported, in the order in which they should be applied. Can be "IPv4" and/or "IPv6".
      withIpFamilies(ipFamilies): { query+: { serviceGrpc+: { ipFamilies: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } } },
      // A list of IP families for the Service that should be supported, in the order in which they should be applied. Can be "IPv4" and/or "IPv6".
      //
      // **Note:** This function appends passed data to existing values
      withIpFamiliesMixin(ipFamilies): { query+: { serviceGrpc+: { ipFamilies+: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } } },
      // Sets the IP family policy for the Service to be able to configure dual-stack; see [Configure dual-stack](https://kubernetes.io/docs/concepts/services-networking/dual-stack/#services).
      //
      // Default: `""`
      withIpFamilyPolicy(ipFamilyPolicy): { query+: { serviceGrpc+: { ipFamilyPolicy: ipFamilyPolicy } } },
      // Selector for Thanos Query service
      withLabelSelectorsOverride(labelSelectorsOverride): { query+: { serviceGrpc+: { labelSelectorsOverride: labelSelectorsOverride } } },
      // Selector for Thanos Query service
      //
      // **Note:** This function merges passed data with existing values
      withLabelSelectorsOverrideMixin(labelSelectorsOverride): { query+: { serviceGrpc+: { labelSelectorsOverride+: labelSelectorsOverride } } },
      // Labels for Thanos Query service GRPC
      withLabels(labels): { query+: { serviceGrpc+: { labels: labels } } },
      // Labels for Thanos Query service GRPC
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { query+: { serviceGrpc+: { labels+: labels } } },
      // Load balancer IP if service type is `LoadBalancer`
      //
      // Default: `""`
      withLoadBalancerIP(loadBalancerIP): { query+: { serviceGrpc+: { loadBalancerIP: loadBalancerIP } } },
      // Address that are allowed when service is LoadBalancer
      withLoadBalancerSourceRanges(loadBalancerSourceRanges): { query+: { serviceGrpc+: { loadBalancerSourceRanges: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } },
      // Address that are allowed when service is LoadBalancer
      //
      // **Note:** This function appends passed data to existing values
      withLoadBalancerSourceRangesMixin(loadBalancerSourceRanges): { query+: { serviceGrpc+: { loadBalancerSourceRanges+: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } },
      withNodePorts(nodePorts): { query+: { serviceGrpc+: { nodePorts: nodePorts } } },
      // **Note:** This function merges passed data with existing values
      withNodePortsMixin(nodePorts): { query+: { serviceGrpc+: { nodePorts+: nodePorts } } },
      withPorts(ports): { query+: { serviceGrpc+: { ports: ports } } },
      // **Note:** This function merges passed data with existing values
      withPortsMixin(ports): { query+: { serviceGrpc+: { ports+: ports } } },
      // Kubernetes service type
      //
      // Default: `"ClusterIP"`
      withType(type): { query+: { serviceGrpc+: { type: type } } },
    },
    startupProbe: {
      // Enable startupProbe on Thanos Query containers
      //
      // Default: `false`
      withEnabled(enabled): { query+: { startupProbe+: { enabled: enabled } } },
      // Failure threshold for startupProbe
      //
      // Default: `15`
      withFailureThreshold(failureThreshold): { query+: { startupProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for startupProbe
      //
      // Default: `5`
      withInitialDelaySeconds(initialDelaySeconds): { query+: { startupProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for startupProbe
      //
      // Default: `5`
      withPeriodSeconds(periodSeconds): { query+: { startupProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for startupProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { query+: { startupProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for startupProbe
      //
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { query+: { startupProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    updateStrategy: {
      // Update strategy type for Thanos Query replicas
      //
      // Default: `"RollingUpdate"`
      withType(type): { query+: { updateStrategy+: { type: type } } },
    },
    // Thanos Query affinity for pod assignment
    withAffinity(affinity): { query+: { affinity: affinity } },
    // Thanos Query affinity for pod assignment
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { query+: { affinity+: affinity } },
    // Override default container args (useful when using custom images)
    withArgs(args): { query+: { args: if std.isArray(v=args) then args else [args] } },
    // Override default container args (useful when using custom images)
    //
    // **Note:** This function appends passed data to existing values
    withArgsMixin(args): { query+: { args+: if std.isArray(v=args) then args else [args] } },
    // Enable/disable auto mounting of the service account token only for the deployment
    //
    // Default: `true`
    withAutomountServiceAccountToken(automountServiceAccountToken): { query+: { automountServiceAccountToken: automountServiceAccountToken } },
    withAutoscaling(autoscaling): { query+: { autoscaling: autoscaling } },
    // **Note:** This function merges passed data with existing values
    withAutoscalingMixin(autoscaling): { query+: { autoscaling+: autoscaling } },
    // Override default container command (useful when using custom images)
    withCommand(command): { query+: { command: if std.isArray(v=command) then command else [command] } },
    // Override default container command (useful when using custom images)
    //
    // **Note:** This function appends passed data to existing values
    withCommandMixin(command): { query+: { command+: if std.isArray(v=command) then command else [command] } },
    withContainerPorts(containerPorts): { query+: { containerPorts: containerPorts } },
    // **Note:** This function merges passed data with existing values
    withContainerPortsMixin(containerPorts): { query+: { containerPorts+: containerPorts } },
    withContainerSecurityContext(containerSecurityContext): { query+: { containerSecurityContext: containerSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { query+: { containerSecurityContext+: containerSecurityContext } },
    // Custom livenessProbe that overrides the default one
    withCustomLivenessProbe(customLivenessProbe): { query+: { customLivenessProbe: customLivenessProbe } },
    // Custom livenessProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomLivenessProbeMixin(customLivenessProbe): { query+: { customLivenessProbe+: customLivenessProbe } },
    // Custom readinessProbe that overrides the default one
    withCustomReadinessProbe(customReadinessProbe): { query+: { customReadinessProbe: customReadinessProbe } },
    // Custom readinessProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomReadinessProbeMixin(customReadinessProbe): { query+: { customReadinessProbe+: customReadinessProbe } },
    // Custom startupProbe that overrides the default one
    withCustomStartupProbe(customStartupProbe): { query+: { customStartupProbe: customStartupProbe } },
    // Custom startupProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomStartupProbeMixin(customStartupProbe): { query+: { customStartupProbe+: customStartupProbe } },
    // Deployment pod DNS config
    withDnsConfig(dnsConfig): { query+: { dnsConfig: dnsConfig } },
    // Deployment pod DNS config
    //
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { query+: { dnsConfig+: dnsConfig } },
    withDnsDiscovery(dnsDiscovery): { query+: { dnsDiscovery: dnsDiscovery } },
    // **Note:** This function merges passed data with existing values
    withDnsDiscoveryMixin(dnsDiscovery): { query+: { dnsDiscovery+: dnsDiscovery } },
    // Deployment pod DNS policy
    //
    // Default: `""`
    withDnsPolicy(dnsPolicy): { query+: { dnsPolicy: dnsPolicy } },
    // Set to true to enable Thanos Query component
    //
    // Default: `true`
    withEnabled(enabled): { query+: { enabled: enabled } },
    // Name of existing ConfigMap with Ruler configuration
    //
    // Default: `""`
    withExistingSDConfigmap(existingSDConfigmap): { query+: { existingSDConfigmap: existingSDConfigmap } },
    // Specifies whether the Thanos Query deployment is scaled by an external autoscaler
    //
    // Default: `false`
    withExternalAutoscaler(externalAutoscaler): { query+: { externalAutoscaler: externalAutoscaler } },
    // Extra environment variables for Thanos Query container
    withExtraEnvVars(extraEnvVars): { query+: { extraEnvVars: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Name of existing ConfigMap containing extra env vars for Thanos Query nodes
    //
    // Default: `""`
    withExtraEnvVarsCM(extraEnvVarsCM): { query+: { extraEnvVarsCM: extraEnvVarsCM } },
    // Extra environment variables for Thanos Query container
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvVarsMixin(extraEnvVars): { query+: { extraEnvVars+: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Name of existing Secret containing extra env vars for Thanos Query nodes
    //
    // Default: `""`
    withExtraEnvVarsSecret(extraEnvVarsSecret): { query+: { extraEnvVarsSecret: extraEnvVarsSecret } },
    // Extra Flags to passed to Thanos Query
    withExtraFlags(extraFlags): { query+: { extraFlags: if std.isArray(v=extraFlags) then extraFlags else [extraFlags] } },
    // Extra Flags to passed to Thanos Query
    //
    // **Note:** This function appends passed data to existing values
    withExtraFlagsMixin(extraFlags): { query+: { extraFlags+: if std.isArray(v=extraFlags) then extraFlags else [extraFlags] } },
    // Extra volume mounts to add to the query container
    withExtraVolumeMounts(extraVolumeMounts): { query+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Extra volume mounts to add to the query container
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { query+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Extra volumes to add to Thanos Query
    withExtraVolumes(extraVolumes): { query+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Extra volumes to add to Thanos Query
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { query+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    withGrpc(grpc): { query+: { grpc: grpc } },
    // **Note:** This function merges passed data with existing values
    withGrpcMixin(grpc): { query+: { grpc+: grpc } },
    // Deployment pod host aliases
    withHostAliases(hostAliases): { query+: { hostAliases: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    // Deployment pod host aliases
    //
    // **Note:** This function appends passed data to existing values
    withHostAliasesMixin(hostAliases): { query+: { hostAliases+: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    withIngress(ingress): { query+: { ingress: ingress } },
    // **Note:** This function merges passed data with existing values
    withIngressMixin(ingress): { query+: { ingress+: ingress } },
    // Add additional init containers to the Thanos Query pods
    withInitContainers(initContainers): { query+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Add additional init containers to the Thanos Query pods
    //
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { query+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // for the Thanos Query container(s) to automate configuration before or after startup
    withLifecycleHooks(lifecycleHooks): { query+: { lifecycleHooks: lifecycleHooks } },
    // for the Thanos Query container(s) to automate configuration before or after startup
    //
    // **Note:** This function merges passed data with existing values
    withLifecycleHooksMixin(lifecycleHooks): { query+: { lifecycleHooks+: lifecycleHooks } },
    withLivenessProbe(livenessProbe): { query+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { query+: { livenessProbe+: livenessProbe } },
    // Thanos Query log format
    //
    // Default: `"logfmt"`
    withLogFormat(logFormat): { query+: { logFormat: logFormat } },
    // Thanos Query log level
    //
    // Default: `"info"`
    withLogLevel(logLevel): { query+: { logLevel: logLevel } },
    withNetworkPolicy(networkPolicy): { query+: { networkPolicy: networkPolicy } },
    // **Note:** This function merges passed data with existing values
    withNetworkPolicyMixin(networkPolicy): { query+: { networkPolicy+: networkPolicy } },
    withNodeAffinityPreset(nodeAffinityPreset): { query+: { nodeAffinityPreset: nodeAffinityPreset } },
    // **Note:** This function merges passed data with existing values
    withNodeAffinityPresetMixin(nodeAffinityPreset): { query+: { nodeAffinityPreset+: nodeAffinityPreset } },
    // Thanos Query node labels for pod assignment
    withNodeSelector(nodeSelector): { query+: { nodeSelector: nodeSelector } },
    // Thanos Query node labels for pod assignment
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { query+: { nodeSelector+: nodeSelector } },
    withPdb(pdb): { query+: { pdb: pdb } },
    // **Note:** This function merges passed data with existing values
    withPdbMixin(pdb): { query+: { pdb+: pdb } },
    // Thanos Query pod affinity preset
    //
    // Default: `""`
    withPodAffinityPreset(podAffinityPreset): { query+: { podAffinityPreset: podAffinityPreset } },
    // Annotations for Thanos Query pods
    withPodAnnotations(podAnnotations): { query+: { podAnnotations: podAnnotations } },
    // Annotations for Thanos Query pods
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { query+: { podAnnotations+: podAnnotations } },
    // Thanos Query pod anti-affinity preset. Ignored if `query.affinity` is set. Allowed values: `soft` or `hard`
    //
    // Default: `"soft"`
    withPodAntiAffinityPreset(podAntiAffinityPreset): { query+: { podAntiAffinityPreset: podAntiAffinityPreset } },
    // Thanos Query pod anti-affinity topologyKey. Ignored if `query.affinity` is set.
    //
    // Default: `""`
    withPodAntiAffinityPresetTopologyKey(podAntiAffinityPresetTopologyKey): { query+: { podAntiAffinityPresetTopologyKey: podAntiAffinityPresetTopologyKey } },
    // Thanos Query pod labels
    withPodLabels(podLabels): { query+: { podLabels: podLabels } },
    // Thanos Query pod labels
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { query+: { podLabels+: podLabels } },
    withPodSecurityContext(podSecurityContext): { query+: { podSecurityContext: podSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { query+: { podSecurityContext+: podSecurityContext } },
    // Thanos Query priorityClassName
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { query+: { priorityClassName: priorityClassName } },
    // Whether to create a PodSecurityPolicy for Thanos Query
    //
    // Default: `false`
    withPspEnabled(pspEnabled): { query+: { pspEnabled: pspEnabled } },
    withRbac(rbac): { query+: { rbac: rbac } },
    // **Note:** This function merges passed data with existing values
    withRbacMixin(rbac): { query+: { rbac+: rbac } },
    withReadinessProbe(readinessProbe): { query+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { query+: { readinessProbe+: readinessProbe } },
    // Number of Thanos Query replicas to deploy
    //
    // Default: `1`
    withReplicaCount(replicaCount): { query+: { replicaCount: replicaCount } },
    // Replica indicator(s) along which data is de-duplicated
    withReplicaLabel(replicaLabel): { query+: { replicaLabel: if std.isArray(v=replicaLabel) then replicaLabel else [replicaLabel] } },
    // Replica indicator(s) along which data is de-duplicated
    //
    // **Note:** This function appends passed data to existing values
    withReplicaLabelMixin(replicaLabel): { query+: { replicaLabel+: if std.isArray(v=replicaLabel) then replicaLabel else [replicaLabel] } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    withResources(resources): { query+: { resources: resources } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { query+: { resources+: resources } },
    // Set container resources according to one common preset (allowed values: none, nano, micro, small, medium, large, xlarge, 2xlarge). This is ignored if query.resources is set (query.resources is recommended for production).
    //
    // Default: `"nano"`
    withResourcesPreset(resourcesPreset): { query+: { resourcesPreset: resourcesPreset } },
    // The number of old history to retain to allow rollback
    //
    // Default: `10`
    withRevisionHistoryLimit(revisionHistoryLimit): { query+: { revisionHistoryLimit: revisionHistoryLimit } },
    // Name of the k8s scheduler (other than default) for Thanos Query pods
    //
    // Default: `""`
    withSchedulerName(schedulerName): { query+: { schedulerName: schedulerName } },
    // Query Service Discovery Configuration
    //
    // Default: `""`
    withSdConfig(sdConfig): { query+: { sdConfig: sdConfig } },
    withService(service): { query+: { service: service } },
    withServiceAccount(serviceAccount): { query+: { serviceAccount: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { query+: { serviceAccount+: serviceAccount } },
    withServiceGrpc(serviceGrpc): { query+: { serviceGrpc: serviceGrpc } },
    // **Note:** This function merges passed data with existing values
    withServiceGrpcMixin(serviceGrpc): { query+: { serviceGrpc+: serviceGrpc } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { query+: { service+: service } },
    // Extra containers running as sidecars to Thanos Query pods
    withSidecars(sidecars): { query+: { sidecars: if std.isArray(v=sidecars) then sidecars else [sidecars] } },
    // Extra containers running as sidecars to Thanos Query pods
    //
    // **Note:** This function appends passed data to existing values
    withSidecarsMixin(sidecars): { query+: { sidecars+: if std.isArray(v=sidecars) then sidecars else [sidecars] } },
    withStartupProbe(startupProbe): { query+: { startupProbe: startupProbe } },
    // **Note:** This function merges passed data with existing values
    withStartupProbeMixin(startupProbe): { query+: { startupProbe+: startupProbe } },
    // Statically configure store APIs to connect with Thanos Query
    withStores(stores): { query+: { stores: if std.isArray(v=stores) then stores else [stores] } },
    // Statically configure store APIs to connect with Thanos Query
    //
    // **Note:** This function appends passed data to existing values
    withStoresMixin(stores): { query+: { stores+: if std.isArray(v=stores) then stores else [stores] } },
    // Thanos Query tolerations for pod assignment
    withTolerations(tolerations): { query+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Thanos Query tolerations for pod assignment
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { query+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Topology Spread Constraints for Thanos Query pods assignment spread across your cluster among failure-domains
    withTopologySpreadConstraints(topologySpreadConstraints): { query+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Topology Spread Constraints for Thanos Query pods assignment spread across your cluster among failure-domains
    //
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { query+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    withUpdateStrategy(updateStrategy): { query+: { updateStrategy: updateStrategy } },
    // **Note:** This function merges passed data with existing values
    withUpdateStrategyMixin(updateStrategy): { query+: { updateStrategy+: updateStrategy } },
  },
  queryFrontend: {
    autoscaling: {
      // HPA Behavior
      withBehavior(behavior): { queryFrontend+: { autoscaling+: { behavior: behavior } } },
      // HPA Behavior
      //
      // **Note:** This function merges passed data with existing values
      withBehaviorMixin(behavior): { queryFrontend+: { autoscaling+: { behavior+: behavior } } },
      // Enable autoscaling for Thanos Query Frontend
      //
      // Default: `false`
      withEnabled(enabled): { queryFrontend+: { autoscaling+: { enabled: enabled } } },
      // Maximum number of Thanos Query Frontend replicas
      //
      // Default: `""`
      withMaxReplicas(maxReplicas): { queryFrontend+: { autoscaling+: { maxReplicas: maxReplicas } } },
      // Minimum number of Thanos Query Frontend replicas
      //
      // Default: `""`
      withMinReplicas(minReplicas): { queryFrontend+: { autoscaling+: { minReplicas: minReplicas } } },
      // Target CPU utilization percentage
      //
      // Default: `""`
      withTargetCPU(targetCPU): { queryFrontend+: { autoscaling+: { targetCPU: targetCPU } } },
      // Target Memory utilization percentage
      //
      // Default: `""`
      withTargetMemory(targetMemory): { queryFrontend+: { autoscaling+: { targetMemory: targetMemory } } },
    },
    containerPorts: {
      // HTTP container port
      //
      // Default: `9090`
      withHttp(http): { queryFrontend+: { containerPorts+: { http: http } } },
    },
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { queryFrontend+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        // List of capabilities to be dropped
        withDrop(drop): { queryFrontend+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // List of capabilities to be dropped
        //
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { queryFrontend+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      seccompProfile: {
        // Set container's Security Context seccomp profile
        //
        // Default: `"RuntimeDefault"`
        withType(type): { queryFrontend+: { containerSecurityContext+: { seccompProfile+: { type: type } } } },
      },
      // Set container's Security Context allowPrivilegeEscalation
      //
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { queryFrontend+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { queryFrontend+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { queryFrontend+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Enabled containers' Security Context
      //
      // Default: `true`
      withEnabled(enabled): { queryFrontend+: { containerSecurityContext+: { enabled: enabled } } },
      // Set container's Security Context privileged
      //
      // Default: `false`
      withPrivileged(privileged): { queryFrontend+: { containerSecurityContext+: { privileged: privileged } } },
      // Set container's Security Context readOnlyRootFilesystem
      //
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { queryFrontend+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      // Set containers' Security Context runAsGroup
      //
      // Default: `1001`
      withRunAsGroup(runAsGroup): { queryFrontend+: { containerSecurityContext+: { runAsGroup: runAsGroup } } },
      // Set container's Security Context runAsNonRoot
      //
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { queryFrontend+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } },
      // Set containers' Security Context runAsUser
      //
      // Default: `1001`
      withRunAsUser(runAsUser): { queryFrontend+: { containerSecurityContext+: { runAsUser: runAsUser } } },
      // [object,nullable] Set SELinux options in container
      withSeLinuxOptions(seLinuxOptions): { queryFrontend+: { containerSecurityContext+: { seLinuxOptions: seLinuxOptions } } },
      // [object,nullable] Set SELinux options in container
      //
      // **Note:** This function merges passed data with existing values
      withSeLinuxOptionsMixin(seLinuxOptions): { queryFrontend+: { containerSecurityContext+: { seLinuxOptions+: seLinuxOptions } } },
      withSeccompProfile(seccompProfile): { queryFrontend+: { containerSecurityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { queryFrontend+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } },
    },
    ingress: {
      // Transforms each element using the function f.
      mapExtraHosts(f): { queryFrontend+: { ingress+: { extraHosts: std.map(f, super.extraHosts) } } },
      // Transforms each element using the function f.
      mapExtraRules(f): { queryFrontend+: { ingress+: { extraRules: std.map(f, super.extraRules) } } },
      // Transforms each element using the function f.
      mapExtraTls(f): { queryFrontend+: { ingress+: { extraTls: std.map(f, super.extraTls) } } },
      // Transforms each element using the function f.
      mapSecrets(f): { queryFrontend+: { ingress+: { secrets: std.map(f, super.secrets) } } },
      // Additional annotations for the Ingress resource. To enable certificate autogeneration, place here your cert-manager annotations.
      withAnnotations(annotations): { queryFrontend+: { ingress+: { annotations: annotations } } },
      // Additional annotations for the Ingress resource. To enable certificate autogeneration, place here your cert-manager annotations.
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { queryFrontend+: { ingress+: { annotations+: annotations } } },
      // Force Ingress API version (automatically detected if not set)
      //
      // Default: `""`
      withApiVersion(apiVersion): { queryFrontend+: { ingress+: { apiVersion: apiVersion } } },
      // Enable ingress controller resource
      //
      // Default: `false`
      withEnabled(enabled): { queryFrontend+: { ingress+: { enabled: enabled } } },
      // The list of additional hostnames to be covered with this ingress record.
      withExtraHosts(extraHosts): { queryFrontend+: { ingress+: { extraHosts: if std.isArray(v=extraHosts) then extraHosts else [extraHosts] } } },
      // The list of additional hostnames to be covered with this ingress record.
      //
      // **Note:** This function appends passed data to existing values
      withExtraHostsMixin(extraHosts): { queryFrontend+: { ingress+: { extraHosts+: if std.isArray(v=extraHosts) then extraHosts else [extraHosts] } } },
      // Additional rules to be covered with this ingress record
      withExtraRules(extraRules): { queryFrontend+: { ingress+: { extraRules: if std.isArray(v=extraRules) then extraRules else [extraRules] } } },
      // Additional rules to be covered with this ingress record
      //
      // **Note:** This function appends passed data to existing values
      withExtraRulesMixin(extraRules): { queryFrontend+: { ingress+: { extraRules+: if std.isArray(v=extraRules) then extraRules else [extraRules] } } },
      // The tls configuration for additional hostnames to be covered with this ingress record.
      withExtraTls(extraTls): { queryFrontend+: { ingress+: { extraTls: if std.isArray(v=extraTls) then extraTls else [extraTls] } } },
      // The tls configuration for additional hostnames to be covered with this ingress record.
      //
      // **Note:** This function appends passed data to existing values
      withExtraTlsMixin(extraTls): { queryFrontend+: { ingress+: { extraTls+: if std.isArray(v=extraTls) then extraTls else [extraTls] } } },
      // Default host for the ingress resource
      //
      // Default: `"thanos.local"`
      withHostname(hostname): { queryFrontend+: { ingress+: { hostname: hostname } } },
      // IngressClass that will be be used to implement the Ingress (Kubernetes 1.18+)
      //
      // Default: `""`
      withIngressClassName(ingressClassName): { queryFrontend+: { ingress+: { ingressClassName: ingressClassName } } },
      // Additional label for the Ingress resource.
      withLabels(labels): { queryFrontend+: { ingress+: { labels: labels } } },
      // Additional label for the Ingress resource.
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { queryFrontend+: { ingress+: { labels+: labels } } },
      // Automatically use query-frontend's ingress hostname as --alert.queryURL for both Query and Ruler.
      //
      // Default: `true`
      withOverrideAlertQueryURL(overrideAlertQueryURL): { queryFrontend+: { ingress+: { overrideAlertQueryURL: overrideAlertQueryURL } } },
      // Ingress path
      //
      // Default: `"/"`
      withPath(path): { queryFrontend+: { ingress+: { path: path } } },
      // Ingress path type
      //
      // Default: `"ImplementationSpecific"`
      withPathType(pathType): { queryFrontend+: { ingress+: { pathType: pathType } } },
      // If you're providing your own certificates, please use this to add the certificates as secrets
      withSecrets(secrets): { queryFrontend+: { ingress+: { secrets: if std.isArray(v=secrets) then secrets else [secrets] } } },
      // If you're providing your own certificates, please use this to add the certificates as secrets
      //
      // **Note:** This function appends passed data to existing values
      withSecretsMixin(secrets): { queryFrontend+: { ingress+: { secrets+: if std.isArray(v=secrets) then secrets else [secrets] } } },
      // Create a TLS secret for this ingress record using self-signed certificates generated by Helm
      //
      // Default: `false`
      withSelfSigned(selfSigned): { queryFrontend+: { ingress+: { selfSigned: selfSigned } } },
      // Enable TLS configuration for the hostname defined at `queryFrontend.ingress.hostname` parameter
      //
      // Default: `false`
      withTls(tls): { queryFrontend+: { ingress+: { tls: tls } } },
    },
    livenessProbe: {
      // Enable livenessProbe on Thanos Query Frontend containers
      //
      // Default: `true`
      withEnabled(enabled): { queryFrontend+: { livenessProbe+: { enabled: enabled } } },
      // Failure threshold for livenessProbe
      //
      // Default: `6`
      withFailureThreshold(failureThreshold): { queryFrontend+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for livenessProbe
      //
      // Default: `30`
      withInitialDelaySeconds(initialDelaySeconds): { queryFrontend+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for livenessProbe
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { queryFrontend+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for livenessProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { queryFrontend+: { livenessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for livenessProbe
      //
      // Default: `30`
      withTimeoutSeconds(timeoutSeconds): { queryFrontend+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Transforms each element using the function f.
    mapArgs(f): { queryFrontend+: { args: std.map(f, super.args) } },
    // Transforms each element using the function f.
    mapCommand(f): { queryFrontend+: { command: std.map(f, super.command) } },
    // Transforms each element using the function f.
    mapExtraEnvVars(f): { queryFrontend+: { extraEnvVars: std.map(f, super.extraEnvVars) } },
    // Transforms each element using the function f.
    mapExtraFlags(f): { queryFrontend+: { extraFlags: std.map(f, super.extraFlags) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { queryFrontend+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { queryFrontend+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapHostAliases(f): { queryFrontend+: { hostAliases: std.map(f, super.hostAliases) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { queryFrontend+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapSidecars(f): { queryFrontend+: { sidecars: std.map(f, super.sidecars) } },
    // Transforms each element using the function f.
    mapTolerations(f): { queryFrontend+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { queryFrontend+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    networkPolicy: {
      // Transforms each element using the function f.
      mapExtraEgress(f): { queryFrontend+: { networkPolicy+: { extraEgress: std.map(f, super.extraEgress) } } },
      // Transforms each element using the function f.
      mapExtraIngress(f): { queryFrontend+: { networkPolicy+: { extraIngress: std.map(f, super.extraIngress) } } },
      // Don't require client label for connections
      //
      // Default: `true`
      withAllowExternal(allowExternal): { queryFrontend+: { networkPolicy+: { allowExternal: allowExternal } } },
      // Allow the pod to access any range of port and all destinations.
      //
      // Default: `true`
      withAllowExternalEgress(allowExternalEgress): { queryFrontend+: { networkPolicy+: { allowExternalEgress: allowExternalEgress } } },
      // Specifies whether a NetworkPolicy should be created
      //
      // Default: `true`
      withEnabled(enabled): { queryFrontend+: { networkPolicy+: { enabled: enabled } } },
      // [array] Add extra ingress rules to the NetworkPolicy
      withExtraEgress(extraEgress): { queryFrontend+: { networkPolicy+: { extraEgress: if std.isArray(v=extraEgress) then extraEgress else [extraEgress] } } },
      // [array] Add extra ingress rules to the NetworkPolicy
      //
      // **Note:** This function appends passed data to existing values
      withExtraEgressMixin(extraEgress): { queryFrontend+: { networkPolicy+: { extraEgress+: if std.isArray(v=extraEgress) then extraEgress else [extraEgress] } } },
      // [array] Add extra ingress rules to the NetworkPolicy
      withExtraIngress(extraIngress): { queryFrontend+: { networkPolicy+: { extraIngress: if std.isArray(v=extraIngress) then extraIngress else [extraIngress] } } },
      // [array] Add extra ingress rules to the NetworkPolicy
      //
      // **Note:** This function appends passed data to existing values
      withExtraIngressMixin(extraIngress): { queryFrontend+: { networkPolicy+: { extraIngress+: if std.isArray(v=extraIngress) then extraIngress else [extraIngress] } } },
      // [object] Labels to match to allow traffic from other namespaces
      withIngressNSMatchLabels(ingressNSMatchLabels): { queryFrontend+: { networkPolicy+: { ingressNSMatchLabels: ingressNSMatchLabels } } },
      // [object] Labels to match to allow traffic from other namespaces
      //
      // **Note:** This function merges passed data with existing values
      withIngressNSMatchLabelsMixin(ingressNSMatchLabels): { queryFrontend+: { networkPolicy+: { ingressNSMatchLabels+: ingressNSMatchLabels } } },
      // [object] Pod labels to match to allow traffic from other namespaces
      withIngressNSPodMatchLabels(ingressNSPodMatchLabels): { queryFrontend+: { networkPolicy+: { ingressNSPodMatchLabels: ingressNSPodMatchLabels } } },
      // [object] Pod labels to match to allow traffic from other namespaces
      //
      // **Note:** This function merges passed data with existing values
      withIngressNSPodMatchLabelsMixin(ingressNSPodMatchLabels): { queryFrontend+: { networkPolicy+: { ingressNSPodMatchLabels+: ingressNSPodMatchLabels } } },
    },
    nodeAffinityPreset: {
      // Transforms each element using the function f.
      mapValues(f): { queryFrontend+: { nodeAffinityPreset+: { values: std.map(f, super.values) } } },
      // Thanos Query Frontend node label key to match. Ignored if `queryFrontend.affinity` is set.
      //
      // Default: `""`
      withKey(key): { queryFrontend+: { nodeAffinityPreset+: { key: key } } },
      // Thanos Query Frontend node affinity preset type. Ignored if `queryFrontend.affinity` is set. Allowed values: `soft` or `hard`
      //
      // Default: `""`
      withType(type): { queryFrontend+: { nodeAffinityPreset+: { type: type } } },
      // Thanos Query Frontend node label values to match. Ignored if `queryFrontend.affinity` is set.
      withValues(values): { queryFrontend+: { nodeAffinityPreset+: { values: if std.isArray(v=values) then values else [values] } } },
      // Thanos Query Frontend node label values to match. Ignored if `queryFrontend.affinity` is set.
      //
      // **Note:** This function appends passed data to existing values
      withValuesMixin(values): { queryFrontend+: { nodeAffinityPreset+: { values+: if std.isArray(v=values) then values else [values] } } },
    },
    pdb: {
      // Enable/disable a Pod Disruption Budget creation for Thanos Query Frontend
      //
      // Default: `true`
      withCreate(create): { queryFrontend+: { pdb+: { create: create } } },
      // Maximum number/percentage of pods that may be made unavailable
      //
      // Default: `""`
      withMaxUnavailable(maxUnavailable): { queryFrontend+: { pdb+: { maxUnavailable: maxUnavailable } } },
      // Minimum number/percentage of pods that should remain scheduled
      //
      // Default: `""`
      withMinAvailable(minAvailable): { queryFrontend+: { pdb+: { minAvailable: minAvailable } } },
    },
    podSecurityContext: {
      // Transforms each element using the function f.
      mapSupplementalGroups(f): { queryFrontend+: { podSecurityContext+: { supplementalGroups: std.map(f, super.supplementalGroups) } } },
      // Transforms each element using the function f.
      mapSysctls(f): { queryFrontend+: { podSecurityContext+: { sysctls: std.map(f, super.sysctls) } } },
      // Enable security context for the Thanos Query Frontend pods
      //
      // Default: `true`
      withEnabled(enabled): { queryFrontend+: { podSecurityContext+: { enabled: enabled } } },
      // Group ID for the filesystem used by Thanos Query Frontend pods
      //
      // Default: `1001`
      withFsGroup(fsGroup): { queryFrontend+: { podSecurityContext+: { fsGroup: fsGroup } } },
      // Set filesystem group change policy
      //
      // Default: `"Always"`
      withFsGroupChangePolicy(fsGroupChangePolicy): { queryFrontend+: { podSecurityContext+: { fsGroupChangePolicy: fsGroupChangePolicy } } },
      // Set filesystem extra groups
      withSupplementalGroups(supplementalGroups): { queryFrontend+: { podSecurityContext+: { supplementalGroups: if std.isArray(v=supplementalGroups) then supplementalGroups else [supplementalGroups] } } },
      // Set filesystem extra groups
      //
      // **Note:** This function appends passed data to existing values
      withSupplementalGroupsMixin(supplementalGroups): { queryFrontend+: { podSecurityContext+: { supplementalGroups+: if std.isArray(v=supplementalGroups) then supplementalGroups else [supplementalGroups] } } },
      // Set kernel settings using the sysctl interface
      withSysctls(sysctls): { queryFrontend+: { podSecurityContext+: { sysctls: if std.isArray(v=sysctls) then sysctls else [sysctls] } } },
      // Set kernel settings using the sysctl interface
      //
      // **Note:** This function appends passed data to existing values
      withSysctlsMixin(sysctls): { queryFrontend+: { podSecurityContext+: { sysctls+: if std.isArray(v=sysctls) then sysctls else [sysctls] } } },
    },
    rbac: {
      // Transforms each element using the function f.
      mapRules(f): { queryFrontend+: { rbac+: { rules: std.map(f, super.rules) } } },
      // Create a ClusterRole and ClusterRoleBinding for the Thanos Query Frontend Service Account
      //
      // Default: `false`
      withCreate(create): { queryFrontend+: { rbac+: { create: create } } },
      // Custom RBAC rules to set
      withRules(rules): { queryFrontend+: { rbac+: { rules: if std.isArray(v=rules) then rules else [rules] } } },
      // Custom RBAC rules to set
      //
      // **Note:** This function appends passed data to existing values
      withRulesMixin(rules): { queryFrontend+: { rbac+: { rules+: if std.isArray(v=rules) then rules else [rules] } } },
    },
    readinessProbe: {
      // Enable readinessProbe on Thanos Query Frontend containers
      //
      // Default: `true`
      withEnabled(enabled): { queryFrontend+: { readinessProbe+: { enabled: enabled } } },
      // Failure threshold for readinessProbe
      //
      // Default: `6`
      withFailureThreshold(failureThreshold): { queryFrontend+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for readinessProbe
      //
      // Default: `30`
      withInitialDelaySeconds(initialDelaySeconds): { queryFrontend+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for readinessProbe
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { queryFrontend+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for readinessProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { queryFrontend+: { readinessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for readinessProbe
      //
      // Default: `30`
      withTimeoutSeconds(timeoutSeconds): { queryFrontend+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    service: {
      // Transforms each element using the function f.
      mapExtraPorts(f): { queryFrontend+: { service+: { extraPorts: std.map(f, super.extraPorts) } } },
      // Transforms each element using the function f.
      mapIpFamilies(f): { queryFrontend+: { service+: { ipFamilies: std.map(f, super.ipFamilies) } } },
      // Transforms each element using the function f.
      mapLoadBalancerSourceRanges(f): { queryFrontend+: { service+: { loadBalancerSourceRanges: std.map(f, super.loadBalancerSourceRanges) } } },
      nodePorts: {
        // Specify the Thanos Query Frontend HTTP nodePort value for the LoadBalancer and NodePort service types
        //
        // Default: `""`
        withHttp(http): { queryFrontend+: { service+: { nodePorts+: { http: http } } } },
      },
      ports: {
        // Thanos Query Frontend service HTTP port
        //
        // Default: `9090`
        withHttp(http): { queryFrontend+: { service+: { ports+: { http: http } } } },
      },
      // Annotations for Thanos Query Frontend service
      withAnnotations(annotations): { queryFrontend+: { service+: { annotations: annotations } } },
      // Annotations for Thanos Query Frontend service
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { queryFrontend+: { service+: { annotations+: annotations } } },
      // Thanos Query Frontend service clusterIP IP
      //
      // Default: `""`
      withClusterIP(clusterIP): { queryFrontend+: { service+: { clusterIP: clusterIP } } },
      // Thanos Query Frontend service externalTrafficPolicy
      //
      // Default: `"Cluster"`
      withExternalTrafficPolicy(externalTrafficPolicy): { queryFrontend+: { service+: { externalTrafficPolicy: externalTrafficPolicy } } },
      // Extra ports to expose in the Thanos Query Frontend service
      withExtraPorts(extraPorts): { queryFrontend+: { service+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // Extra ports to expose in the Thanos Query Frontend service
      //
      // **Note:** This function appends passed data to existing values
      withExtraPortsMixin(extraPorts): { queryFrontend+: { service+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // A list of IP families for the Service that should be supported, in the order in which they should be applied. Can be "IPv4" and/or "IPv6".
      withIpFamilies(ipFamilies): { queryFrontend+: { service+: { ipFamilies: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } } },
      // A list of IP families for the Service that should be supported, in the order in which they should be applied. Can be "IPv4" and/or "IPv6".
      //
      // **Note:** This function appends passed data to existing values
      withIpFamiliesMixin(ipFamilies): { queryFrontend+: { service+: { ipFamilies+: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } } },
      // Sets the IP family policy for the Service to be able to configure dual-stack; see [Configure dual-stack](https://kubernetes.io/docs/concepts/services-networking/dual-stack/#services).
      //
      // Default: `""`
      withIpFamilyPolicy(ipFamilyPolicy): { queryFrontend+: { service+: { ipFamilyPolicy: ipFamilyPolicy } } },
      // Selector for Thanos Query service
      withLabelSelectorsOverride(labelSelectorsOverride): { queryFrontend+: { service+: { labelSelectorsOverride: labelSelectorsOverride } } },
      // Selector for Thanos Query service
      //
      // **Note:** This function merges passed data with existing values
      withLabelSelectorsOverrideMixin(labelSelectorsOverride): { queryFrontend+: { service+: { labelSelectorsOverride+: labelSelectorsOverride } } },
      // Labels for Thanos Query Frontend service
      withLabels(labels): { queryFrontend+: { service+: { labels: labels } } },
      // Labels for Thanos Query Frontend service
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { queryFrontend+: { service+: { labels+: labels } } },
      // Load balancer IP if service type is `LoadBalancer`
      //
      // Default: `""`
      withLoadBalancerIP(loadBalancerIP): { queryFrontend+: { service+: { loadBalancerIP: loadBalancerIP } } },
      // Address that are allowed when service is LoadBalancer
      withLoadBalancerSourceRanges(loadBalancerSourceRanges): { queryFrontend+: { service+: { loadBalancerSourceRanges: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } },
      // Address that are allowed when service is LoadBalancer
      //
      // **Note:** This function appends passed data to existing values
      withLoadBalancerSourceRangesMixin(loadBalancerSourceRanges): { queryFrontend+: { service+: { loadBalancerSourceRanges+: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } },
      withNodePorts(nodePorts): { queryFrontend+: { service+: { nodePorts: nodePorts } } },
      // **Note:** This function merges passed data with existing values
      withNodePortsMixin(nodePorts): { queryFrontend+: { service+: { nodePorts+: nodePorts } } },
      withPorts(ports): { queryFrontend+: { service+: { ports: ports } } },
      // **Note:** This function merges passed data with existing values
      withPortsMixin(ports): { queryFrontend+: { service+: { ports+: ports } } },
      // Kubernetes service type
      //
      // Default: `"ClusterIP"`
      withType(type): { queryFrontend+: { service+: { type: type } } },
    },
    serviceAccount: {
      // Annotations for Thanos Query Frontend Service Account
      withAnnotations(annotations): { queryFrontend+: { serviceAccount+: { annotations: annotations } } },
      // Annotations for Thanos Query Frontend Service Account
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { queryFrontend+: { serviceAccount+: { annotations+: annotations } } },
      // Enable/disable auto mounting of the service account token
      //
      // Default: `false`
      withAutomountServiceAccountToken(automountServiceAccountToken): { queryFrontend+: { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } } },
      // Specifies whether a ServiceAccount should be created
      //
      // Default: `true`
      withCreate(create): { queryFrontend+: { serviceAccount+: { create: create } } },
      // Name of the service account to use. If not set and create is true, a name is generated using the fullname template.
      //
      // Default: `""`
      withName(name): { queryFrontend+: { serviceAccount+: { name: name } } },
    },
    startupProbe: {
      // Enable startupProbe on Thanos Query Frontend containers
      //
      // Default: `false`
      withEnabled(enabled): { queryFrontend+: { startupProbe+: { enabled: enabled } } },
      // Failure threshold for startupProbe
      //
      // Default: `15`
      withFailureThreshold(failureThreshold): { queryFrontend+: { startupProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for startupProbe
      //
      // Default: `5`
      withInitialDelaySeconds(initialDelaySeconds): { queryFrontend+: { startupProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for startupProbe
      //
      // Default: `5`
      withPeriodSeconds(periodSeconds): { queryFrontend+: { startupProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for startupProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { queryFrontend+: { startupProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for startupProbe
      //
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { queryFrontend+: { startupProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    updateStrategy: {
      // Update strategy type for Thanos Query Frontend replicas
      //
      // Default: `"RollingUpdate"`
      withType(type): { queryFrontend+: { updateStrategy+: { type: type } } },
    },
    // Thanos Query Frontend affinity for pod assignment
    withAffinity(affinity): { queryFrontend+: { affinity: affinity } },
    // Thanos Query Frontend affinity for pod assignment
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { queryFrontend+: { affinity+: affinity } },
    // Override default container args (useful when using custom images)
    withArgs(args): { queryFrontend+: { args: if std.isArray(v=args) then args else [args] } },
    // Override default container args (useful when using custom images)
    //
    // **Note:** This function appends passed data to existing values
    withArgsMixin(args): { queryFrontend+: { args+: if std.isArray(v=args) then args else [args] } },
    // Enable/disable auto mounting of the service account token only for the deployment
    //
    // Default: `true`
    withAutomountServiceAccountToken(automountServiceAccountToken): { queryFrontend+: { automountServiceAccountToken: automountServiceAccountToken } },
    withAutoscaling(autoscaling): { queryFrontend+: { autoscaling: autoscaling } },
    // **Note:** This function merges passed data with existing values
    withAutoscalingMixin(autoscaling): { queryFrontend+: { autoscaling+: autoscaling } },
    // Override default container command (useful when using custom images)
    withCommand(command): { queryFrontend+: { command: if std.isArray(v=command) then command else [command] } },
    // Override default container command (useful when using custom images)
    //
    // **Note:** This function appends passed data to existing values
    withCommandMixin(command): { queryFrontend+: { command+: if std.isArray(v=command) then command else [command] } },
    // Thanos Query Frontend configuration
    //
    // Default: `""`
    withConfig(config): { queryFrontend+: { config: config } },
    withContainerPorts(containerPorts): { queryFrontend+: { containerPorts: containerPorts } },
    // **Note:** This function merges passed data with existing values
    withContainerPortsMixin(containerPorts): { queryFrontend+: { containerPorts+: containerPorts } },
    withContainerSecurityContext(containerSecurityContext): { queryFrontend+: { containerSecurityContext: containerSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { queryFrontend+: { containerSecurityContext+: containerSecurityContext } },
    // Custom livenessProbe that overrides the default one
    withCustomLivenessProbe(customLivenessProbe): { queryFrontend+: { customLivenessProbe: customLivenessProbe } },
    // Custom livenessProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomLivenessProbeMixin(customLivenessProbe): { queryFrontend+: { customLivenessProbe+: customLivenessProbe } },
    // Custom readinessProbe that overrides the default one
    withCustomReadinessProbe(customReadinessProbe): { queryFrontend+: { customReadinessProbe: customReadinessProbe } },
    // Custom readinessProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomReadinessProbeMixin(customReadinessProbe): { queryFrontend+: { customReadinessProbe+: customReadinessProbe } },
    // Custom startupProbe that overrides the default one
    withCustomStartupProbe(customStartupProbe): { queryFrontend+: { customStartupProbe: customStartupProbe } },
    // Custom startupProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomStartupProbeMixin(customStartupProbe): { queryFrontend+: { customStartupProbe+: customStartupProbe } },
    // Deployment pod DNS config
    withDnsConfig(dnsConfig): { queryFrontend+: { dnsConfig: dnsConfig } },
    // Deployment pod DNS config
    //
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { queryFrontend+: { dnsConfig+: dnsConfig } },
    // Deployment pod DNS policy
    //
    // Default: `""`
    withDnsPolicy(dnsPolicy): { queryFrontend+: { dnsPolicy: dnsPolicy } },
    // Enable/disable Thanos Query Frontend component
    //
    // Default: `true`
    withEnabled(enabled): { queryFrontend+: { enabled: enabled } },
    // Name of existing ConfigMap with Thanos Query Frontend configuration
    //
    // Default: `""`
    withExistingConfigmap(existingConfigmap): { queryFrontend+: { existingConfigmap: existingConfigmap } },
    // Specifies whether the Thanos Query Frontend deployment is scaled by an external autoscaler
    //
    // Default: `false`
    withExternalAutoscaler(externalAutoscaler): { queryFrontend+: { externalAutoscaler: externalAutoscaler } },
    // Extra environment variables for Thanos Query Frontend container
    withExtraEnvVars(extraEnvVars): { queryFrontend+: { extraEnvVars: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Name of existing ConfigMap containing extra env vars for Thanos Query Frontend nodes
    //
    // Default: `""`
    withExtraEnvVarsCM(extraEnvVarsCM): { queryFrontend+: { extraEnvVarsCM: extraEnvVarsCM } },
    // Extra environment variables for Thanos Query Frontend container
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvVarsMixin(extraEnvVars): { queryFrontend+: { extraEnvVars+: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Name of existing Secret containing extra env vars for Thanos Query Frontend nodes
    //
    // Default: `""`
    withExtraEnvVarsSecret(extraEnvVarsSecret): { queryFrontend+: { extraEnvVarsSecret: extraEnvVarsSecret } },
    // Extra Flags to passed to Thanos Query Frontend
    withExtraFlags(extraFlags): { queryFrontend+: { extraFlags: if std.isArray(v=extraFlags) then extraFlags else [extraFlags] } },
    // Extra Flags to passed to Thanos Query Frontend
    //
    // **Note:** This function appends passed data to existing values
    withExtraFlagsMixin(extraFlags): { queryFrontend+: { extraFlags+: if std.isArray(v=extraFlags) then extraFlags else [extraFlags] } },
    // Extra volume mounts to add to the query-frontend container
    withExtraVolumeMounts(extraVolumeMounts): { queryFrontend+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Extra volume mounts to add to the query-frontend container
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { queryFrontend+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Extra volumes to add to Thanos Query Frontend
    withExtraVolumes(extraVolumes): { queryFrontend+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Extra volumes to add to Thanos Query Frontend
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { queryFrontend+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Deployment pod host aliases
    withHostAliases(hostAliases): { queryFrontend+: { hostAliases: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    // Deployment pod host aliases
    //
    // **Note:** This function appends passed data to existing values
    withHostAliasesMixin(hostAliases): { queryFrontend+: { hostAliases+: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    withIngress(ingress): { queryFrontend+: { ingress: ingress } },
    // **Note:** This function merges passed data with existing values
    withIngressMixin(ingress): { queryFrontend+: { ingress+: ingress } },
    // Add additional init containers to the Thanos Query Frontend pods
    withInitContainers(initContainers): { queryFrontend+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Add additional init containers to the Thanos Query Frontend pods
    //
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { queryFrontend+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // for the Thanos Query Frontend container(s) to automate configuration before or after startup
    withLifecycleHooks(lifecycleHooks): { queryFrontend+: { lifecycleHooks: lifecycleHooks } },
    // for the Thanos Query Frontend container(s) to automate configuration before or after startup
    //
    // **Note:** This function merges passed data with existing values
    withLifecycleHooksMixin(lifecycleHooks): { queryFrontend+: { lifecycleHooks+: lifecycleHooks } },
    withLivenessProbe(livenessProbe): { queryFrontend+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { queryFrontend+: { livenessProbe+: livenessProbe } },
    // Thanos Query Frontend log format
    //
    // Default: `"logfmt"`
    withLogFormat(logFormat): { queryFrontend+: { logFormat: logFormat } },
    // Thanos Query Frontend log level
    //
    // Default: `"info"`
    withLogLevel(logLevel): { queryFrontend+: { logLevel: logLevel } },
    withNetworkPolicy(networkPolicy): { queryFrontend+: { networkPolicy: networkPolicy } },
    // **Note:** This function merges passed data with existing values
    withNetworkPolicyMixin(networkPolicy): { queryFrontend+: { networkPolicy+: networkPolicy } },
    withNodeAffinityPreset(nodeAffinityPreset): { queryFrontend+: { nodeAffinityPreset: nodeAffinityPreset } },
    // **Note:** This function merges passed data with existing values
    withNodeAffinityPresetMixin(nodeAffinityPreset): { queryFrontend+: { nodeAffinityPreset+: nodeAffinityPreset } },
    // Thanos Query Frontend node labels for pod assignment
    withNodeSelector(nodeSelector): { queryFrontend+: { nodeSelector: nodeSelector } },
    // Thanos Query Frontend node labels for pod assignment
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { queryFrontend+: { nodeSelector+: nodeSelector } },
    withPdb(pdb): { queryFrontend+: { pdb: pdb } },
    // **Note:** This function merges passed data with existing values
    withPdbMixin(pdb): { queryFrontend+: { pdb+: pdb } },
    // Thanos Query Frontend pod affinity preset
    //
    // Default: `""`
    withPodAffinityPreset(podAffinityPreset): { queryFrontend+: { podAffinityPreset: podAffinityPreset } },
    // Annotations for Thanos Query Frontend pods
    withPodAnnotations(podAnnotations): { queryFrontend+: { podAnnotations: podAnnotations } },
    // Annotations for Thanos Query Frontend pods
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { queryFrontend+: { podAnnotations+: podAnnotations } },
    // Thanos Query Frontend pod anti-affinity preset. Ignored if `queryFrontend.affinity` is set. Allowed values: `soft` or `hard`
    //
    // Default: `"soft"`
    withPodAntiAffinityPreset(podAntiAffinityPreset): { queryFrontend+: { podAntiAffinityPreset: podAntiAffinityPreset } },
    // Thanos Query Frontend pod labels
    withPodLabels(podLabels): { queryFrontend+: { podLabels: podLabels } },
    // Thanos Query Frontend pod labels
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { queryFrontend+: { podLabels+: podLabels } },
    withPodSecurityContext(podSecurityContext): { queryFrontend+: { podSecurityContext: podSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { queryFrontend+: { podSecurityContext+: podSecurityContext } },
    // Thanos Query Frontend priorityClassName
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { queryFrontend+: { priorityClassName: priorityClassName } },
    // Whether to create a PodSecurityPolicy for Thanos Query Frontend
    //
    // Default: `false`
    withPspEnabled(pspEnabled): { queryFrontend+: { pspEnabled: pspEnabled } },
    withRbac(rbac): { queryFrontend+: { rbac: rbac } },
    // **Note:** This function merges passed data with existing values
    withRbacMixin(rbac): { queryFrontend+: { rbac+: rbac } },
    withReadinessProbe(readinessProbe): { queryFrontend+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { queryFrontend+: { readinessProbe+: readinessProbe } },
    // Number of Thanos Query Frontend replicas to deploy
    //
    // Default: `1`
    withReplicaCount(replicaCount): { queryFrontend+: { replicaCount: replicaCount } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    withResources(resources): { queryFrontend+: { resources: resources } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { queryFrontend+: { resources+: resources } },
    // Set container resources according to one common preset (allowed values: none, nano, micro, small, medium, large, xlarge, 2xlarge). This is ignored if queryFrontend.resources is set (queryFrontend.resources is recommended for production).
    //
    // Default: `"nano"`
    withResourcesPreset(resourcesPreset): { queryFrontend+: { resourcesPreset: resourcesPreset } },
    // The number of old history to retain to allow rollback
    //
    // Default: `10`
    withRevisionHistoryLimit(revisionHistoryLimit): { queryFrontend+: { revisionHistoryLimit: revisionHistoryLimit } },
    // Name of the k8s scheduler (other than default) for Thanos Query Frontend pods
    //
    // Default: `""`
    withSchedulerName(schedulerName): { queryFrontend+: { schedulerName: schedulerName } },
    withService(service): { queryFrontend+: { service: service } },
    withServiceAccount(serviceAccount): { queryFrontend+: { serviceAccount: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { queryFrontend+: { serviceAccount+: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { queryFrontend+: { service+: service } },
    // Extra containers running as sidecars to Thanos Query Frontend pods
    withSidecars(sidecars): { queryFrontend+: { sidecars: if std.isArray(v=sidecars) then sidecars else [sidecars] } },
    // Extra containers running as sidecars to Thanos Query Frontend pods
    //
    // **Note:** This function appends passed data to existing values
    withSidecarsMixin(sidecars): { queryFrontend+: { sidecars+: if std.isArray(v=sidecars) then sidecars else [sidecars] } },
    withStartupProbe(startupProbe): { queryFrontend+: { startupProbe: startupProbe } },
    // **Note:** This function merges passed data with existing values
    withStartupProbeMixin(startupProbe): { queryFrontend+: { startupProbe+: startupProbe } },
    // Thanos Query Frontend tolerations for pod assignment
    withTolerations(tolerations): { queryFrontend+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Thanos Query Frontend tolerations for pod assignment
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { queryFrontend+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Topology Spread Constraints for Thanos Query Frontend pods assignment spread across your cluster among failure-domains
    withTopologySpreadConstraints(topologySpreadConstraints): { queryFrontend+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Topology Spread Constraints for Thanos Query Frontend pods assignment spread across your cluster among failure-domains
    //
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { queryFrontend+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    withUpdateStrategy(updateStrategy): { queryFrontend+: { updateStrategy: updateStrategy } },
    // **Note:** This function merges passed data with existing values
    withUpdateStrategyMixin(updateStrategy): { queryFrontend+: { updateStrategy+: updateStrategy } },
  },
  receive: {
    autoscaling: {
      // HPA Behavior
      withBehavior(behavior): { receive+: { autoscaling+: { behavior: behavior } } },
      // HPA Behavior
      //
      // **Note:** This function merges passed data with existing values
      withBehaviorMixin(behavior): { receive+: { autoscaling+: { behavior+: behavior } } },
      // Enable autoscaling for Thanos Receive
      //
      // Default: `false`
      withEnabled(enabled): { receive+: { autoscaling+: { enabled: enabled } } },
      // Maximum number of Thanos Receive replicas
      //
      // Default: `""`
      withMaxReplicas(maxReplicas): { receive+: { autoscaling+: { maxReplicas: maxReplicas } } },
      // Minimum number of Thanos Receive replicas
      //
      // Default: `""`
      withMinReplicas(minReplicas): { receive+: { autoscaling+: { minReplicas: minReplicas } } },
      // Target CPU utilization percentage
      //
      // Default: `""`
      withTargetCPU(targetCPU): { receive+: { autoscaling+: { targetCPU: targetCPU } } },
      // Target Memory utilization percentage
      //
      // Default: `""`
      withTargetMemory(targetMemory): { receive+: { autoscaling+: { targetMemory: targetMemory } } },
    },
    containerPorts: {
      // Cap'n'Proto container port
      //
      // Default: `19391`
      withCapnproto(capnproto): { receive+: { containerPorts+: { capnproto: capnproto } } },
      // GRPC container port
      //
      // Default: `10901`
      withGrpc(grpc): { receive+: { containerPorts+: { grpc: grpc } } },
      // HTTP container port
      //
      // Default: `10902`
      withHttp(http): { receive+: { containerPorts+: { http: http } } },
      // Remote-write container port
      //
      // Default: `19291`
      withRemote(remote): { receive+: { containerPorts+: { remote: remote } } },
    },
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { receive+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        // List of capabilities to be dropped
        withDrop(drop): { receive+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // List of capabilities to be dropped
        //
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { receive+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      seccompProfile: {
        // Set container's Security Context seccomp profile
        //
        // Default: `"RuntimeDefault"`
        withType(type): { receive+: { containerSecurityContext+: { seccompProfile+: { type: type } } } },
      },
      // Set container's Security Context allowPrivilegeEscalation
      //
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { receive+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { receive+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { receive+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Enabled containers' Security Context
      //
      // Default: `true`
      withEnabled(enabled): { receive+: { containerSecurityContext+: { enabled: enabled } } },
      // Set container's Security Context privileged
      //
      // Default: `false`
      withPrivileged(privileged): { receive+: { containerSecurityContext+: { privileged: privileged } } },
      // Set container's Security Context readOnlyRootFilesystem
      //
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { receive+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      // Set containers' Security Context runAsGroup
      //
      // Default: `1001`
      withRunAsGroup(runAsGroup): { receive+: { containerSecurityContext+: { runAsGroup: runAsGroup } } },
      // Set container's Security Context runAsNonRoot
      //
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { receive+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } },
      // Set containers' Security Context runAsUser
      //
      // Default: `1001`
      withRunAsUser(runAsUser): { receive+: { containerSecurityContext+: { runAsUser: runAsUser } } },
      // [object,nullable] Set SELinux options in container
      withSeLinuxOptions(seLinuxOptions): { receive+: { containerSecurityContext+: { seLinuxOptions: seLinuxOptions } } },
      // [object,nullable] Set SELinux options in container
      //
      // **Note:** This function merges passed data with existing values
      withSeLinuxOptionsMixin(seLinuxOptions): { receive+: { containerSecurityContext+: { seLinuxOptions+: seLinuxOptions } } },
      withSeccompProfile(seccompProfile): { receive+: { containerSecurityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { receive+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } },
    },
    grpc: {
      server: {
        tls: {
          // Create self-signed TLS certificates. Currently only supports PEM certificates
          //
          // Default: `false`
          withAutoGenerated(autoGenerated): { receive+: { grpc+: { server+: { tls+: { autoGenerated: autoGenerated } } } } },
          // TLS CA to verify clients against - ignored if existingSecret is provided
          //
          // Default: `""`
          withCa(ca): { receive+: { grpc+: { server+: { tls+: { ca: ca } } } } },
          // TLS Certificate for GRPC server - ignored if existingSecret is provided
          //
          // Default: `""`
          withCert(cert): { receive+: { grpc+: { server+: { tls+: { cert: cert } } } } },
          // Enable TLS client verification against provided CA
          //
          // Default: `true`
          withClientAuthEnabled(clientAuthEnabled): { receive+: { grpc+: { server+: { tls+: { clientAuthEnabled: clientAuthEnabled } } } } },
          // Enable TLS encryption in the GRPC server
          //
          // Default: `false`
          withEnabled(enabled): { receive+: { grpc+: { server+: { tls+: { enabled: enabled } } } } },
          // Existing secret containing your own TLS certificates
          withExistingSecret(existingSecret): { receive+: { grpc+: { server+: { tls+: { existingSecret: existingSecret } } } } },
          // Existing secret containing your own TLS certificates
          //
          // **Note:** This function merges passed data with existing values
          withExistingSecretMixin(existingSecret): { receive+: { grpc+: { server+: { tls+: { existingSecret+: existingSecret } } } } },
          // TLS Key for GRPC server - ignored if existingSecret is provided
          //
          // Default: `""`
          withKey(key): { receive+: { grpc+: { server+: { tls+: { key: key } } } } },
        },
        withTls(tls): { receive+: { grpc+: { server+: { tls: tls } } } },
        // **Note:** This function merges passed data with existing values
        withTlsMixin(tls): { receive+: { grpc+: { server+: { tls+: tls } } } },
      },
      withServer(server): { receive+: { grpc+: { server: server } } },
      // **Note:** This function merges passed data with existing values
      withServerMixin(server): { receive+: { grpc+: { server+: server } } },
    },
    ingress: {
      // Transforms each element using the function f.
      mapExtraHosts(f): { receive+: { ingress+: { extraHosts: std.map(f, super.extraHosts) } } },
      // Transforms each element using the function f.
      mapExtraRules(f): { receive+: { ingress+: { extraRules: std.map(f, super.extraRules) } } },
      // Transforms each element using the function f.
      mapExtraTls(f): { receive+: { ingress+: { extraTls: std.map(f, super.extraTls) } } },
      // Transforms each element using the function f.
      mapSecrets(f): { receive+: { ingress+: { secrets: std.map(f, super.secrets) } } },
      // Additional annotations for the Ingress resource. To enable certificate autogeneration, place here your cert-manager annotations.
      withAnnotations(annotations): { receive+: { ingress+: { annotations: annotations } } },
      // Additional annotations for the Ingress resource. To enable certificate autogeneration, place here your cert-manager annotations.
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { receive+: { ingress+: { annotations+: annotations } } },
      // Override API Version (automatically detected if not set)
      //
      // Default: `""`
      withApiVersion(apiVersion): { receive+: { ingress+: { apiVersion: apiVersion } } },
      // Set to true to enable ingress record generation
      //
      // Default: `false`
      withEnabled(enabled): { receive+: { ingress+: { enabled: enabled } } },
      // The list of additional hostnames to be covered with this ingress record.
      withExtraHosts(extraHosts): { receive+: { ingress+: { extraHosts: if std.isArray(v=extraHosts) then extraHosts else [extraHosts] } } },
      // The list of additional hostnames to be covered with this ingress record.
      //
      // **Note:** This function appends passed data to existing values
      withExtraHostsMixin(extraHosts): { receive+: { ingress+: { extraHosts+: if std.isArray(v=extraHosts) then extraHosts else [extraHosts] } } },
      // Additional rules to be covered with this ingress record
      withExtraRules(extraRules): { receive+: { ingress+: { extraRules: if std.isArray(v=extraRules) then extraRules else [extraRules] } } },
      // Additional rules to be covered with this ingress record
      //
      // **Note:** This function appends passed data to existing values
      withExtraRulesMixin(extraRules): { receive+: { ingress+: { extraRules+: if std.isArray(v=extraRules) then extraRules else [extraRules] } } },
      // The tls configuration for additional hostnames to be covered with this ingress record.
      withExtraTls(extraTls): { receive+: { ingress+: { extraTls: if std.isArray(v=extraTls) then extraTls else [extraTls] } } },
      // The tls configuration for additional hostnames to be covered with this ingress record.
      //
      // **Note:** This function appends passed data to existing values
      withExtraTlsMixin(extraTls): { receive+: { ingress+: { extraTls+: if std.isArray(v=extraTls) then extraTls else [extraTls] } } },
      // When the ingress is enabled, a host pointing to this will be created
      //
      // Default: `"thanos-receive.local"`
      withHostname(hostname): { receive+: { ingress+: { hostname: hostname } } },
      // IngressClass that will be be used to implement the Ingress (Kubernetes 1.18+)
      //
      // Default: `""`
      withIngressClassName(ingressClassName): { receive+: { ingress+: { ingressClassName: ingressClassName } } },
      // Additional label for the Ingress resource.
      withLabels(labels): { receive+: { ingress+: { labels: labels } } },
      // Additional label for the Ingress resource.
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { receive+: { ingress+: { labels+: labels } } },
      // Ingress Path
      //
      // Default: `"/"`
      withPath(path): { receive+: { ingress+: { path: path } } },
      // Ingress Path type
      //
      // Default: `"ImplementationSpecific"`
      withPathType(pathType): { receive+: { ingress+: { pathType: pathType } } },
      // If you're providing your own certificates, please use this to add the certificates as secrets
      withSecrets(secrets): { receive+: { ingress+: { secrets: if std.isArray(v=secrets) then secrets else [secrets] } } },
      // If you're providing your own certificates, please use this to add the certificates as secrets
      //
      // **Note:** This function appends passed data to existing values
      withSecretsMixin(secrets): { receive+: { ingress+: { secrets+: if std.isArray(v=secrets) then secrets else [secrets] } } },
      // Create a TLS secret for this ingress record using self-signed certificates generated by Helm
      //
      // Default: `false`
      withSelfSigned(selfSigned): { receive+: { ingress+: { selfSigned: selfSigned } } },
      // Enable TLS configuration for the hostname defined at `receive.ingress.hostname` parameter
      //
      // Default: `false`
      withTls(tls): { receive+: { ingress+: { tls: tls } } },
    },
    livenessProbe: {
      // Enable livenessProbe on Thanos Receive containers
      //
      // Default: `true`
      withEnabled(enabled): { receive+: { livenessProbe+: { enabled: enabled } } },
      // Failure threshold for livenessProbe
      //
      // Default: `6`
      withFailureThreshold(failureThreshold): { receive+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for livenessProbe
      //
      // Default: `30`
      withInitialDelaySeconds(initialDelaySeconds): { receive+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for livenessProbe
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { receive+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for livenessProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { receive+: { livenessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for livenessProbe
      //
      // Default: `30`
      withTimeoutSeconds(timeoutSeconds): { receive+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Transforms each element using the function f.
    mapArgs(f): { receive+: { args: std.map(f, super.args) } },
    // Transforms each element using the function f.
    mapCommand(f): { receive+: { command: std.map(f, super.command) } },
    // Transforms each element using the function f.
    mapConfig(f): { receive+: { config: std.map(f, super.config) } },
    // Transforms each element using the function f.
    mapExtraEnvVars(f): { receive+: { extraEnvVars: std.map(f, super.extraEnvVars) } },
    // Transforms each element using the function f.
    mapExtraFlags(f): { receive+: { extraFlags: std.map(f, super.extraFlags) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { receive+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { receive+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapHostAliases(f): { receive+: { hostAliases: std.map(f, super.hostAliases) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { receive+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapSidecars(f): { receive+: { sidecars: std.map(f, super.sidecars) } },
    // Transforms each element using the function f.
    mapTolerations(f): { receive+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { receive+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    networkPolicy: {
      // Transforms each element using the function f.
      mapExtraEgress(f): { receive+: { networkPolicy+: { extraEgress: std.map(f, super.extraEgress) } } },
      // Transforms each element using the function f.
      mapExtraIngress(f): { receive+: { networkPolicy+: { extraIngress: std.map(f, super.extraIngress) } } },
      // Don't require client label for connections
      //
      // Default: `true`
      withAllowExternal(allowExternal): { receive+: { networkPolicy+: { allowExternal: allowExternal } } },
      // Allow the pod to access any range of port and all destinations.
      //
      // Default: `true`
      withAllowExternalEgress(allowExternalEgress): { receive+: { networkPolicy+: { allowExternalEgress: allowExternalEgress } } },
      // Specifies whether a NetworkPolicy should be created
      //
      // Default: `true`
      withEnabled(enabled): { receive+: { networkPolicy+: { enabled: enabled } } },
      // [array] Add extra ingress rules to the NetworkPolicy
      withExtraEgress(extraEgress): { receive+: { networkPolicy+: { extraEgress: if std.isArray(v=extraEgress) then extraEgress else [extraEgress] } } },
      // [array] Add extra ingress rules to the NetworkPolicy
      //
      // **Note:** This function appends passed data to existing values
      withExtraEgressMixin(extraEgress): { receive+: { networkPolicy+: { extraEgress+: if std.isArray(v=extraEgress) then extraEgress else [extraEgress] } } },
      // [array] Add extra ingress rules to the NetworkPolicy
      withExtraIngress(extraIngress): { receive+: { networkPolicy+: { extraIngress: if std.isArray(v=extraIngress) then extraIngress else [extraIngress] } } },
      // [array] Add extra ingress rules to the NetworkPolicy
      //
      // **Note:** This function appends passed data to existing values
      withExtraIngressMixin(extraIngress): { receive+: { networkPolicy+: { extraIngress+: if std.isArray(v=extraIngress) then extraIngress else [extraIngress] } } },
      // [object] Labels to match to allow traffic from other namespaces
      withIngressNSMatchLabels(ingressNSMatchLabels): { receive+: { networkPolicy+: { ingressNSMatchLabels: ingressNSMatchLabels } } },
      // [object] Labels to match to allow traffic from other namespaces
      //
      // **Note:** This function merges passed data with existing values
      withIngressNSMatchLabelsMixin(ingressNSMatchLabels): { receive+: { networkPolicy+: { ingressNSMatchLabels+: ingressNSMatchLabels } } },
      // [object] Pod labels to match to allow traffic from other namespaces
      withIngressNSPodMatchLabels(ingressNSPodMatchLabels): { receive+: { networkPolicy+: { ingressNSPodMatchLabels: ingressNSPodMatchLabels } } },
      // [object] Pod labels to match to allow traffic from other namespaces
      //
      // **Note:** This function merges passed data with existing values
      withIngressNSPodMatchLabelsMixin(ingressNSPodMatchLabels): { receive+: { networkPolicy+: { ingressNSPodMatchLabels+: ingressNSPodMatchLabels } } },
    },
    nodeAffinityPreset: {
      // Transforms each element using the function f.
      mapValues(f): { receive+: { nodeAffinityPreset+: { values: std.map(f, super.values) } } },
      // Thanos Receive node label key to match. Ignored if `receive.affinity` is set.
      //
      // Default: `""`
      withKey(key): { receive+: { nodeAffinityPreset+: { key: key } } },
      // Thanos Receive node affinity preset type. Ignored if `receive.affinity` is set. Allowed values: `soft` or `hard`
      //
      // Default: `""`
      withType(type): { receive+: { nodeAffinityPreset+: { type: type } } },
      // Thanos Receive node label values to match. Ignored if `receive.affinity` is set.
      withValues(values): { receive+: { nodeAffinityPreset+: { values: if std.isArray(v=values) then values else [values] } } },
      // Thanos Receive node label values to match. Ignored if `receive.affinity` is set.
      //
      // **Note:** This function appends passed data to existing values
      withValuesMixin(values): { receive+: { nodeAffinityPreset+: { values+: if std.isArray(v=values) then values else [values] } } },
    },
    pdb: {
      // Enable/disable a Pod Disruption Budget creation for Thanos Receive
      //
      // Default: `true`
      withCreate(create): { receive+: { pdb+: { create: create } } },
      // Maximum number/percentage of pods that may be made unavailable
      //
      // Default: `""`
      withMaxUnavailable(maxUnavailable): { receive+: { pdb+: { maxUnavailable: maxUnavailable } } },
      // Minimum number/percentage of pods that should remain scheduled
      //
      // Default: `""`
      withMinAvailable(minAvailable): { receive+: { pdb+: { minAvailable: minAvailable } } },
    },
    persistence: {
      // Transforms each element using the function f.
      mapAccessModes(f): { receive+: { persistence+: { accessModes: std.map(f, super.accessModes) } } },
      // PVC Access Modes for data volume
      withAccessModes(accessModes): { receive+: { persistence+: { accessModes: if std.isArray(v=accessModes) then accessModes else [accessModes] } } },
      // PVC Access Modes for data volume
      //
      // **Note:** This function appends passed data to existing values
      withAccessModesMixin(accessModes): { receive+: { persistence+: { accessModes+: if std.isArray(v=accessModes) then accessModes else [accessModes] } } },
      // Annotations for the PVC
      withAnnotations(annotations): { receive+: { persistence+: { annotations: annotations } } },
      // Annotations for the PVC
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { receive+: { persistence+: { annotations+: annotations } } },
      // Enable data persistence using PVC(s) on Thanos Receive pods
      //
      // Default: `true`
      withEnabled(enabled): { receive+: { persistence+: { enabled: enabled } } },
      // Name of an existing PVC to use
      //
      // Default: `""`
      withExistingClaim(existingClaim): { receive+: { persistence+: { existingClaim: existingClaim } } },
      // Labels for the PVC
      withLabels(labels): { receive+: { persistence+: { labels: labels } } },
      // Labels for the PVC
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { receive+: { persistence+: { labels+: labels } } },
      // PVC Storage Request for data volume
      //
      // Default: `"8Gi"`
      withSize(size): { receive+: { persistence+: { size: size } } },
      // Specify the `storageClass` used to provision the volume
      //
      // Default: `""`
      withStorageClass(storageClass): { receive+: { persistence+: { storageClass: storageClass } } },
    },
    persistentVolumeClaimRetentionPolicy: {
      // Enable Persistent volume retention policy for Thanos Receive Statefulset
      //
      // Default: `false`
      withEnabled(enabled): { receive+: { persistentVolumeClaimRetentionPolicy+: { enabled: enabled } } },
      // Volume retention behavior that applies when the StatefulSet is deleted
      //
      // Default: `"Retain"`
      withWhenDeleted(whenDeleted): { receive+: { persistentVolumeClaimRetentionPolicy+: { whenDeleted: whenDeleted } } },
      // Volume retention behavior when the replica count of the StatefulSet is reduced
      //
      // Default: `"Retain"`
      withWhenScaled(whenScaled): { receive+: { persistentVolumeClaimRetentionPolicy+: { whenScaled: whenScaled } } },
    },
    podSecurityContext: {
      // Transforms each element using the function f.
      mapSupplementalGroups(f): { receive+: { podSecurityContext+: { supplementalGroups: std.map(f, super.supplementalGroups) } } },
      // Transforms each element using the function f.
      mapSysctls(f): { receive+: { podSecurityContext+: { sysctls: std.map(f, super.sysctls) } } },
      // Enable security context for the Thanos Receive pods
      //
      // Default: `true`
      withEnabled(enabled): { receive+: { podSecurityContext+: { enabled: enabled } } },
      // Group ID for the filesystem used by Thanos Receive pods
      //
      // Default: `1001`
      withFsGroup(fsGroup): { receive+: { podSecurityContext+: { fsGroup: fsGroup } } },
      // Set filesystem group change policy
      //
      // Default: `"Always"`
      withFsGroupChangePolicy(fsGroupChangePolicy): { receive+: { podSecurityContext+: { fsGroupChangePolicy: fsGroupChangePolicy } } },
      // Set filesystem extra groups
      withSupplementalGroups(supplementalGroups): { receive+: { podSecurityContext+: { supplementalGroups: if std.isArray(v=supplementalGroups) then supplementalGroups else [supplementalGroups] } } },
      // Set filesystem extra groups
      //
      // **Note:** This function appends passed data to existing values
      withSupplementalGroupsMixin(supplementalGroups): { receive+: { podSecurityContext+: { supplementalGroups+: if std.isArray(v=supplementalGroups) then supplementalGroups else [supplementalGroups] } } },
      // Set kernel settings using the sysctl interface
      withSysctls(sysctls): { receive+: { podSecurityContext+: { sysctls: if std.isArray(v=sysctls) then sysctls else [sysctls] } } },
      // Set kernel settings using the sysctl interface
      //
      // **Note:** This function appends passed data to existing values
      withSysctlsMixin(sysctls): { receive+: { podSecurityContext+: { sysctls+: if std.isArray(v=sysctls) then sysctls else [sysctls] } } },
    },
    readinessProbe: {
      // Enable readinessProbe on Thanos Receive containers
      //
      // Default: `true`
      withEnabled(enabled): { receive+: { readinessProbe+: { enabled: enabled } } },
      // Failure threshold for readinessProbe
      //
      // Default: `6`
      withFailureThreshold(failureThreshold): { receive+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for readinessProbe
      //
      // Default: `30`
      withInitialDelaySeconds(initialDelaySeconds): { receive+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for readinessProbe
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { receive+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for readinessProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { receive+: { readinessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for readinessProbe
      //
      // Default: `30`
      withTimeoutSeconds(timeoutSeconds): { receive+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    service: {
      headless: {
        // Annotations for the headless service.
        withAnnotations(annotations): { receive+: { service+: { headless+: { annotations: annotations } } } },
        // Annotations for the headless service.
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { receive+: { service+: { headless+: { annotations+: annotations } } } },
      },
      // Transforms each element using the function f.
      mapExtraPorts(f): { receive+: { service+: { extraPorts: std.map(f, super.extraPorts) } } },
      // Transforms each element using the function f.
      mapIpFamilies(f): { receive+: { service+: { ipFamilies: std.map(f, super.ipFamilies) } } },
      // Transforms each element using the function f.
      mapLoadBalancerSourceRanges(f): { receive+: { service+: { loadBalancerSourceRanges: std.map(f, super.loadBalancerSourceRanges) } } },
      nodePorts: {
        // Specify the Thanos Receive Cap'n'Proto nodePort value for the LoadBalancer and NodePort service types
        //
        // Default: `""`
        withCapnproto(capnproto): { receive+: { service+: { nodePorts+: { capnproto: capnproto } } } },
        // Specify the Thanos Receive GRPC nodePort value for the LoadBalancer and NodePort service types
        //
        // Default: `""`
        withGrpc(grpc): { receive+: { service+: { nodePorts+: { grpc: grpc } } } },
        // Specify the Thanos Receive HTTP nodePort value for the LoadBalancer and NodePort service types
        //
        // Default: `""`
        withHttp(http): { receive+: { service+: { nodePorts+: { http: http } } } },
        // Specify the Thanos Receive Remote-write nodePort value for the LoadBalancer and NodePort service types
        //
        // Default: `""`
        withRemote(remote): { receive+: { service+: { nodePorts+: { remote: remote } } } },
      },
      ports: {
        // Thanos Receive service Cap'n'Proto port
        //
        // Default: `19391`
        withCapnproto(capnproto): { receive+: { service+: { ports+: { capnproto: capnproto } } } },
        // Thanos Receive service GRPC port
        //
        // Default: `10901`
        withGrpc(grpc): { receive+: { service+: { ports+: { grpc: grpc } } } },
        // Thanos Receive service HTTP port
        //
        // Default: `10902`
        withHttp(http): { receive+: { service+: { ports+: { http: http } } } },
        // Thanos Receive service Remote-write port
        //
        // Default: `19291`
        withRemote(remote): { receive+: { service+: { ports+: { remote: remote } } } },
      },
      // Additional Headless service
      //
      // Default: `false`
      withAdditionalHeadless(additionalHeadless): { receive+: { service+: { additionalHeadless: additionalHeadless } } },
      // Annotations for Thanos Receive service
      withAnnotations(annotations): { receive+: { service+: { annotations: annotations } } },
      // Annotations for Thanos Receive service
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { receive+: { service+: { annotations+: annotations } } },
      // Thanos Receive service clusterIP IP
      //
      // Default: `""`
      withClusterIP(clusterIP): { receive+: { service+: { clusterIP: clusterIP } } },
      // Thanos Receive service externalTrafficPolicy
      //
      // Default: `"Cluster"`
      withExternalTrafficPolicy(externalTrafficPolicy): { receive+: { service+: { externalTrafficPolicy: externalTrafficPolicy } } },
      // Extra ports to expose in the Thanos Receive service
      withExtraPorts(extraPorts): { receive+: { service+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // Extra ports to expose in the Thanos Receive service
      //
      // **Note:** This function appends passed data to existing values
      withExtraPortsMixin(extraPorts): { receive+: { service+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      withHeadless(headless): { receive+: { service+: { headless: headless } } },
      // **Note:** This function merges passed data with existing values
      withHeadlessMixin(headless): { receive+: { service+: { headless+: headless } } },
      // A list of IP families for the Service that should be supported, in the order in which they should be applied. Can be "IPv4" and/or "IPv6".
      withIpFamilies(ipFamilies): { receive+: { service+: { ipFamilies: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } } },
      // A list of IP families for the Service that should be supported, in the order in which they should be applied. Can be "IPv4" and/or "IPv6".
      //
      // **Note:** This function appends passed data to existing values
      withIpFamiliesMixin(ipFamilies): { receive+: { service+: { ipFamilies+: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } } },
      // Sets the IP family policy for the Service to be able to configure dual-stack; see [Configure dual-stack](https://kubernetes.io/docs/concepts/services-networking/dual-stack/#services).
      //
      // Default: `""`
      withIpFamilyPolicy(ipFamilyPolicy): { receive+: { service+: { ipFamilyPolicy: ipFamilyPolicy } } },
      // Selector for Thanos receive service
      withLabelSelectorsOverride(labelSelectorsOverride): { receive+: { service+: { labelSelectorsOverride: labelSelectorsOverride } } },
      // Selector for Thanos receive service
      //
      // **Note:** This function merges passed data with existing values
      withLabelSelectorsOverrideMixin(labelSelectorsOverride): { receive+: { service+: { labelSelectorsOverride+: labelSelectorsOverride } } },
      // Extra labels for Thanos Receive service
      withLabels(labels): { receive+: { service+: { labels: labels } } },
      // Extra labels for Thanos Receive service
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { receive+: { service+: { labels+: labels } } },
      // Load balancer IP if service type is `LoadBalancer`
      //
      // Default: `""`
      withLoadBalancerIP(loadBalancerIP): { receive+: { service+: { loadBalancerIP: loadBalancerIP } } },
      // Addresses that are allowed when service is LoadBalancer
      withLoadBalancerSourceRanges(loadBalancerSourceRanges): { receive+: { service+: { loadBalancerSourceRanges: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } },
      // Addresses that are allowed when service is LoadBalancer
      //
      // **Note:** This function appends passed data to existing values
      withLoadBalancerSourceRangesMixin(loadBalancerSourceRanges): { receive+: { service+: { loadBalancerSourceRanges+: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } },
      withNodePorts(nodePorts): { receive+: { service+: { nodePorts: nodePorts } } },
      // **Note:** This function merges passed data with existing values
      withNodePortsMixin(nodePorts): { receive+: { service+: { nodePorts+: nodePorts } } },
      withPorts(ports): { receive+: { service+: { ports: ports } } },
      // **Note:** This function merges passed data with existing values
      withPortsMixin(ports): { receive+: { service+: { ports+: ports } } },
      // Kubernetes service type
      //
      // Default: `"ClusterIP"`
      withType(type): { receive+: { service+: { type: type } } },
    },
    serviceAccount: {
      // Annotations for Thanos Receive Service Account
      withAnnotations(annotations): { receive+: { serviceAccount+: { annotations: annotations } } },
      // Annotations for Thanos Receive Service Account
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { receive+: { serviceAccount+: { annotations+: annotations } } },
      // Enable/disable auto mounting of the service account token
      //
      // Default: `false`
      withAutomountServiceAccountToken(automountServiceAccountToken): { receive+: { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } } },
      // Specifies whether a ServiceAccount should be created
      //
      // Default: `true`
      withCreate(create): { receive+: { serviceAccount+: { create: create } } },
      // Name of the service account to use. If not set and create is true, a name is generated using the fullname template.
      //
      // Default: `""`
      withName(name): { receive+: { serviceAccount+: { name: name } } },
    },
    startupProbe: {
      // Enable startupProbe on Thanos Receive containers
      //
      // Default: `false`
      withEnabled(enabled): { receive+: { startupProbe+: { enabled: enabled } } },
      // Failure threshold for startupProbe
      //
      // Default: `15`
      withFailureThreshold(failureThreshold): { receive+: { startupProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for startupProbe
      //
      // Default: `5`
      withInitialDelaySeconds(initialDelaySeconds): { receive+: { startupProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for startupProbe
      //
      // Default: `5`
      withPeriodSeconds(periodSeconds): { receive+: { startupProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for startupProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { receive+: { startupProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for startupProbe
      //
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { receive+: { startupProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    updateStrategy: {
      // Update strategy type for Thanos Receive replicas
      //
      // Default: `"RollingUpdate"`
      withType(type): { receive+: { updateStrategy+: { type: type } } },
    },
    // Thanos Receive affinity for pod assignment
    withAffinity(affinity): { receive+: { affinity: affinity } },
    // Thanos Receive affinity for pod assignment
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { receive+: { affinity+: affinity } },
    // Override default container args (useful when using custom images)
    withArgs(args): { receive+: { args: if std.isArray(v=args) then args else [args] } },
    // Override default container args (useful when using custom images)
    //
    // **Note:** This function appends passed data to existing values
    withArgsMixin(args): { receive+: { args+: if std.isArray(v=args) then args else [args] } },
    // Enable/disable auto mounting of the service account token only for the sts
    //
    // Default: `true`
    withAutomountServiceAccountToken(automountServiceAccountToken): { receive+: { automountServiceAccountToken: automountServiceAccountToken } },
    withAutoscaling(autoscaling): { receive+: { autoscaling: autoscaling } },
    // **Note:** This function merges passed data with existing values
    withAutoscalingMixin(autoscaling): { receive+: { autoscaling+: autoscaling } },
    // Override default container command (useful when using custom images)
    withCommand(command): { receive+: { command: if std.isArray(v=command) then command else [command] } },
    // Override default container command (useful when using custom images)
    //
    // **Note:** This function appends passed data to existing values
    withCommandMixin(command): { receive+: { command+: if std.isArray(v=command) then command else [command] } },
    // Receive Hashring configuration
    withConfig(config): { receive+: { config: if std.isArray(v=config) then config else [config] } },
    // Receive Hashring configuration
    //
    // **Note:** This function appends passed data to existing values
    withConfigMixin(config): { receive+: { config+: if std.isArray(v=config) then config else [config] } },
    withContainerPorts(containerPorts): { receive+: { containerPorts: containerPorts } },
    // **Note:** This function merges passed data with existing values
    withContainerPortsMixin(containerPorts): { receive+: { containerPorts+: containerPorts } },
    withContainerSecurityContext(containerSecurityContext): { receive+: { containerSecurityContext: containerSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { receive+: { containerSecurityContext+: containerSecurityContext } },
    // Custom livenessProbe that overrides the default one
    withCustomLivenessProbe(customLivenessProbe): { receive+: { customLivenessProbe: customLivenessProbe } },
    // Custom livenessProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomLivenessProbeMixin(customLivenessProbe): { receive+: { customLivenessProbe+: customLivenessProbe } },
    // Custom readinessProbe that overrides the default one
    withCustomReadinessProbe(customReadinessProbe): { receive+: { customReadinessProbe: customReadinessProbe } },
    // Custom readinessProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomReadinessProbeMixin(customReadinessProbe): { receive+: { customReadinessProbe+: customReadinessProbe } },
    // Custom startupProbe that overrides the default one
    withCustomStartupProbe(customStartupProbe): { receive+: { customStartupProbe: customStartupProbe } },
    // Custom startupProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomStartupProbeMixin(customStartupProbe): { receive+: { customStartupProbe+: customStartupProbe } },
    // Deployment pod DNS config
    withDnsConfig(dnsConfig): { receive+: { dnsConfig: dnsConfig } },
    // Deployment pod DNS config
    //
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { receive+: { dnsConfig+: dnsConfig } },
    // Deployment pod DNS policy
    //
    // Default: `""`
    withDnsPolicy(dnsPolicy): { receive+: { dnsPolicy: dnsPolicy } },
    // Enable/disable Thanos Receive component
    //
    // Default: `false`
    withEnabled(enabled): { receive+: { enabled: enabled } },
    // Name of existing ConfigMap with Thanos Receive Hashring configuration
    //
    // Default: `""`
    withExistingConfigmap(existingConfigmap): { receive+: { existingConfigmap: existingConfigmap } },
    // Specifies whether the Thanos Receive statefulset is scaled by an external autoscaler
    //
    // Default: `false`
    withExternalAutoscaler(externalAutoscaler): { receive+: { externalAutoscaler: externalAutoscaler } },
    // Extra environment variables for Thanos Receive container
    withExtraEnvVars(extraEnvVars): { receive+: { extraEnvVars: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Name of existing ConfigMap containing extra env vars for Thanos Receive nodes
    //
    // Default: `""`
    withExtraEnvVarsCM(extraEnvVarsCM): { receive+: { extraEnvVarsCM: extraEnvVarsCM } },
    // Extra environment variables for Thanos Receive container
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvVarsMixin(extraEnvVars): { receive+: { extraEnvVars+: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Name of existing Secret containing extra env vars for Thanos Receive nodes
    //
    // Default: `""`
    withExtraEnvVarsSecret(extraEnvVarsSecret): { receive+: { extraEnvVarsSecret: extraEnvVarsSecret } },
    // Extra Flags to passed to Thanos Receive
    withExtraFlags(extraFlags): { receive+: { extraFlags: if std.isArray(v=extraFlags) then extraFlags else [extraFlags] } },
    // Extra Flags to passed to Thanos Receive
    //
    // **Note:** This function appends passed data to existing values
    withExtraFlagsMixin(extraFlags): { receive+: { extraFlags+: if std.isArray(v=extraFlags) then extraFlags else [extraFlags] } },
    // Extra volume mounts to add to the receive container
    withExtraVolumeMounts(extraVolumeMounts): { receive+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Extra volume mounts to add to the receive container
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { receive+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Extra volumes to add to Thanos Receive
    withExtraVolumes(extraVolumes): { receive+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Extra volumes to add to Thanos Receive
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { receive+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    withGrpc(grpc): { receive+: { grpc: grpc } },
    // **Note:** This function merges passed data with existing values
    withGrpcMixin(grpc): { receive+: { grpc+: grpc } },
    // Deployment pod host aliases
    withHostAliases(hostAliases): { receive+: { hostAliases: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    // Deployment pod host aliases
    //
    // **Note:** This function appends passed data to existing values
    withHostAliasesMixin(hostAliases): { receive+: { hostAliases+: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    withIngress(ingress): { receive+: { ingress: ingress } },
    // **Note:** This function merges passed data with existing values
    withIngressMixin(ingress): { receive+: { ingress+: ingress } },
    // Add additional init containers to the Thanos Receive pods
    withInitContainers(initContainers): { receive+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Add additional init containers to the Thanos Receive pods
    //
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { receive+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // for the Thanos Receive container(s) to automate configuration before or after startup
    withLifecycleHooks(lifecycleHooks): { receive+: { lifecycleHooks: lifecycleHooks } },
    // for the Thanos Receive container(s) to automate configuration before or after startup
    //
    // **Note:** This function merges passed data with existing values
    withLifecycleHooksMixin(lifecycleHooks): { receive+: { lifecycleHooks+: lifecycleHooks } },
    withLivenessProbe(livenessProbe): { receive+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { receive+: { livenessProbe+: livenessProbe } },
    // Thanos Receive log format
    //
    // Default: `"logfmt"`
    withLogFormat(logFormat): { receive+: { logFormat: logFormat } },
    // Thanos Receive log level
    //
    // Default: `"info"`
    withLogLevel(logLevel): { receive+: { logLevel: logLevel } },
    // How many seconds a pod needs to be ready before killing the next, during update
    //
    // Default: `0`
    withMinReadySeconds(minReadySeconds): { receive+: { minReadySeconds: minReadySeconds } },
    // Mode to run receiver in. Valid options are "standalone" or "dual-mode"
    //
    // Default: `"standalone"`
    withMode(mode): { receive+: { mode: mode } },
    withNetworkPolicy(networkPolicy): { receive+: { networkPolicy: networkPolicy } },
    // **Note:** This function merges passed data with existing values
    withNetworkPolicyMixin(networkPolicy): { receive+: { networkPolicy+: networkPolicy } },
    withNodeAffinityPreset(nodeAffinityPreset): { receive+: { nodeAffinityPreset: nodeAffinityPreset } },
    // **Note:** This function merges passed data with existing values
    withNodeAffinityPresetMixin(nodeAffinityPreset): { receive+: { nodeAffinityPreset+: nodeAffinityPreset } },
    // Thanos Receive node labels for pod assignment
    withNodeSelector(nodeSelector): { receive+: { nodeSelector: nodeSelector } },
    // Thanos Receive node labels for pod assignment
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { receive+: { nodeSelector+: nodeSelector } },
    withPdb(pdb): { receive+: { pdb: pdb } },
    // **Note:** This function merges passed data with existing values
    withPdbMixin(pdb): { receive+: { pdb+: pdb } },
    withPersistence(persistence): { receive+: { persistence: persistence } },
    // **Note:** This function merges passed data with existing values
    withPersistenceMixin(persistence): { receive+: { persistence+: persistence } },
    withPersistentVolumeClaimRetentionPolicy(persistentVolumeClaimRetentionPolicy): { receive+: { persistentVolumeClaimRetentionPolicy: persistentVolumeClaimRetentionPolicy } },
    // **Note:** This function merges passed data with existing values
    withPersistentVolumeClaimRetentionPolicyMixin(persistentVolumeClaimRetentionPolicy): { receive+: { persistentVolumeClaimRetentionPolicy+: persistentVolumeClaimRetentionPolicy } },
    // Thanos Receive pod affinity preset
    //
    // Default: `""`
    withPodAffinityPreset(podAffinityPreset): { receive+: { podAffinityPreset: podAffinityPreset } },
    // Annotations for Thanos Receive pods
    withPodAnnotations(podAnnotations): { receive+: { podAnnotations: podAnnotations } },
    // Annotations for Thanos Receive pods
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { receive+: { podAnnotations+: podAnnotations } },
    // Thanos Receive pod anti-affinity preset. Ignored if `ruler.affinity` is set. Allowed values: `soft` or `hard`
    //
    // Default: `"soft"`
    withPodAntiAffinityPreset(podAntiAffinityPreset): { receive+: { podAntiAffinityPreset: podAntiAffinityPreset } },
    // Thanos Receive pod labels
    withPodLabels(podLabels): { receive+: { podLabels: podLabels } },
    // Thanos Receive pod labels
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { receive+: { podLabels+: podLabels } },
    // ## @param receive.podManagementPolicy Statefulset Pod management policy: OrderedReady (default) or Parallel
    //
    // Default: `"OrderedReady"`
    withPodManagementPolicy(podManagementPolicy): { receive+: { podManagementPolicy: podManagementPolicy } },
    withPodSecurityContext(podSecurityContext): { receive+: { podSecurityContext: podSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { receive+: { podSecurityContext+: podSecurityContext } },
    // Thanos Receive priorityClassName
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { receive+: { priorityClassName: priorityClassName } },
    withReadinessProbe(readinessProbe): { receive+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { receive+: { readinessProbe+: readinessProbe } },
    // Number of Thanos Receive replicas to deploy
    //
    // Default: `1`
    withReplicaCount(replicaCount): { receive+: { replicaCount: replicaCount } },
    // Label to treat as a replica indicator along which data is de-duplicated
    //
    // Default: `"replica"`
    withReplicaLabel(replicaLabel): { receive+: { replicaLabel: replicaLabel } },
    // Thanos Receive replication-factor
    //
    // Default: `1`
    withReplicationFactor(replicationFactor): { receive+: { replicationFactor: replicationFactor } },
    // Thanos Receive replication-protocol
    //
    // Default: `"capnproto"`
    withReplicationProtocol(replicationProtocol): { receive+: { replicationProtocol: replicationProtocol } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    withResources(resources): { receive+: { resources: resources } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { receive+: { resources+: resources } },
    // Set container resources according to one common preset (allowed values: none, nano, micro, small, medium, large, xlarge, 2xlarge). This is ignored if receive.resources is set (receive.resources is recommended for production).
    //
    // Default: `"nano"`
    withResourcesPreset(resourcesPreset): { receive+: { resourcesPreset: resourcesPreset } },
    // The number of old history to retain to allow rollback
    //
    // Default: `10`
    withRevisionHistoryLimit(revisionHistoryLimit): { receive+: { revisionHistoryLimit: revisionHistoryLimit } },
    // Name of the k8s scheduler (other than default) for Thanos Receive pods
    //
    // Default: `""`
    withSchedulerName(schedulerName): { receive+: { schedulerName: schedulerName } },
    withService(service): { receive+: { service: service } },
    withServiceAccount(serviceAccount): { receive+: { serviceAccount: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { receive+: { serviceAccount+: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { receive+: { service+: service } },
    // Extra containers running as sidecars to Thanos Receive pods
    withSidecars(sidecars): { receive+: { sidecars: if std.isArray(v=sidecars) then sidecars else [sidecars] } },
    // Extra containers running as sidecars to Thanos Receive pods
    //
    // **Note:** This function appends passed data to existing values
    withSidecarsMixin(sidecars): { receive+: { sidecars+: if std.isArray(v=sidecars) then sidecars else [sidecars] } },
    withStartupProbe(startupProbe): { receive+: { startupProbe: startupProbe } },
    // **Note:** This function merges passed data with existing values
    withStartupProbeMixin(startupProbe): { receive+: { startupProbe+: startupProbe } },
    // Thanos Receive statefulset annotations
    withStatefulsetAnnotations(statefulsetAnnotations): { receive+: { statefulsetAnnotations: statefulsetAnnotations } },
    // Thanos Receive statefulset annotations
    //
    // **Note:** This function merges passed data with existing values
    withStatefulsetAnnotationsMixin(statefulsetAnnotations): { receive+: { statefulsetAnnotations+: statefulsetAnnotations } },
    // Thanos Receive statefulset labels
    withStatefulsetLabels(statefulsetLabels): { receive+: { statefulsetLabels: statefulsetLabels } },
    // Thanos Receive statefulset labels
    //
    // **Note:** This function merges passed data with existing values
    withStatefulsetLabelsMixin(statefulsetLabels): { receive+: { statefulsetLabels+: statefulsetLabels } },
    // for the Thanos Receive containers(s) to extend the grace period
    //
    // Default: `""`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { receive+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    // Thanos Receive tolerations for pod assignment
    withTolerations(tolerations): { receive+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Thanos Receive tolerations for pod assignment
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { receive+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Topology Spread Constraints for Thanos Receive pods assignment spread across your cluster among failure-domains
    withTopologySpreadConstraints(topologySpreadConstraints): { receive+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Topology Spread Constraints for Thanos Receive pods assignment spread across your cluster among failure-domains
    //
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { receive+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Thanos Receive path to the time series database
    //
    // Default: `""`
    withTsdbPath(tsdbPath): { receive+: { tsdbPath: tsdbPath } },
    // Thanos Receive TSDB retention period
    //
    // Default: `"15d"`
    withTsdbRetention(tsdbRetention): { receive+: { tsdbRetention: tsdbRetention } },
    withUpdateStrategy(updateStrategy): { receive+: { updateStrategy: updateStrategy } },
    // **Note:** This function merges passed data with existing values
    withUpdateStrategyMixin(updateStrategy): { receive+: { updateStrategy+: updateStrategy } },
  },
  receiveDistributor: {
    autoscaling: {
      // HPA Behavior
      withBehavior(behavior): { receiveDistributor+: { autoscaling+: { behavior: behavior } } },
      // HPA Behavior
      //
      // **Note:** This function merges passed data with existing values
      withBehaviorMixin(behavior): { receiveDistributor+: { autoscaling+: { behavior+: behavior } } },
      // Enable autoscaling for Thanos Receive Distributor
      //
      // Default: `false`
      withEnabled(enabled): { receiveDistributor+: { autoscaling+: { enabled: enabled } } },
      // Maximum number of Thanos Receive Distributor replicas
      //
      // Default: `""`
      withMaxReplicas(maxReplicas): { receiveDistributor+: { autoscaling+: { maxReplicas: maxReplicas } } },
      // Minimum number of Thanos Receive Distributor replicas
      //
      // Default: `""`
      withMinReplicas(minReplicas): { receiveDistributor+: { autoscaling+: { minReplicas: minReplicas } } },
      // Target CPU utilization percentage
      //
      // Default: `""`
      withTargetCPU(targetCPU): { receiveDistributor+: { autoscaling+: { targetCPU: targetCPU } } },
      // Target Memory utilization percentage
      //
      // Default: `""`
      withTargetMemory(targetMemory): { receiveDistributor+: { autoscaling+: { targetMemory: targetMemory } } },
    },
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { receiveDistributor+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        // List of capabilities to be dropped
        withDrop(drop): { receiveDistributor+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // List of capabilities to be dropped
        //
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { receiveDistributor+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      seccompProfile: {
        // Set container's Security Context seccomp profile
        //
        // Default: `"RuntimeDefault"`
        withType(type): { receiveDistributor+: { containerSecurityContext+: { seccompProfile+: { type: type } } } },
      },
      // Set container's Security Context allowPrivilegeEscalation
      //
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { receiveDistributor+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { receiveDistributor+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { receiveDistributor+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Enabled containers' Security Context
      //
      // Default: `true`
      withEnabled(enabled): { receiveDistributor+: { containerSecurityContext+: { enabled: enabled } } },
      // Set container's Security Context privileged
      //
      // Default: `false`
      withPrivileged(privileged): { receiveDistributor+: { containerSecurityContext+: { privileged: privileged } } },
      // Set container's Security Context readOnlyRootFilesystem
      //
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { receiveDistributor+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      // Set containers' Security Context runAsGroup
      //
      // Default: `1001`
      withRunAsGroup(runAsGroup): { receiveDistributor+: { containerSecurityContext+: { runAsGroup: runAsGroup } } },
      // Set container's Security Context runAsNonRoot
      //
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { receiveDistributor+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } },
      // Set containers' Security Context runAsUser
      //
      // Default: `1001`
      withRunAsUser(runAsUser): { receiveDistributor+: { containerSecurityContext+: { runAsUser: runAsUser } } },
      // [object,nullable] Set SELinux options in container
      withSeLinuxOptions(seLinuxOptions): { receiveDistributor+: { containerSecurityContext+: { seLinuxOptions: seLinuxOptions } } },
      // [object,nullable] Set SELinux options in container
      //
      // **Note:** This function merges passed data with existing values
      withSeLinuxOptionsMixin(seLinuxOptions): { receiveDistributor+: { containerSecurityContext+: { seLinuxOptions+: seLinuxOptions } } },
      withSeccompProfile(seccompProfile): { receiveDistributor+: { containerSecurityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { receiveDistributor+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } },
    },
    livenessProbe: {
      // Enable livenessProbe on Thanos Receive Distributor containers
      //
      // Default: `true`
      withEnabled(enabled): { receiveDistributor+: { livenessProbe+: { enabled: enabled } } },
      // Failure threshold for livenessProbe
      //
      // Default: `6`
      withFailureThreshold(failureThreshold): { receiveDistributor+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for livenessProbe
      //
      // Default: `30`
      withInitialDelaySeconds(initialDelaySeconds): { receiveDistributor+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for livenessProbe
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { receiveDistributor+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for livenessProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { receiveDistributor+: { livenessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for livenessProbe
      //
      // Default: `30`
      withTimeoutSeconds(timeoutSeconds): { receiveDistributor+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Transforms each element using the function f.
    mapArgs(f): { receiveDistributor+: { args: std.map(f, super.args) } },
    // Transforms each element using the function f.
    mapCommand(f): { receiveDistributor+: { command: std.map(f, super.command) } },
    // Transforms each element using the function f.
    mapExtraEnvVars(f): { receiveDistributor+: { extraEnvVars: std.map(f, super.extraEnvVars) } },
    // Transforms each element using the function f.
    mapExtraFlags(f): { receiveDistributor+: { extraFlags: std.map(f, super.extraFlags) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { receiveDistributor+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { receiveDistributor+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapHostAliases(f): { receiveDistributor+: { hostAliases: std.map(f, super.hostAliases) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { receiveDistributor+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapSidecars(f): { receiveDistributor+: { sidecars: std.map(f, super.sidecars) } },
    // Transforms each element using the function f.
    mapTolerations(f): { receiveDistributor+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { receiveDistributor+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    nodeAffinityPreset: {
      // Transforms each element using the function f.
      mapValues(f): { receiveDistributor+: { nodeAffinityPreset+: { values: std.map(f, super.values) } } },
      // Thanos Receive node label key to match. Ignored if `receiveDistributor.affinity` is set.
      //
      // Default: `""`
      withKey(key): { receiveDistributor+: { nodeAffinityPreset+: { key: key } } },
      // Thanos Receive node affinity preset type. Ignored if `receiveDistributor.affinity` is set. Allowed values: `soft` or `hard`
      //
      // Default: `""`
      withType(type): { receiveDistributor+: { nodeAffinityPreset+: { type: type } } },
      // Thanos Receive node label values to match. Ignored if `receiveDistributor.affinity` is set.
      withValues(values): { receiveDistributor+: { nodeAffinityPreset+: { values: if std.isArray(v=values) then values else [values] } } },
      // Thanos Receive node label values to match. Ignored if `receiveDistributor.affinity` is set.
      //
      // **Note:** This function appends passed data to existing values
      withValuesMixin(values): { receiveDistributor+: { nodeAffinityPreset+: { values+: if std.isArray(v=values) then values else [values] } } },
    },
    pdb: {
      // Enable/disable a Pod Disruption Budget creation for Thanos Receive Distributor
      //
      // Default: `true`
      withCreate(create): { receiveDistributor+: { pdb+: { create: create } } },
      // Maximum number/percentage of pods that may be made unavailable
      //
      // Default: `""`
      withMaxUnavailable(maxUnavailable): { receiveDistributor+: { pdb+: { maxUnavailable: maxUnavailable } } },
      // Minimum number/percentage of pods that should remain scheduled
      //
      // Default: `""`
      withMinAvailable(minAvailable): { receiveDistributor+: { pdb+: { minAvailable: minAvailable } } },
    },
    podSecurityContext: {
      // Transforms each element using the function f.
      mapSupplementalGroups(f): { receiveDistributor+: { podSecurityContext+: { supplementalGroups: std.map(f, super.supplementalGroups) } } },
      // Transforms each element using the function f.
      mapSysctls(f): { receiveDistributor+: { podSecurityContext+: { sysctls: std.map(f, super.sysctls) } } },
      // Enable security context for the Thanos Receive Distributor pods
      //
      // Default: `true`
      withEnabled(enabled): { receiveDistributor+: { podSecurityContext+: { enabled: enabled } } },
      // Group ID for the filesystem used by Thanos Receive Distributor pods
      //
      // Default: `1001`
      withFsGroup(fsGroup): { receiveDistributor+: { podSecurityContext+: { fsGroup: fsGroup } } },
      // Set filesystem group change policy
      //
      // Default: `"Always"`
      withFsGroupChangePolicy(fsGroupChangePolicy): { receiveDistributor+: { podSecurityContext+: { fsGroupChangePolicy: fsGroupChangePolicy } } },
      // Set filesystem extra groups
      withSupplementalGroups(supplementalGroups): { receiveDistributor+: { podSecurityContext+: { supplementalGroups: if std.isArray(v=supplementalGroups) then supplementalGroups else [supplementalGroups] } } },
      // Set filesystem extra groups
      //
      // **Note:** This function appends passed data to existing values
      withSupplementalGroupsMixin(supplementalGroups): { receiveDistributor+: { podSecurityContext+: { supplementalGroups+: if std.isArray(v=supplementalGroups) then supplementalGroups else [supplementalGroups] } } },
      // Set kernel settings using the sysctl interface
      withSysctls(sysctls): { receiveDistributor+: { podSecurityContext+: { sysctls: if std.isArray(v=sysctls) then sysctls else [sysctls] } } },
      // Set kernel settings using the sysctl interface
      //
      // **Note:** This function appends passed data to existing values
      withSysctlsMixin(sysctls): { receiveDistributor+: { podSecurityContext+: { sysctls+: if std.isArray(v=sysctls) then sysctls else [sysctls] } } },
    },
    readinessProbe: {
      // Enable readinessProbe on Thanos Receive Distributor containers
      //
      // Default: `true`
      withEnabled(enabled): { receiveDistributor+: { readinessProbe+: { enabled: enabled } } },
      // Failure threshold for readinessProbe
      //
      // Default: `6`
      withFailureThreshold(failureThreshold): { receiveDistributor+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for readinessProbe
      //
      // Default: `30`
      withInitialDelaySeconds(initialDelaySeconds): { receiveDistributor+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for readinessProbe
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { receiveDistributor+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for readinessProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { receiveDistributor+: { readinessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for readinessProbe
      //
      // Default: `30`
      withTimeoutSeconds(timeoutSeconds): { receiveDistributor+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    serviceAccount: {
      // Annotations for Thanos Receive Distributor Service Account
      withAnnotations(annotations): { receiveDistributor+: { serviceAccount+: { annotations: annotations } } },
      // Annotations for Thanos Receive Distributor Service Account
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { receiveDistributor+: { serviceAccount+: { annotations+: annotations } } },
      // Enable/disable auto mounting of the service account token
      //
      // Default: `false`
      withAutomountServiceAccountToken(automountServiceAccountToken): { receiveDistributor+: { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } } },
      // Specifies whether a ServiceAccount should be created
      //
      // Default: `true`
      withCreate(create): { receiveDistributor+: { serviceAccount+: { create: create } } },
      // Name of the service account to use. If not set and create is true, a name is generated using the fullname template.
      //
      // Default: `""`
      withName(name): { receiveDistributor+: { serviceAccount+: { name: name } } },
    },
    startupProbe: {
      // Enable startupProbe on Thanos Receive Distributor containers
      //
      // Default: `false`
      withEnabled(enabled): { receiveDistributor+: { startupProbe+: { enabled: enabled } } },
      // Failure threshold for startupProbe
      //
      // Default: `15`
      withFailureThreshold(failureThreshold): { receiveDistributor+: { startupProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for startupProbe
      //
      // Default: `5`
      withInitialDelaySeconds(initialDelaySeconds): { receiveDistributor+: { startupProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for startupProbe
      //
      // Default: `5`
      withPeriodSeconds(periodSeconds): { receiveDistributor+: { startupProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for startupProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { receiveDistributor+: { startupProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for startupProbe
      //
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { receiveDistributor+: { startupProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    updateStrategy: {
      // Update strategy type for Thanos Receive Distributor replicas
      //
      // Default: `"RollingUpdate"`
      withType(type): { receiveDistributor+: { updateStrategy+: { type: type } } },
    },
    // Thanos Receive Distributor affinity for pod assignment
    withAffinity(affinity): { receiveDistributor+: { affinity: affinity } },
    // Thanos Receive Distributor affinity for pod assignment
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { receiveDistributor+: { affinity+: affinity } },
    // Override default container args (useful when using custom images)
    withArgs(args): { receiveDistributor+: { args: if std.isArray(v=args) then args else [args] } },
    // Override default container args (useful when using custom images)
    //
    // **Note:** This function appends passed data to existing values
    withArgsMixin(args): { receiveDistributor+: { args+: if std.isArray(v=args) then args else [args] } },
    // Enable/disable auto mounting of the service account token only for the deployment
    //
    // Default: `true`
    withAutomountServiceAccountToken(automountServiceAccountToken): { receiveDistributor+: { automountServiceAccountToken: automountServiceAccountToken } },
    withAutoscaling(autoscaling): { receiveDistributor+: { autoscaling: autoscaling } },
    // **Note:** This function merges passed data with existing values
    withAutoscalingMixin(autoscaling): { receiveDistributor+: { autoscaling+: autoscaling } },
    // Override default container command (useful when using custom images)
    withCommand(command): { receiveDistributor+: { command: if std.isArray(v=command) then command else [command] } },
    // Override default container command (useful when using custom images)
    //
    // **Note:** This function appends passed data to existing values
    withCommandMixin(command): { receiveDistributor+: { command+: if std.isArray(v=command) then command else [command] } },
    withContainerSecurityContext(containerSecurityContext): { receiveDistributor+: { containerSecurityContext: containerSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { receiveDistributor+: { containerSecurityContext+: containerSecurityContext } },
    // Custom livenessProbe that overrides the default one
    withCustomLivenessProbe(customLivenessProbe): { receiveDistributor+: { customLivenessProbe: customLivenessProbe } },
    // Custom livenessProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomLivenessProbeMixin(customLivenessProbe): { receiveDistributor+: { customLivenessProbe+: customLivenessProbe } },
    // Custom readinessProbe that overrides the default one
    withCustomReadinessProbe(customReadinessProbe): { receiveDistributor+: { customReadinessProbe: customReadinessProbe } },
    // Custom readinessProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomReadinessProbeMixin(customReadinessProbe): { receiveDistributor+: { customReadinessProbe+: customReadinessProbe } },
    // Custom startupProbe that overrides the default one
    withCustomStartupProbe(customStartupProbe): { receiveDistributor+: { customStartupProbe: customStartupProbe } },
    // Custom startupProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomStartupProbeMixin(customStartupProbe): { receiveDistributor+: { customStartupProbe+: customStartupProbe } },
    // Deployment pod DNS config
    withDnsConfig(dnsConfig): { receiveDistributor+: { dnsConfig: dnsConfig } },
    // Deployment pod DNS config
    //
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { receiveDistributor+: { dnsConfig+: dnsConfig } },
    // Deployment pod DNS policy
    //
    // Default: `""`
    withDnsPolicy(dnsPolicy): { receiveDistributor+: { dnsPolicy: dnsPolicy } },
    // Enable/disable Thanos Receive Distributor component
    //
    // Default: `false`
    withEnabled(enabled): { receiveDistributor+: { enabled: enabled } },
    // Specifies whether the Thanos Receive Distributor deployment is scaled by an external autoscaler
    //
    // Default: `false`
    withExternalAutoscaler(externalAutoscaler): { receiveDistributor+: { externalAutoscaler: externalAutoscaler } },
    // Extra environment variables for Thanos Receive Distributor container
    withExtraEnvVars(extraEnvVars): { receiveDistributor+: { extraEnvVars: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Name of existing ConfigMap containing extra env vars for Thanos Receive Distributor nodes
    //
    // Default: `""`
    withExtraEnvVarsCM(extraEnvVarsCM): { receiveDistributor+: { extraEnvVarsCM: extraEnvVarsCM } },
    // Extra environment variables for Thanos Receive Distributor container
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvVarsMixin(extraEnvVars): { receiveDistributor+: { extraEnvVars+: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Name of existing Secret containing extra env vars for Thanos Receive Distributor nodes
    //
    // Default: `""`
    withExtraEnvVarsSecret(extraEnvVarsSecret): { receiveDistributor+: { extraEnvVarsSecret: extraEnvVarsSecret } },
    // Extra Flags to passed to Thanos Receive Distributor
    withExtraFlags(extraFlags): { receiveDistributor+: { extraFlags: if std.isArray(v=extraFlags) then extraFlags else [extraFlags] } },
    // Extra Flags to passed to Thanos Receive Distributor
    //
    // **Note:** This function appends passed data to existing values
    withExtraFlagsMixin(extraFlags): { receiveDistributor+: { extraFlags+: if std.isArray(v=extraFlags) then extraFlags else [extraFlags] } },
    // Extra volume mounts to add to the receive distributor container
    withExtraVolumeMounts(extraVolumeMounts): { receiveDistributor+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Extra volume mounts to add to the receive distributor container
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { receiveDistributor+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Extra volumes to add to Thanos Receive Distributor
    withExtraVolumes(extraVolumes): { receiveDistributor+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Extra volumes to add to Thanos Receive Distributor
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { receiveDistributor+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Deployment pod host aliases
    withHostAliases(hostAliases): { receiveDistributor+: { hostAliases: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    // Deployment pod host aliases
    //
    // **Note:** This function appends passed data to existing values
    withHostAliasesMixin(hostAliases): { receiveDistributor+: { hostAliases+: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    // Add additional init containers to the Thanos Receive Distributor pods
    withInitContainers(initContainers): { receiveDistributor+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Add additional init containers to the Thanos Receive Distributor pods
    //
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { receiveDistributor+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // for the Thanos Receive Distributor container(s) to automate configuration before or after startup
    withLifecycleHooks(lifecycleHooks): { receiveDistributor+: { lifecycleHooks: lifecycleHooks } },
    // for the Thanos Receive Distributor container(s) to automate configuration before or after startup
    //
    // **Note:** This function merges passed data with existing values
    withLifecycleHooksMixin(lifecycleHooks): { receiveDistributor+: { lifecycleHooks+: lifecycleHooks } },
    withLivenessProbe(livenessProbe): { receiveDistributor+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { receiveDistributor+: { livenessProbe+: livenessProbe } },
    // Thanos Receive Distributor log format
    //
    // Default: `"logfmt"`
    withLogFormat(logFormat): { receiveDistributor+: { logFormat: logFormat } },
    // Thanos Receive Distributor log level
    //
    // Default: `"info"`
    withLogLevel(logLevel): { receiveDistributor+: { logLevel: logLevel } },
    withNodeAffinityPreset(nodeAffinityPreset): { receiveDistributor+: { nodeAffinityPreset: nodeAffinityPreset } },
    // **Note:** This function merges passed data with existing values
    withNodeAffinityPresetMixin(nodeAffinityPreset): { receiveDistributor+: { nodeAffinityPreset+: nodeAffinityPreset } },
    // Thanos Receive Distributor node labels for pod assignment
    withNodeSelector(nodeSelector): { receiveDistributor+: { nodeSelector: nodeSelector } },
    // Thanos Receive Distributor node labels for pod assignment
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { receiveDistributor+: { nodeSelector+: nodeSelector } },
    withPdb(pdb): { receiveDistributor+: { pdb: pdb } },
    // **Note:** This function merges passed data with existing values
    withPdbMixin(pdb): { receiveDistributor+: { pdb+: pdb } },
    // Thanos Receive pod affinity preset
    //
    // Default: `""`
    withPodAffinityPreset(podAffinityPreset): { receiveDistributor+: { podAffinityPreset: podAffinityPreset } },
    // Annotations for Thanos Receive Distributor pods
    withPodAnnotations(podAnnotations): { receiveDistributor+: { podAnnotations: podAnnotations } },
    // Annotations for Thanos Receive Distributor pods
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { receiveDistributor+: { podAnnotations+: podAnnotations } },
    // Thanos Receive pod anti-affinity preset. Ignored if `receiveDistributor.affinity` is set. Allowed values: `soft` or `hard`
    //
    // Default: `"soft"`
    withPodAntiAffinityPreset(podAntiAffinityPreset): { receiveDistributor+: { podAntiAffinityPreset: podAntiAffinityPreset } },
    // Thanos Receive Distributor pod labels
    withPodLabels(podLabels): { receiveDistributor+: { podLabels: podLabels } },
    // Thanos Receive Distributor pod labels
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { receiveDistributor+: { podLabels+: podLabels } },
    withPodSecurityContext(podSecurityContext): { receiveDistributor+: { podSecurityContext: podSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { receiveDistributor+: { podSecurityContext+: podSecurityContext } },
    // Thanos Receive Distributor priorityClassName
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { receiveDistributor+: { priorityClassName: priorityClassName } },
    withReadinessProbe(readinessProbe): { receiveDistributor+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { receiveDistributor+: { readinessProbe+: readinessProbe } },
    // Number of Thanos Receive Distributor replicas to deploy
    //
    // Default: `1`
    withReplicaCount(replicaCount): { receiveDistributor+: { replicaCount: replicaCount } },
    // Label to treat as a replica indicator along which data is de-duplicated
    //
    // Default: `"replica"`
    withReplicaLabel(replicaLabel): { receiveDistributor+: { replicaLabel: replicaLabel } },
    // Thanos Receive Distributor replication-factor
    //
    // Default: `1`
    withReplicationFactor(replicationFactor): { receiveDistributor+: { replicationFactor: replicationFactor } },
    // Thanos Receive Distributor replication-protocol
    //
    // Default: `"capnproto"`
    withReplicationProtocol(replicationProtocol): { receiveDistributor+: { replicationProtocol: replicationProtocol } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    withResources(resources): { receiveDistributor+: { resources: resources } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { receiveDistributor+: { resources+: resources } },
    // Set container resources according to one common preset (allowed values: none, nano, micro, small, medium, large, xlarge, 2xlarge). This is ignored if receiveDistributor.resources is set (receiveDistributor.resources is recommended for production).
    //
    // Default: `"nano"`
    withResourcesPreset(resourcesPreset): { receiveDistributor+: { resourcesPreset: resourcesPreset } },
    // The number of old history to retain to allow rollback
    //
    // Default: `10`
    withRevisionHistoryLimit(revisionHistoryLimit): { receiveDistributor+: { revisionHistoryLimit: revisionHistoryLimit } },
    // Name of the k8s scheduler (other than default) for Thanos Receive Distributor pods
    //
    // Default: `""`
    withSchedulerName(schedulerName): { receiveDistributor+: { schedulerName: schedulerName } },
    withServiceAccount(serviceAccount): { receiveDistributor+: { serviceAccount: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { receiveDistributor+: { serviceAccount+: serviceAccount } },
    // Extra containers running as sidecars to Thanos Receive Distributor pods
    withSidecars(sidecars): { receiveDistributor+: { sidecars: if std.isArray(v=sidecars) then sidecars else [sidecars] } },
    // Extra containers running as sidecars to Thanos Receive Distributor pods
    //
    // **Note:** This function appends passed data to existing values
    withSidecarsMixin(sidecars): { receiveDistributor+: { sidecars+: if std.isArray(v=sidecars) then sidecars else [sidecars] } },
    withStartupProbe(startupProbe): { receiveDistributor+: { startupProbe: startupProbe } },
    // **Note:** This function merges passed data with existing values
    withStartupProbeMixin(startupProbe): { receiveDistributor+: { startupProbe+: startupProbe } },
    // for the Thanos Receive containers(s) to extend the grace period
    //
    // Default: `""`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { receiveDistributor+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    // Thanos Receive Distributor tolerations for pod assignment
    withTolerations(tolerations): { receiveDistributor+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Thanos Receive Distributor tolerations for pod assignment
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { receiveDistributor+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Topology Spread Constraints for Thanos Receive Distributor pods assignment spread across your cluster among failure-domains
    withTopologySpreadConstraints(topologySpreadConstraints): { receiveDistributor+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Topology Spread Constraints for Thanos Receive Distributor pods assignment spread across your cluster among failure-domains
    //
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { receiveDistributor+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    withUpdateStrategy(updateStrategy): { receiveDistributor+: { updateStrategy: updateStrategy } },
    // **Note:** This function merges passed data with existing values
    withUpdateStrategyMixin(updateStrategy): { receiveDistributor+: { updateStrategy+: updateStrategy } },
  },
  ruler: {
    autoscaling: {
      // HPA Behavior
      withBehavior(behavior): { ruler+: { autoscaling+: { behavior: behavior } } },
      // HPA Behavior
      //
      // **Note:** This function merges passed data with existing values
      withBehaviorMixin(behavior): { ruler+: { autoscaling+: { behavior+: behavior } } },
      // Enable autoscaling for Thanos Ruler
      //
      // Default: `false`
      withEnabled(enabled): { ruler+: { autoscaling+: { enabled: enabled } } },
      // Maximum number of Thanos Ruler replicas
      //
      // Default: `""`
      withMaxReplicas(maxReplicas): { ruler+: { autoscaling+: { maxReplicas: maxReplicas } } },
      // Minimum number of Thanos Ruler replicas
      //
      // Default: `""`
      withMinReplicas(minReplicas): { ruler+: { autoscaling+: { minReplicas: minReplicas } } },
      // Target CPU utilization percentage
      //
      // Default: `""`
      withTargetCPU(targetCPU): { ruler+: { autoscaling+: { targetCPU: targetCPU } } },
      // Target Memory utilization percentage
      //
      // Default: `""`
      withTargetMemory(targetMemory): { ruler+: { autoscaling+: { targetMemory: targetMemory } } },
    },
    containerPorts: {
      // GRPC container port
      //
      // Default: `10901`
      withGrpc(grpc): { ruler+: { containerPorts+: { grpc: grpc } } },
      // HTTP container port
      //
      // Default: `10902`
      withHttp(http): { ruler+: { containerPorts+: { http: http } } },
    },
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { ruler+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        // List of capabilities to be dropped
        withDrop(drop): { ruler+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // List of capabilities to be dropped
        //
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { ruler+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      seccompProfile: {
        // Set container's Security Context seccomp profile
        //
        // Default: `"RuntimeDefault"`
        withType(type): { ruler+: { containerSecurityContext+: { seccompProfile+: { type: type } } } },
      },
      // Set container's Security Context allowPrivilegeEscalation
      //
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { ruler+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { ruler+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { ruler+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Enabled containers' Security Context
      //
      // Default: `true`
      withEnabled(enabled): { ruler+: { containerSecurityContext+: { enabled: enabled } } },
      // Set container's Security Context privileged
      //
      // Default: `false`
      withPrivileged(privileged): { ruler+: { containerSecurityContext+: { privileged: privileged } } },
      // Set container's Security Context readOnlyRootFilesystem
      //
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { ruler+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      // Set containers' Security Context runAsGroup
      //
      // Default: `1001`
      withRunAsGroup(runAsGroup): { ruler+: { containerSecurityContext+: { runAsGroup: runAsGroup } } },
      // Set container's Security Context runAsNonRoot
      //
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { ruler+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } },
      // Set containers' Security Context runAsUser
      //
      // Default: `1001`
      withRunAsUser(runAsUser): { ruler+: { containerSecurityContext+: { runAsUser: runAsUser } } },
      // [object,nullable] Set SELinux options in container
      withSeLinuxOptions(seLinuxOptions): { ruler+: { containerSecurityContext+: { seLinuxOptions: seLinuxOptions } } },
      // [object,nullable] Set SELinux options in container
      //
      // **Note:** This function merges passed data with existing values
      withSeLinuxOptionsMixin(seLinuxOptions): { ruler+: { containerSecurityContext+: { seLinuxOptions+: seLinuxOptions } } },
      withSeccompProfile(seccompProfile): { ruler+: { containerSecurityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { ruler+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } },
    },
    dnsDiscovery: {
      // Dynamically configure Query APIs using DNS discovery
      //
      // Default: `true`
      withEnabled(enabled): { ruler+: { dnsDiscovery+: { enabled: enabled } } },
    },
    ingress: {
      // Transforms each element using the function f.
      mapExtraHosts(f): { ruler+: { ingress+: { extraHosts: std.map(f, super.extraHosts) } } },
      // Transforms each element using the function f.
      mapExtraRules(f): { ruler+: { ingress+: { extraRules: std.map(f, super.extraRules) } } },
      // Transforms each element using the function f.
      mapExtraTls(f): { ruler+: { ingress+: { extraTls: std.map(f, super.extraTls) } } },
      // Transforms each element using the function f.
      mapSecrets(f): { ruler+: { ingress+: { secrets: std.map(f, super.secrets) } } },
      // Additional annotations for the Ingress resource. To enable certificate autogeneration, place here your cert-manager annotations.
      withAnnotations(annotations): { ruler+: { ingress+: { annotations: annotations } } },
      // Additional annotations for the Ingress resource. To enable certificate autogeneration, place here your cert-manager annotations.
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { ruler+: { ingress+: { annotations+: annotations } } },
      // Force Ingress API version (automatically detected if not set)
      //
      // Default: `""`
      withApiVersion(apiVersion): { ruler+: { ingress+: { apiVersion: apiVersion } } },
      // Enable ingress controller resource
      //
      // Default: `false`
      withEnabled(enabled): { ruler+: { ingress+: { enabled: enabled } } },
      // The list of additional hostnames to be covered with this ingress record.
      withExtraHosts(extraHosts): { ruler+: { ingress+: { extraHosts: if std.isArray(v=extraHosts) then extraHosts else [extraHosts] } } },
      // The list of additional hostnames to be covered with this ingress record.
      //
      // **Note:** This function appends passed data to existing values
      withExtraHostsMixin(extraHosts): { ruler+: { ingress+: { extraHosts+: if std.isArray(v=extraHosts) then extraHosts else [extraHosts] } } },
      // Additional rules to be covered with this ingress record
      withExtraRules(extraRules): { ruler+: { ingress+: { extraRules: if std.isArray(v=extraRules) then extraRules else [extraRules] } } },
      // Additional rules to be covered with this ingress record
      //
      // **Note:** This function appends passed data to existing values
      withExtraRulesMixin(extraRules): { ruler+: { ingress+: { extraRules+: if std.isArray(v=extraRules) then extraRules else [extraRules] } } },
      // The tls configuration for additional hostnames to be covered with this ingress record.
      withExtraTls(extraTls): { ruler+: { ingress+: { extraTls: if std.isArray(v=extraTls) then extraTls else [extraTls] } } },
      // The tls configuration for additional hostnames to be covered with this ingress record.
      //
      // **Note:** This function appends passed data to existing values
      withExtraTlsMixin(extraTls): { ruler+: { ingress+: { extraTls+: if std.isArray(v=extraTls) then extraTls else [extraTls] } } },
      // Default host for the ingress resource
      //
      // Default: `"thanos-ruler.local"`
      withHostname(hostname): { ruler+: { ingress+: { hostname: hostname } } },
      // IngressClass that will be be used to implement the Ingress (Kubernetes 1.18+)
      //
      // Default: `""`
      withIngressClassName(ingressClassName): { ruler+: { ingress+: { ingressClassName: ingressClassName } } },
      // Additional label for the Ingress resource.
      withLabels(labels): { ruler+: { ingress+: { labels: labels } } },
      // Additional label for the Ingress resource.
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { ruler+: { ingress+: { labels+: labels } } },
      // Ingress path
      //
      // Default: `"/"`
      withPath(path): { ruler+: { ingress+: { path: path } } },
      // Ingress path type
      //
      // Default: `"ImplementationSpecific"`
      withPathType(pathType): { ruler+: { ingress+: { pathType: pathType } } },
      // If you're providing your own certificates, please use this to add the certificates as secrets
      withSecrets(secrets): { ruler+: { ingress+: { secrets: if std.isArray(v=secrets) then secrets else [secrets] } } },
      // If you're providing your own certificates, please use this to add the certificates as secrets
      //
      // **Note:** This function appends passed data to existing values
      withSecretsMixin(secrets): { ruler+: { ingress+: { secrets+: if std.isArray(v=secrets) then secrets else [secrets] } } },
    },
    livenessProbe: {
      // Enable livenessProbe on Thanos Ruler containers
      //
      // Default: `true`
      withEnabled(enabled): { ruler+: { livenessProbe+: { enabled: enabled } } },
      // Failure threshold for livenessProbe
      //
      // Default: `6`
      withFailureThreshold(failureThreshold): { ruler+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for livenessProbe
      //
      // Default: `30`
      withInitialDelaySeconds(initialDelaySeconds): { ruler+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for livenessProbe
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { ruler+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for livenessProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { ruler+: { livenessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for livenessProbe
      //
      // Default: `30`
      withTimeoutSeconds(timeoutSeconds): { ruler+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Transforms each element using the function f.
    mapAlertmanagers(f): { ruler+: { alertmanagers: std.map(f, super.alertmanagers) } },
    // Transforms each element using the function f.
    mapArgs(f): { ruler+: { args: std.map(f, super.args) } },
    // Transforms each element using the function f.
    mapCommand(f): { ruler+: { command: std.map(f, super.command) } },
    // Transforms each element using the function f.
    mapExtraEnvVars(f): { ruler+: { extraEnvVars: std.map(f, super.extraEnvVars) } },
    // Transforms each element using the function f.
    mapExtraFlags(f): { ruler+: { extraFlags: std.map(f, super.extraFlags) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { ruler+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { ruler+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapHostAliases(f): { ruler+: { hostAliases: std.map(f, super.hostAliases) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { ruler+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapSidecars(f): { ruler+: { sidecars: std.map(f, super.sidecars) } },
    // Transforms each element using the function f.
    mapTolerations(f): { ruler+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { ruler+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    networkPolicy: {
      // Transforms each element using the function f.
      mapExtraEgress(f): { ruler+: { networkPolicy+: { extraEgress: std.map(f, super.extraEgress) } } },
      // Transforms each element using the function f.
      mapExtraIngress(f): { ruler+: { networkPolicy+: { extraIngress: std.map(f, super.extraIngress) } } },
      // Don't require client label for connections
      //
      // Default: `true`
      withAllowExternal(allowExternal): { ruler+: { networkPolicy+: { allowExternal: allowExternal } } },
      // Allow the pod to access any range of port and all destinations.
      //
      // Default: `true`
      withAllowExternalEgress(allowExternalEgress): { ruler+: { networkPolicy+: { allowExternalEgress: allowExternalEgress } } },
      // Specifies whether a NetworkPolicy should be created
      //
      // Default: `true`
      withEnabled(enabled): { ruler+: { networkPolicy+: { enabled: enabled } } },
      // [array] Add extra ingress rules to the NetworkPolicy
      withExtraEgress(extraEgress): { ruler+: { networkPolicy+: { extraEgress: if std.isArray(v=extraEgress) then extraEgress else [extraEgress] } } },
      // [array] Add extra ingress rules to the NetworkPolicy
      //
      // **Note:** This function appends passed data to existing values
      withExtraEgressMixin(extraEgress): { ruler+: { networkPolicy+: { extraEgress+: if std.isArray(v=extraEgress) then extraEgress else [extraEgress] } } },
      // [array] Add extra ingress rules to the NetworkPolicy
      withExtraIngress(extraIngress): { ruler+: { networkPolicy+: { extraIngress: if std.isArray(v=extraIngress) then extraIngress else [extraIngress] } } },
      // [array] Add extra ingress rules to the NetworkPolicy
      //
      // **Note:** This function appends passed data to existing values
      withExtraIngressMixin(extraIngress): { ruler+: { networkPolicy+: { extraIngress+: if std.isArray(v=extraIngress) then extraIngress else [extraIngress] } } },
      // [object] Labels to match to allow traffic from other namespaces
      withIngressNSMatchLabels(ingressNSMatchLabels): { ruler+: { networkPolicy+: { ingressNSMatchLabels: ingressNSMatchLabels } } },
      // [object] Labels to match to allow traffic from other namespaces
      //
      // **Note:** This function merges passed data with existing values
      withIngressNSMatchLabelsMixin(ingressNSMatchLabels): { ruler+: { networkPolicy+: { ingressNSMatchLabels+: ingressNSMatchLabels } } },
      // [object] Pod labels to match to allow traffic from other namespaces
      withIngressNSPodMatchLabels(ingressNSPodMatchLabels): { ruler+: { networkPolicy+: { ingressNSPodMatchLabels: ingressNSPodMatchLabels } } },
      // [object] Pod labels to match to allow traffic from other namespaces
      //
      // **Note:** This function merges passed data with existing values
      withIngressNSPodMatchLabelsMixin(ingressNSPodMatchLabels): { ruler+: { networkPolicy+: { ingressNSPodMatchLabels+: ingressNSPodMatchLabels } } },
    },
    nodeAffinityPreset: {
      // Transforms each element using the function f.
      mapValues(f): { ruler+: { nodeAffinityPreset+: { values: std.map(f, super.values) } } },
      // Thanos Ruler node label key to match. Ignored if `ruler.affinity` is set.
      //
      // Default: `""`
      withKey(key): { ruler+: { nodeAffinityPreset+: { key: key } } },
      // Thanos Ruler node affinity preset type. Ignored if `ruler.affinity` is set. Allowed values: `soft` or `hard`
      //
      // Default: `""`
      withType(type): { ruler+: { nodeAffinityPreset+: { type: type } } },
      // Thanos Ruler node label values to match. Ignored if `ruler.affinity` is set.
      withValues(values): { ruler+: { nodeAffinityPreset+: { values: if std.isArray(v=values) then values else [values] } } },
      // Thanos Ruler node label values to match. Ignored if `ruler.affinity` is set.
      //
      // **Note:** This function appends passed data to existing values
      withValuesMixin(values): { ruler+: { nodeAffinityPreset+: { values+: if std.isArray(v=values) then values else [values] } } },
    },
    pdb: {
      // Enable/disable a Pod Disruption Budget creation for Thanos Ruler
      //
      // Default: `true`
      withCreate(create): { ruler+: { pdb+: { create: create } } },
      // Maximum number/percentage of pods that may be made unavailable
      //
      // Default: `""`
      withMaxUnavailable(maxUnavailable): { ruler+: { pdb+: { maxUnavailable: maxUnavailable } } },
      // Minimum number/percentage of pods that should remain scheduled
      //
      // Default: `""`
      withMinAvailable(minAvailable): { ruler+: { pdb+: { minAvailable: minAvailable } } },
    },
    persistence: {
      // Transforms each element using the function f.
      mapAccessModes(f): { ruler+: { persistence+: { accessModes: std.map(f, super.accessModes) } } },
      // PVC Access Modes for data volume
      withAccessModes(accessModes): { ruler+: { persistence+: { accessModes: if std.isArray(v=accessModes) then accessModes else [accessModes] } } },
      // PVC Access Modes for data volume
      //
      // **Note:** This function appends passed data to existing values
      withAccessModesMixin(accessModes): { ruler+: { persistence+: { accessModes+: if std.isArray(v=accessModes) then accessModes else [accessModes] } } },
      // Annotations for the PVC
      withAnnotations(annotations): { ruler+: { persistence+: { annotations: annotations } } },
      // Annotations for the PVC
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { ruler+: { persistence+: { annotations+: annotations } } },
      // Enable data persistence using PVC(s) on Thanos Ruler pods
      //
      // Default: `true`
      withEnabled(enabled): { ruler+: { persistence+: { enabled: enabled } } },
      // Name of an existing PVC to use
      //
      // Default: `""`
      withExistingClaim(existingClaim): { ruler+: { persistence+: { existingClaim: existingClaim } } },
      // PVC Storage Request for data volume
      //
      // Default: `"8Gi"`
      withSize(size): { ruler+: { persistence+: { size: size } } },
      // Specify the `storageClass` used to provision the volume
      //
      // Default: `""`
      withStorageClass(storageClass): { ruler+: { persistence+: { storageClass: storageClass } } },
    },
    persistentVolumeClaimRetentionPolicy: {
      // Enable Persistent volume retention policy for Thanos Ruler Statefulset
      //
      // Default: `false`
      withEnabled(enabled): { ruler+: { persistentVolumeClaimRetentionPolicy+: { enabled: enabled } } },
      // Volume retention behavior that applies when the StatefulSet is deleted
      //
      // Default: `"Retain"`
      withWhenDeleted(whenDeleted): { ruler+: { persistentVolumeClaimRetentionPolicy+: { whenDeleted: whenDeleted } } },
      // Volume retention behavior when the replica count of the StatefulSet is reduced
      //
      // Default: `"Retain"`
      withWhenScaled(whenScaled): { ruler+: { persistentVolumeClaimRetentionPolicy+: { whenScaled: whenScaled } } },
    },
    podSecurityContext: {
      // Transforms each element using the function f.
      mapSupplementalGroups(f): { ruler+: { podSecurityContext+: { supplementalGroups: std.map(f, super.supplementalGroups) } } },
      // Transforms each element using the function f.
      mapSysctls(f): { ruler+: { podSecurityContext+: { sysctls: std.map(f, super.sysctls) } } },
      // Enable security context for the Thanos Ruler pods
      //
      // Default: `true`
      withEnabled(enabled): { ruler+: { podSecurityContext+: { enabled: enabled } } },
      // Group ID for the filesystem used by Thanos Ruler pods
      //
      // Default: `1001`
      withFsGroup(fsGroup): { ruler+: { podSecurityContext+: { fsGroup: fsGroup } } },
      // Set filesystem group change policy
      //
      // Default: `"Always"`
      withFsGroupChangePolicy(fsGroupChangePolicy): { ruler+: { podSecurityContext+: { fsGroupChangePolicy: fsGroupChangePolicy } } },
      // Set filesystem extra groups
      withSupplementalGroups(supplementalGroups): { ruler+: { podSecurityContext+: { supplementalGroups: if std.isArray(v=supplementalGroups) then supplementalGroups else [supplementalGroups] } } },
      // Set filesystem extra groups
      //
      // **Note:** This function appends passed data to existing values
      withSupplementalGroupsMixin(supplementalGroups): { ruler+: { podSecurityContext+: { supplementalGroups+: if std.isArray(v=supplementalGroups) then supplementalGroups else [supplementalGroups] } } },
      // Set kernel settings using the sysctl interface
      withSysctls(sysctls): { ruler+: { podSecurityContext+: { sysctls: if std.isArray(v=sysctls) then sysctls else [sysctls] } } },
      // Set kernel settings using the sysctl interface
      //
      // **Note:** This function appends passed data to existing values
      withSysctlsMixin(sysctls): { ruler+: { podSecurityContext+: { sysctls+: if std.isArray(v=sysctls) then sysctls else [sysctls] } } },
    },
    readinessProbe: {
      // Enable readinessProbe on Thanos Ruler containers
      //
      // Default: `true`
      withEnabled(enabled): { ruler+: { readinessProbe+: { enabled: enabled } } },
      // Failure threshold for readinessProbe
      //
      // Default: `6`
      withFailureThreshold(failureThreshold): { ruler+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for readinessProbe
      //
      // Default: `30`
      withInitialDelaySeconds(initialDelaySeconds): { ruler+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for readinessProbe
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { ruler+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for readinessProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { ruler+: { readinessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for readinessProbe
      //
      // Default: `30`
      withTimeoutSeconds(timeoutSeconds): { ruler+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    service: {
      headless: {
        // Annotations for the headless service.
        withAnnotations(annotations): { ruler+: { service+: { headless+: { annotations: annotations } } } },
        // Annotations for the headless service.
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { ruler+: { service+: { headless+: { annotations+: annotations } } } },
      },
      // Transforms each element using the function f.
      mapExtraPorts(f): { ruler+: { service+: { extraPorts: std.map(f, super.extraPorts) } } },
      // Transforms each element using the function f.
      mapIpFamilies(f): { ruler+: { service+: { ipFamilies: std.map(f, super.ipFamilies) } } },
      // Transforms each element using the function f.
      mapLoadBalancerSourceRanges(f): { ruler+: { service+: { loadBalancerSourceRanges: std.map(f, super.loadBalancerSourceRanges) } } },
      nodePorts: {
        // Specify the Thanos Ruler GRPC nodePort value for the LoadBalancer and NodePort service types
        //
        // Default: `""`
        withGrpc(grpc): { ruler+: { service+: { nodePorts+: { grpc: grpc } } } },
        // Specify the Thanos Ruler HTTP nodePort value for the LoadBalancer and NodePort service types
        //
        // Default: `""`
        withHttp(http): { ruler+: { service+: { nodePorts+: { http: http } } } },
      },
      ports: {
        // Thanos Ruler service GRPC port
        //
        // Default: `10901`
        withGrpc(grpc): { ruler+: { service+: { ports+: { grpc: grpc } } } },
        // Thanos Ruler service HTTP port
        //
        // Default: `9090`
        withHttp(http): { ruler+: { service+: { ports+: { http: http } } } },
      },
      // Additional Headless service
      //
      // Default: `false`
      withAdditionalHeadless(additionalHeadless): { ruler+: { service+: { additionalHeadless: additionalHeadless } } },
      // Annotations for Thanos Ruler service
      withAnnotations(annotations): { ruler+: { service+: { annotations: annotations } } },
      // Annotations for Thanos Ruler service
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { ruler+: { service+: { annotations+: annotations } } },
      // Thanos Ruler service clusterIP IP
      //
      // Default: `""`
      withClusterIP(clusterIP): { ruler+: { service+: { clusterIP: clusterIP } } },
      // Thanos Ruler service externalTrafficPolicy
      //
      // Default: `"Cluster"`
      withExternalTrafficPolicy(externalTrafficPolicy): { ruler+: { service+: { externalTrafficPolicy: externalTrafficPolicy } } },
      // Extra ports to expose in the Thanos Ruler service
      withExtraPorts(extraPorts): { ruler+: { service+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // Extra ports to expose in the Thanos Ruler service
      //
      // **Note:** This function appends passed data to existing values
      withExtraPortsMixin(extraPorts): { ruler+: { service+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      withHeadless(headless): { ruler+: { service+: { headless: headless } } },
      // **Note:** This function merges passed data with existing values
      withHeadlessMixin(headless): { ruler+: { service+: { headless+: headless } } },
      // A list of IP families for the Service that should be supported, in the order in which they should be applied. Can be "IPv4" and/or "IPv6".
      withIpFamilies(ipFamilies): { ruler+: { service+: { ipFamilies: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } } },
      // A list of IP families for the Service that should be supported, in the order in which they should be applied. Can be "IPv4" and/or "IPv6".
      //
      // **Note:** This function appends passed data to existing values
      withIpFamiliesMixin(ipFamilies): { ruler+: { service+: { ipFamilies+: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } } },
      // Sets the IP family policy for the Service to be able to configure dual-stack; see [Configure dual-stack](https://kubernetes.io/docs/concepts/services-networking/dual-stack/#services).
      //
      // Default: `""`
      withIpFamilyPolicy(ipFamilyPolicy): { ruler+: { service+: { ipFamilyPolicy: ipFamilyPolicy } } },
      // Selector for Thanos Query service
      withLabelSelectorsOverride(labelSelectorsOverride): { ruler+: { service+: { labelSelectorsOverride: labelSelectorsOverride } } },
      // Selector for Thanos Query service
      //
      // **Note:** This function merges passed data with existing values
      withLabelSelectorsOverrideMixin(labelSelectorsOverride): { ruler+: { service+: { labelSelectorsOverride+: labelSelectorsOverride } } },
      // Extra labels for Thanos Ruler service
      withLabels(labels): { ruler+: { service+: { labels: labels } } },
      // Extra labels for Thanos Ruler service
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { ruler+: { service+: { labels+: labels } } },
      // Load balancer IP if service type is `LoadBalancer`
      //
      // Default: `""`
      withLoadBalancerIP(loadBalancerIP): { ruler+: { service+: { loadBalancerIP: loadBalancerIP } } },
      // Address that are allowed when service is LoadBalancer
      withLoadBalancerSourceRanges(loadBalancerSourceRanges): { ruler+: { service+: { loadBalancerSourceRanges: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } },
      // Address that are allowed when service is LoadBalancer
      //
      // **Note:** This function appends passed data to existing values
      withLoadBalancerSourceRangesMixin(loadBalancerSourceRanges): { ruler+: { service+: { loadBalancerSourceRanges+: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } },
      withNodePorts(nodePorts): { ruler+: { service+: { nodePorts: nodePorts } } },
      // **Note:** This function merges passed data with existing values
      withNodePortsMixin(nodePorts): { ruler+: { service+: { nodePorts+: nodePorts } } },
      withPorts(ports): { ruler+: { service+: { ports: ports } } },
      // **Note:** This function merges passed data with existing values
      withPortsMixin(ports): { ruler+: { service+: { ports+: ports } } },
      // Kubernetes service type
      //
      // Default: `"ClusterIP"`
      withType(type): { ruler+: { service+: { type: type } } },
    },
    serviceAccount: {
      // Annotations for Thanos Ruler Service Account
      withAnnotations(annotations): { ruler+: { serviceAccount+: { annotations: annotations } } },
      // Annotations for Thanos Ruler Service Account
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { ruler+: { serviceAccount+: { annotations+: annotations } } },
      // Enable/disable auto mounting of the service account token
      //
      // Default: `false`
      withAutomountServiceAccountToken(automountServiceAccountToken): { ruler+: { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } } },
      // Specifies whether a ServiceAccount should be created
      //
      // Default: `true`
      withCreate(create): { ruler+: { serviceAccount+: { create: create } } },
      // Name of the service account to use. If not set and create is true, a name is generated using the fullname template.
      //
      // Default: `""`
      withName(name): { ruler+: { serviceAccount+: { name: name } } },
    },
    startupProbe: {
      // Enable startupProbe on Thanos Ruler containers
      //
      // Default: `false`
      withEnabled(enabled): { ruler+: { startupProbe+: { enabled: enabled } } },
      // Failure threshold for startupProbe
      //
      // Default: `15`
      withFailureThreshold(failureThreshold): { ruler+: { startupProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for startupProbe
      //
      // Default: `5`
      withInitialDelaySeconds(initialDelaySeconds): { ruler+: { startupProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for startupProbe
      //
      // Default: `5`
      withPeriodSeconds(periodSeconds): { ruler+: { startupProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for startupProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { ruler+: { startupProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for startupProbe
      //
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { ruler+: { startupProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    updateStrategy: {
      // Update strategy type for Thanos Ruler replicas
      //
      // Default: `"RollingUpdate"`
      withType(type): { ruler+: { updateStrategy+: { type: type } } },
    },
    // Thanos Ruler affinity for pod assignment
    withAffinity(affinity): { ruler+: { affinity: affinity } },
    // Thanos Ruler affinity for pod assignment
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { ruler+: { affinity+: affinity } },
    // Alert managers URLs array
    withAlertmanagers(alertmanagers): { ruler+: { alertmanagers: if std.isArray(v=alertmanagers) then alertmanagers else [alertmanagers] } },
    // Alert managers configuration
    withAlertmanagersConfig(alertmanagersConfig): { ruler+: { alertmanagersConfig: alertmanagersConfig } },
    // Alert managers configuration
    //
    // **Note:** This function merges passed data with existing values
    withAlertmanagersConfigMixin(alertmanagersConfig): { ruler+: { alertmanagersConfig+: alertmanagersConfig } },
    // Alert managers URLs array
    //
    // **Note:** This function appends passed data to existing values
    withAlertmanagersMixin(alertmanagers): { ruler+: { alertmanagers+: if std.isArray(v=alertmanagers) then alertmanagers else [alertmanagers] } },
    // Override default container args (useful when using custom images)
    withArgs(args): { ruler+: { args: if std.isArray(v=args) then args else [args] } },
    // Override default container args (useful when using custom images)
    //
    // **Note:** This function appends passed data to existing values
    withArgsMixin(args): { ruler+: { args+: if std.isArray(v=args) then args else [args] } },
    // Enable/disable auto mounting of the service account token only for the sts
    //
    // Default: `true`
    withAutomountServiceAccountToken(automountServiceAccountToken): { ruler+: { automountServiceAccountToken: automountServiceAccountToken } },
    withAutoscaling(autoscaling): { ruler+: { autoscaling: autoscaling } },
    // **Note:** This function merges passed data with existing values
    withAutoscalingMixin(autoscaling): { ruler+: { autoscaling+: autoscaling } },
    // Used to set the 'ruler_cluster' label
    //
    // Default: `""`
    withClusterName(clusterName): { ruler+: { clusterName: clusterName } },
    // Override default container command (useful when using custom images)
    withCommand(command): { ruler+: { command: if std.isArray(v=command) then command else [command] } },
    // Override default container command (useful when using custom images)
    //
    // **Note:** This function appends passed data to existing values
    withCommandMixin(command): { ruler+: { command+: if std.isArray(v=command) then command else [command] } },
    // Ruler configuration
    //
    // Default: `""`
    withConfig(config): { ruler+: { config: config } },
    withContainerPorts(containerPorts): { ruler+: { containerPorts: containerPorts } },
    // **Note:** This function merges passed data with existing values
    withContainerPortsMixin(containerPorts): { ruler+: { containerPorts+: containerPorts } },
    withContainerSecurityContext(containerSecurityContext): { ruler+: { containerSecurityContext: containerSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { ruler+: { containerSecurityContext+: containerSecurityContext } },
    // Custom livenessProbe that overrides the default one
    withCustomLivenessProbe(customLivenessProbe): { ruler+: { customLivenessProbe: customLivenessProbe } },
    // Custom livenessProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomLivenessProbeMixin(customLivenessProbe): { ruler+: { customLivenessProbe+: customLivenessProbe } },
    // Custom readinessProbe that overrides the default one
    withCustomReadinessProbe(customReadinessProbe): { ruler+: { customReadinessProbe: customReadinessProbe } },
    // Custom readinessProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomReadinessProbeMixin(customReadinessProbe): { ruler+: { customReadinessProbe+: customReadinessProbe } },
    // Custom startupProbe that overrides the default one
    withCustomStartupProbe(customStartupProbe): { ruler+: { customStartupProbe: customStartupProbe } },
    // Custom startupProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomStartupProbeMixin(customStartupProbe): { ruler+: { customStartupProbe+: customStartupProbe } },
    // Path to the data directory
    //
    // Default: `""`
    withDataPath(dataPath): { ruler+: { dataPath: dataPath } },
    // Deployment pod DNS config
    withDnsConfig(dnsConfig): { ruler+: { dnsConfig: dnsConfig } },
    // Deployment pod DNS config
    //
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { ruler+: { dnsConfig+: dnsConfig } },
    withDnsDiscovery(dnsDiscovery): { ruler+: { dnsDiscovery: dnsDiscovery } },
    // **Note:** This function merges passed data with existing values
    withDnsDiscoveryMixin(dnsDiscovery): { ruler+: { dnsDiscovery+: dnsDiscovery } },
    // Deployment pod DNS policy
    //
    // Default: `""`
    withDnsPolicy(dnsPolicy): { ruler+: { dnsPolicy: dnsPolicy } },
    // Enable/disable Thanos Ruler component
    //
    // Default: `false`
    withEnabled(enabled): { ruler+: { enabled: enabled } },
    // The default evaluation interval to use
    //
    // Default: `"1m"`
    withEvalInterval(evalInterval): { ruler+: { evalInterval: evalInterval } },
    // Name of existing ConfigMap with Ruler configuration
    //
    // Default: `""`
    withExistingConfigmap(existingConfigmap): { ruler+: { existingConfigmap: existingConfigmap } },
    // Specifies whether the Thanos Ruler statefulset is scaled by an external autoscaler
    //
    // Default: `false`
    withExternalAutoscaler(externalAutoscaler): { ruler+: { externalAutoscaler: externalAutoscaler } },
    // Extra environment variables for Thanos Ruler container
    withExtraEnvVars(extraEnvVars): { ruler+: { extraEnvVars: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Name of existing ConfigMap containing extra env vars for Thanos Ruler nodes
    //
    // Default: `""`
    withExtraEnvVarsCM(extraEnvVarsCM): { ruler+: { extraEnvVarsCM: extraEnvVarsCM } },
    // Extra environment variables for Thanos Ruler container
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvVarsMixin(extraEnvVars): { ruler+: { extraEnvVars+: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Name of existing Secret containing extra env vars for Thanos Ruler nodes
    //
    // Default: `""`
    withExtraEnvVarsSecret(extraEnvVarsSecret): { ruler+: { extraEnvVarsSecret: extraEnvVarsSecret } },
    // Extra Flags to passed to Thanos Ruler
    withExtraFlags(extraFlags): { ruler+: { extraFlags: if std.isArray(v=extraFlags) then extraFlags else [extraFlags] } },
    // Extra Flags to passed to Thanos Ruler
    //
    // **Note:** This function appends passed data to existing values
    withExtraFlagsMixin(extraFlags): { ruler+: { extraFlags+: if std.isArray(v=extraFlags) then extraFlags else [extraFlags] } },
    // Extra volume mounts to add to the ruler container
    withExtraVolumeMounts(extraVolumeMounts): { ruler+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Extra volume mounts to add to the ruler container
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { ruler+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Extra volumes to add to Thanos Ruler
    withExtraVolumes(extraVolumes): { ruler+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Extra volumes to add to Thanos Ruler
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { ruler+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Deployment pod host aliases
    withHostAliases(hostAliases): { ruler+: { hostAliases: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    // Deployment pod host aliases
    //
    // **Note:** This function appends passed data to existing values
    withHostAliasesMixin(hostAliases): { ruler+: { hostAliases+: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    withIngress(ingress): { ruler+: { ingress: ingress } },
    // **Note:** This function merges passed data with existing values
    withIngressMixin(ingress): { ruler+: { ingress+: ingress } },
    // Add additional init containers to the Thanos Ruler pods
    withInitContainers(initContainers): { ruler+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Add additional init containers to the Thanos Ruler pods
    //
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { ruler+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // for the Thanos Ruler container(s) to automate configuration before or after startup
    withLifecycleHooks(lifecycleHooks): { ruler+: { lifecycleHooks: lifecycleHooks } },
    // for the Thanos Ruler container(s) to automate configuration before or after startup
    //
    // **Note:** This function merges passed data with existing values
    withLifecycleHooksMixin(lifecycleHooks): { ruler+: { lifecycleHooks+: lifecycleHooks } },
    withLivenessProbe(livenessProbe): { ruler+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { ruler+: { livenessProbe+: livenessProbe } },
    // Thanos Ruler log format
    //
    // Default: `"logfmt"`
    withLogFormat(logFormat): { ruler+: { logFormat: logFormat } },
    // Thanos Ruler log level
    //
    // Default: `"info"`
    withLogLevel(logLevel): { ruler+: { logLevel: logLevel } },
    withNetworkPolicy(networkPolicy): { ruler+: { networkPolicy: networkPolicy } },
    // **Note:** This function merges passed data with existing values
    withNetworkPolicyMixin(networkPolicy): { ruler+: { networkPolicy+: networkPolicy } },
    withNodeAffinityPreset(nodeAffinityPreset): { ruler+: { nodeAffinityPreset: nodeAffinityPreset } },
    // **Note:** This function merges passed data with existing values
    withNodeAffinityPresetMixin(nodeAffinityPreset): { ruler+: { nodeAffinityPreset+: nodeAffinityPreset } },
    // Thanos Ruler node labels for pod assignment
    withNodeSelector(nodeSelector): { ruler+: { nodeSelector: nodeSelector } },
    // Thanos Ruler node labels for pod assignment
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { ruler+: { nodeSelector+: nodeSelector } },
    withPdb(pdb): { ruler+: { pdb: pdb } },
    // **Note:** This function merges passed data with existing values
    withPdbMixin(pdb): { ruler+: { pdb+: pdb } },
    withPersistence(persistence): { ruler+: { persistence: persistence } },
    // **Note:** This function merges passed data with existing values
    withPersistenceMixin(persistence): { ruler+: { persistence+: persistence } },
    withPersistentVolumeClaimRetentionPolicy(persistentVolumeClaimRetentionPolicy): { ruler+: { persistentVolumeClaimRetentionPolicy: persistentVolumeClaimRetentionPolicy } },
    // **Note:** This function merges passed data with existing values
    withPersistentVolumeClaimRetentionPolicyMixin(persistentVolumeClaimRetentionPolicy): { ruler+: { persistentVolumeClaimRetentionPolicy+: persistentVolumeClaimRetentionPolicy } },
    // Thanos Ruler pod affinity preset
    //
    // Default: `""`
    withPodAffinityPreset(podAffinityPreset): { ruler+: { podAffinityPreset: podAffinityPreset } },
    // Annotations for Thanos Ruler pods
    withPodAnnotations(podAnnotations): { ruler+: { podAnnotations: podAnnotations } },
    // Annotations for Thanos Ruler pods
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { ruler+: { podAnnotations+: podAnnotations } },
    // Thanos Ruler pod anti-affinity preset. Ignored if `ruler.affinity` is set. Allowed values: `soft` or `hard`
    //
    // Default: `"soft"`
    withPodAntiAffinityPreset(podAntiAffinityPreset): { ruler+: { podAntiAffinityPreset: podAntiAffinityPreset } },
    // Thanos Ruler pod labels
    withPodLabels(podLabels): { ruler+: { podLabels: podLabels } },
    // Thanos Ruler pod labels
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { ruler+: { podLabels+: podLabels } },
    // Statefulset Pod Management Policy Type
    //
    // Default: `"OrderedReady"`
    withPodManagementPolicy(podManagementPolicy): { ruler+: { podManagementPolicy: podManagementPolicy } },
    withPodSecurityContext(podSecurityContext): { ruler+: { podSecurityContext: podSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { ruler+: { podSecurityContext+: podSecurityContext } },
    // Thanos Ruler priorityClassName
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { ruler+: { priorityClassName: priorityClassName } },
    // Thanos query/query-frontend URL to link in Ruler UI.
    //
    // Default: `""`
    withQueryURL(queryURL): { ruler+: { queryURL: queryURL } },
    withReadinessProbe(readinessProbe): { ruler+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { ruler+: { readinessProbe+: readinessProbe } },
    // Number of Thanos Ruler replicas to deploy
    //
    // Default: `1`
    withReplicaCount(replicaCount): { ruler+: { replicaCount: replicaCount } },
    // Label to treat as a replica indicator along which data is de-duplicated
    //
    // Default: `"replica"`
    withReplicaLabel(replicaLabel): { ruler+: { replicaLabel: replicaLabel } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    withResources(resources): { ruler+: { resources: resources } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { ruler+: { resources+: resources } },
    // Set container resources according to one common preset (allowed values: none, nano, micro, small, medium, large, xlarge, 2xlarge). This is ignored if ruler.resources is set (ruler.resources is recommended for production).
    //
    // Default: `"nano"`
    withResourcesPreset(resourcesPreset): { ruler+: { resourcesPreset: resourcesPreset } },
    // The number of old history to retain to allow rollback
    //
    // Default: `10`
    withRevisionHistoryLimit(revisionHistoryLimit): { ruler+: { revisionHistoryLimit: revisionHistoryLimit } },
    // Change the location Thanos checks for rule files
    //
    // Default: `"/conf/rules/*.yml"`
    withRuleFile(ruleFile): { ruler+: { ruleFile: ruleFile } },
    // Name of the k8s scheduler (other than default) for Thanos Ruler pods
    //
    // Default: `""`
    withSchedulerName(schedulerName): { ruler+: { schedulerName: schedulerName } },
    withService(service): { ruler+: { service: service } },
    withServiceAccount(serviceAccount): { ruler+: { serviceAccount: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { ruler+: { serviceAccount+: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { ruler+: { service+: service } },
    // Extra containers running as sidecars to Thanos Ruler pods
    withSidecars(sidecars): { ruler+: { sidecars: if std.isArray(v=sidecars) then sidecars else [sidecars] } },
    // Extra containers running as sidecars to Thanos Ruler pods
    //
    // **Note:** This function appends passed data to existing values
    withSidecarsMixin(sidecars): { ruler+: { sidecars+: if std.isArray(v=sidecars) then sidecars else [sidecars] } },
    withStartupProbe(startupProbe): { ruler+: { startupProbe: startupProbe } },
    // **Note:** This function merges passed data with existing values
    withStartupProbeMixin(startupProbe): { ruler+: { startupProbe+: startupProbe } },
    // Thanos Ruler statefulset annotations
    withStatefulsetAnnotations(statefulsetAnnotations): { ruler+: { statefulsetAnnotations: statefulsetAnnotations } },
    // Thanos Ruler statefulset annotations
    //
    // **Note:** This function merges passed data with existing values
    withStatefulsetAnnotationsMixin(statefulsetAnnotations): { ruler+: { statefulsetAnnotations+: statefulsetAnnotations } },
    // Thanos Ruler statefulset labels
    withStatefulsetLabels(statefulsetLabels): { ruler+: { statefulsetLabels: statefulsetLabels } },
    // Thanos Ruler statefulset labels
    //
    // **Note:** This function merges passed data with existing values
    withStatefulsetLabelsMixin(statefulsetLabels): { ruler+: { statefulsetLabels+: statefulsetLabels } },
    // Thanos Ruler tolerations for pod assignment
    withTolerations(tolerations): { ruler+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Thanos Ruler tolerations for pod assignment
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { ruler+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Topology Spread Constraints for Thanos Ruler pods assignment spread across your cluster among failure-domains
    withTopologySpreadConstraints(topologySpreadConstraints): { ruler+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Topology Spread Constraints for Thanos Ruler pods assignment spread across your cluster among failure-domains
    //
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { ruler+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    withUpdateStrategy(updateStrategy): { ruler+: { updateStrategy: updateStrategy } },
    // **Note:** This function merges passed data with existing values
    withUpdateStrategyMixin(updateStrategy): { ruler+: { updateStrategy+: updateStrategy } },
  },
  storegateway: {
    autoscaling: {
      // HPA Behavior
      withBehavior(behavior): { storegateway+: { autoscaling+: { behavior: behavior } } },
      // HPA Behavior
      //
      // **Note:** This function merges passed data with existing values
      withBehaviorMixin(behavior): { storegateway+: { autoscaling+: { behavior+: behavior } } },
      // Enable autoscaling for Thanos Store Gateway
      //
      // Default: `false`
      withEnabled(enabled): { storegateway+: { autoscaling+: { enabled: enabled } } },
      // Maximum number of Thanos Store Gateway replicas
      //
      // Default: `""`
      withMaxReplicas(maxReplicas): { storegateway+: { autoscaling+: { maxReplicas: maxReplicas } } },
      // Minimum number of Thanos Store Gateway replicas
      //
      // Default: `""`
      withMinReplicas(minReplicas): { storegateway+: { autoscaling+: { minReplicas: minReplicas } } },
      // Target CPU utilization percentage
      //
      // Default: `""`
      withTargetCPU(targetCPU): { storegateway+: { autoscaling+: { targetCPU: targetCPU } } },
      // Target Memory utilization percentage
      //
      // Default: `""`
      withTargetMemory(targetMemory): { storegateway+: { autoscaling+: { targetMemory: targetMemory } } },
    },
    containerPorts: {
      // GRPC container port
      //
      // Default: `10901`
      withGrpc(grpc): { storegateway+: { containerPorts+: { grpc: grpc } } },
      // HTTP container port
      //
      // Default: `10902`
      withHttp(http): { storegateway+: { containerPorts+: { http: http } } },
    },
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { storegateway+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        // List of capabilities to be dropped
        withDrop(drop): { storegateway+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // List of capabilities to be dropped
        //
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { storegateway+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      seccompProfile: {
        // Set container's Security Context seccomp profile
        //
        // Default: `"RuntimeDefault"`
        withType(type): { storegateway+: { containerSecurityContext+: { seccompProfile+: { type: type } } } },
      },
      // Set container's Security Context allowPrivilegeEscalation
      //
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { storegateway+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { storegateway+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { storegateway+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Enabled containers' Security Context
      //
      // Default: `true`
      withEnabled(enabled): { storegateway+: { containerSecurityContext+: { enabled: enabled } } },
      // Set container's Security Context privileged
      //
      // Default: `false`
      withPrivileged(privileged): { storegateway+: { containerSecurityContext+: { privileged: privileged } } },
      // Set container's Security Context readOnlyRootFilesystem
      //
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { storegateway+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      // Set containers' Security Context runAsGroup
      //
      // Default: `1001`
      withRunAsGroup(runAsGroup): { storegateway+: { containerSecurityContext+: { runAsGroup: runAsGroup } } },
      // Set container's Security Context runAsNonRoot
      //
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { storegateway+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } },
      // Set containers' Security Context runAsUser
      //
      // Default: `1001`
      withRunAsUser(runAsUser): { storegateway+: { containerSecurityContext+: { runAsUser: runAsUser } } },
      // [object,nullable] Set SELinux options in container
      withSeLinuxOptions(seLinuxOptions): { storegateway+: { containerSecurityContext+: { seLinuxOptions: seLinuxOptions } } },
      // [object,nullable] Set SELinux options in container
      //
      // **Note:** This function merges passed data with existing values
      withSeLinuxOptionsMixin(seLinuxOptions): { storegateway+: { containerSecurityContext+: { seLinuxOptions+: seLinuxOptions } } },
      withSeccompProfile(seccompProfile): { storegateway+: { containerSecurityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { storegateway+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } },
    },
    grpc: {
      server: {
        tls: {
          // Create self-signed TLS certificates. Currently only supports PEM certificates
          //
          // Default: `false`
          withAutoGenerated(autoGenerated): { storegateway+: { grpc+: { server+: { tls+: { autoGenerated: autoGenerated } } } } },
          // TLS CA to verify clients against - ignored if existingSecret is provided
          //
          // Default: `""`
          withCa(ca): { storegateway+: { grpc+: { server+: { tls+: { ca: ca } } } } },
          // TLS Certificate for GRPC server - ignored if existingSecret is provided
          //
          // Default: `""`
          withCert(cert): { storegateway+: { grpc+: { server+: { tls+: { cert: cert } } } } },
          // Enable TLS client verification against provided CA
          //
          // Default: `true`
          withClientAuthEnabled(clientAuthEnabled): { storegateway+: { grpc+: { server+: { tls+: { clientAuthEnabled: clientAuthEnabled } } } } },
          // Enable TLS encryption in the GRPC server
          //
          // Default: `false`
          withEnabled(enabled): { storegateway+: { grpc+: { server+: { tls+: { enabled: enabled } } } } },
          // Existing secret containing your own TLS certificates
          withExistingSecret(existingSecret): { storegateway+: { grpc+: { server+: { tls+: { existingSecret: existingSecret } } } } },
          // Existing secret containing your own TLS certificates
          //
          // **Note:** This function merges passed data with existing values
          withExistingSecretMixin(existingSecret): { storegateway+: { grpc+: { server+: { tls+: { existingSecret+: existingSecret } } } } },
          // TLS Key for GRPC server - ignored if existingSecret is provided
          //
          // Default: `""`
          withKey(key): { storegateway+: { grpc+: { server+: { tls+: { key: key } } } } },
        },
        withTls(tls): { storegateway+: { grpc+: { server+: { tls: tls } } } },
        // **Note:** This function merges passed data with existing values
        withTlsMixin(tls): { storegateway+: { grpc+: { server+: { tls+: tls } } } },
      },
      withServer(server): { storegateway+: { grpc+: { server: server } } },
      // **Note:** This function merges passed data with existing values
      withServerMixin(server): { storegateway+: { grpc+: { server+: server } } },
    },
    ingress: {
      grpc: {
        // Transforms each element using the function f.
        mapExtraHosts(f): { storegateway+: { ingress+: { grpc+: { extraHosts: std.map(f, super.extraHosts) } } } },
        // Transforms each element using the function f.
        mapExtraRules(f): { storegateway+: { ingress+: { grpc+: { extraRules: std.map(f, super.extraRules) } } } },
        // Transforms each element using the function f.
        mapExtraTls(f): { storegateway+: { ingress+: { grpc+: { extraTls: std.map(f, super.extraTls) } } } },
        // Transforms each element using the function f.
        mapSecrets(f): { storegateway+: { ingress+: { grpc+: { secrets: std.map(f, super.secrets) } } } },
        // Additional annotations for the Ingress resource (GRPC). To enable certificate autogeneration, place here your cert-manager annotations.
        withAnnotations(annotations): { storegateway+: { ingress+: { grpc+: { annotations: annotations } } } },
        // Additional annotations for the Ingress resource (GRPC). To enable certificate autogeneration, place here your cert-manager annotations.
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { storegateway+: { ingress+: { grpc+: { annotations+: annotations } } } },
        // Override API Version (automatically detected if not set)
        //
        // Default: `""`
        withApiVersion(apiVersion): { storegateway+: { ingress+: { grpc+: { apiVersion: apiVersion } } } },
        // Enable ingress controller resource (GRPC)
        //
        // Default: `false`
        withEnabled(enabled): { storegateway+: { ingress+: { grpc+: { enabled: enabled } } } },
        // The list of additional hostnames to be covered with this ingress record.
        withExtraHosts(extraHosts): { storegateway+: { ingress+: { grpc+: { extraHosts: if std.isArray(v=extraHosts) then extraHosts else [extraHosts] } } } },
        // The list of additional hostnames to be covered with this ingress record.
        //
        // **Note:** This function appends passed data to existing values
        withExtraHostsMixin(extraHosts): { storegateway+: { ingress+: { grpc+: { extraHosts+: if std.isArray(v=extraHosts) then extraHosts else [extraHosts] } } } },
        // Additional rules to be covered with this ingress record
        withExtraRules(extraRules): { storegateway+: { ingress+: { grpc+: { extraRules: if std.isArray(v=extraRules) then extraRules else [extraRules] } } } },
        // Additional rules to be covered with this ingress record
        //
        // **Note:** This function appends passed data to existing values
        withExtraRulesMixin(extraRules): { storegateway+: { ingress+: { grpc+: { extraRules+: if std.isArray(v=extraRules) then extraRules else [extraRules] } } } },
        // The tls configuration for additional hostnames to be covered with this ingress record.
        withExtraTls(extraTls): { storegateway+: { ingress+: { grpc+: { extraTls: if std.isArray(v=extraTls) then extraTls else [extraTls] } } } },
        // The tls configuration for additional hostnames to be covered with this ingress record.
        //
        // **Note:** This function appends passed data to existing values
        withExtraTlsMixin(extraTls): { storegateway+: { ingress+: { grpc+: { extraTls+: if std.isArray(v=extraTls) then extraTls else [extraTls] } } } },
        // Default host for the ingress resource (GRPC)
        //
        // Default: `"thanos-grpc.local"`
        withHostname(hostname): { storegateway+: { ingress+: { grpc+: { hostname: hostname } } } },
        // IngressClass that will be be used to implement the Ingress (Kubernetes 1.18+)
        //
        // Default: `""`
        withIngressClassName(ingressClassName): { storegateway+: { ingress+: { grpc+: { ingressClassName: ingressClassName } } } },
        // Ingress Path
        //
        // Default: `"/"`
        withPath(path): { storegateway+: { ingress+: { grpc+: { path: path } } } },
        // Ingress Path type
        //
        // Default: `"ImplementationSpecific"`
        withPathType(pathType): { storegateway+: { ingress+: { grpc+: { pathType: pathType } } } },
        // If you're providing your own certificates, please use this to add the certificates as secrets
        withSecrets(secrets): { storegateway+: { ingress+: { grpc+: { secrets: if std.isArray(v=secrets) then secrets else [secrets] } } } },
        // If you're providing your own certificates, please use this to add the certificates as secrets
        //
        // **Note:** This function appends passed data to existing values
        withSecretsMixin(secrets): { storegateway+: { ingress+: { grpc+: { secrets+: if std.isArray(v=secrets) then secrets else [secrets] } } } },
        // Create a TLS secret for this ingress record using self-signed certificates generated by Helm
        //
        // Default: `false`
        withSelfSigned(selfSigned): { storegateway+: { ingress+: { grpc+: { selfSigned: selfSigned } } } },
        // Enable TLS configuration for the hostname defined at `storegateway.ingress.grpc.hostname` parameter
        //
        // Default: `false`
        withTls(tls): { storegateway+: { ingress+: { grpc+: { tls: tls } } } },
      },
      // Transforms each element using the function f.
      mapExtraHosts(f): { storegateway+: { ingress+: { extraHosts: std.map(f, super.extraHosts) } } },
      // Transforms each element using the function f.
      mapExtraRules(f): { storegateway+: { ingress+: { extraRules: std.map(f, super.extraRules) } } },
      // Transforms each element using the function f.
      mapExtraTls(f): { storegateway+: { ingress+: { extraTls: std.map(f, super.extraTls) } } },
      // Transforms each element using the function f.
      mapSecrets(f): { storegateway+: { ingress+: { secrets: std.map(f, super.secrets) } } },
      // Additional annotations for the Ingress resource. To enable certificate autogeneration, place here your cert-manager annotations.
      withAnnotations(annotations): { storegateway+: { ingress+: { annotations: annotations } } },
      // Additional annotations for the Ingress resource. To enable certificate autogeneration, place here your cert-manager annotations.
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { storegateway+: { ingress+: { annotations+: annotations } } },
      // Force Ingress API version (automatically detected if not set)
      //
      // Default: `""`
      withApiVersion(apiVersion): { storegateway+: { ingress+: { apiVersion: apiVersion } } },
      // Enable ingress controller resource
      //
      // Default: `false`
      withEnabled(enabled): { storegateway+: { ingress+: { enabled: enabled } } },
      // The list of additional hostnames to be covered with this ingress record.
      withExtraHosts(extraHosts): { storegateway+: { ingress+: { extraHosts: if std.isArray(v=extraHosts) then extraHosts else [extraHosts] } } },
      // The list of additional hostnames to be covered with this ingress record.
      //
      // **Note:** This function appends passed data to existing values
      withExtraHostsMixin(extraHosts): { storegateway+: { ingress+: { extraHosts+: if std.isArray(v=extraHosts) then extraHosts else [extraHosts] } } },
      // Additional rules to be covered with this ingress record
      withExtraRules(extraRules): { storegateway+: { ingress+: { extraRules: if std.isArray(v=extraRules) then extraRules else [extraRules] } } },
      // Additional rules to be covered with this ingress record
      //
      // **Note:** This function appends passed data to existing values
      withExtraRulesMixin(extraRules): { storegateway+: { ingress+: { extraRules+: if std.isArray(v=extraRules) then extraRules else [extraRules] } } },
      // The tls configuration for additional hostnames to be covered with this ingress record.
      withExtraTls(extraTls): { storegateway+: { ingress+: { extraTls: if std.isArray(v=extraTls) then extraTls else [extraTls] } } },
      // The tls configuration for additional hostnames to be covered with this ingress record.
      //
      // **Note:** This function appends passed data to existing values
      withExtraTlsMixin(extraTls): { storegateway+: { ingress+: { extraTls+: if std.isArray(v=extraTls) then extraTls else [extraTls] } } },
      withGrpc(grpc): { storegateway+: { ingress+: { grpc: grpc } } },
      // **Note:** This function merges passed data with existing values
      withGrpcMixin(grpc): { storegateway+: { ingress+: { grpc+: grpc } } },
      // Default host for the ingress resource
      //
      // Default: `"thanos-storegateway.local"`
      withHostname(hostname): { storegateway+: { ingress+: { hostname: hostname } } },
      // IngressClass that will be be used to implement the Ingress (Kubernetes 1.18+)
      //
      // Default: `""`
      withIngressClassName(ingressClassName): { storegateway+: { ingress+: { ingressClassName: ingressClassName } } },
      // Additional label for the Ingress resource.
      withLabels(labels): { storegateway+: { ingress+: { labels: labels } } },
      // Additional label for the Ingress resource.
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { storegateway+: { ingress+: { labels+: labels } } },
      // Ingress path
      //
      // Default: `"/"`
      withPath(path): { storegateway+: { ingress+: { path: path } } },
      // Ingress path type
      //
      // Default: `"ImplementationSpecific"`
      withPathType(pathType): { storegateway+: { ingress+: { pathType: pathType } } },
      // If you're providing your own certificates, please use this to add the certificates as secrets
      withSecrets(secrets): { storegateway+: { ingress+: { secrets: if std.isArray(v=secrets) then secrets else [secrets] } } },
      // If you're providing your own certificates, please use this to add the certificates as secrets
      //
      // **Note:** This function appends passed data to existing values
      withSecretsMixin(secrets): { storegateway+: { ingress+: { secrets+: if std.isArray(v=secrets) then secrets else [secrets] } } },
      // Create a TLS secret for this ingress record using self-signed certificates generated by Helm
      //
      // Default: `false`
      withSelfSigned(selfSigned): { storegateway+: { ingress+: { selfSigned: selfSigned } } },
      // Enable TLS configuration for the hostname defined at `storegateway.ingress.hostname` parameter
      //
      // Default: `false`
      withTls(tls): { storegateway+: { ingress+: { tls: tls } } },
    },
    livenessProbe: {
      // Enable livenessProbe on Thanos Store Gateway containers
      //
      // Default: `true`
      withEnabled(enabled): { storegateway+: { livenessProbe+: { enabled: enabled } } },
      // Failure threshold for livenessProbe
      //
      // Default: `6`
      withFailureThreshold(failureThreshold): { storegateway+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for livenessProbe
      //
      // Default: `30`
      withInitialDelaySeconds(initialDelaySeconds): { storegateway+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for livenessProbe
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { storegateway+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for livenessProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { storegateway+: { livenessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for livenessProbe
      //
      // Default: `30`
      withTimeoutSeconds(timeoutSeconds): { storegateway+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Transforms each element using the function f.
    mapArgs(f): { storegateway+: { args: std.map(f, super.args) } },
    // Transforms each element using the function f.
    mapCommand(f): { storegateway+: { command: std.map(f, super.command) } },
    // Transforms each element using the function f.
    mapExtraEnvVars(f): { storegateway+: { extraEnvVars: std.map(f, super.extraEnvVars) } },
    // Transforms each element using the function f.
    mapExtraFlags(f): { storegateway+: { extraFlags: std.map(f, super.extraFlags) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { storegateway+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { storegateway+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapHostAliases(f): { storegateway+: { hostAliases: std.map(f, super.hostAliases) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { storegateway+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapSidecars(f): { storegateway+: { sidecars: std.map(f, super.sidecars) } },
    // Transforms each element using the function f.
    mapTolerations(f): { storegateway+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { storegateway+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    networkPolicy: {
      // Transforms each element using the function f.
      mapExtraEgress(f): { storegateway+: { networkPolicy+: { extraEgress: std.map(f, super.extraEgress) } } },
      // Transforms each element using the function f.
      mapExtraIngress(f): { storegateway+: { networkPolicy+: { extraIngress: std.map(f, super.extraIngress) } } },
      // Don't require client label for connections
      //
      // Default: `true`
      withAllowExternal(allowExternal): { storegateway+: { networkPolicy+: { allowExternal: allowExternal } } },
      // Allow the pod to access any range of port and all destinations.
      //
      // Default: `true`
      withAllowExternalEgress(allowExternalEgress): { storegateway+: { networkPolicy+: { allowExternalEgress: allowExternalEgress } } },
      // Specifies whether a NetworkPolicy should be created
      //
      // Default: `true`
      withEnabled(enabled): { storegateway+: { networkPolicy+: { enabled: enabled } } },
      // [array] Add extra ingress rules to the NetworkPolicy
      withExtraEgress(extraEgress): { storegateway+: { networkPolicy+: { extraEgress: if std.isArray(v=extraEgress) then extraEgress else [extraEgress] } } },
      // [array] Add extra ingress rules to the NetworkPolicy
      //
      // **Note:** This function appends passed data to existing values
      withExtraEgressMixin(extraEgress): { storegateway+: { networkPolicy+: { extraEgress+: if std.isArray(v=extraEgress) then extraEgress else [extraEgress] } } },
      // [array] Add extra ingress rules to the NetworkPolicy
      withExtraIngress(extraIngress): { storegateway+: { networkPolicy+: { extraIngress: if std.isArray(v=extraIngress) then extraIngress else [extraIngress] } } },
      // [array] Add extra ingress rules to the NetworkPolicy
      //
      // **Note:** This function appends passed data to existing values
      withExtraIngressMixin(extraIngress): { storegateway+: { networkPolicy+: { extraIngress+: if std.isArray(v=extraIngress) then extraIngress else [extraIngress] } } },
      // [object] Labels to match to allow traffic from other namespaces
      withIngressNSMatchLabels(ingressNSMatchLabels): { storegateway+: { networkPolicy+: { ingressNSMatchLabels: ingressNSMatchLabels } } },
      // [object] Labels to match to allow traffic from other namespaces
      //
      // **Note:** This function merges passed data with existing values
      withIngressNSMatchLabelsMixin(ingressNSMatchLabels): { storegateway+: { networkPolicy+: { ingressNSMatchLabels+: ingressNSMatchLabels } } },
      // [object] Pod labels to match to allow traffic from other namespaces
      withIngressNSPodMatchLabels(ingressNSPodMatchLabels): { storegateway+: { networkPolicy+: { ingressNSPodMatchLabels: ingressNSPodMatchLabels } } },
      // [object] Pod labels to match to allow traffic from other namespaces
      //
      // **Note:** This function merges passed data with existing values
      withIngressNSPodMatchLabelsMixin(ingressNSPodMatchLabels): { storegateway+: { networkPolicy+: { ingressNSPodMatchLabels+: ingressNSPodMatchLabels } } },
    },
    nodeAffinityPreset: {
      // Transforms each element using the function f.
      mapValues(f): { storegateway+: { nodeAffinityPreset+: { values: std.map(f, super.values) } } },
      // Thanos Store Gateway node label key to match. Ignored if `storegateway.affinity` is set.
      //
      // Default: `""`
      withKey(key): { storegateway+: { nodeAffinityPreset+: { key: key } } },
      // Thanos Store Gateway node affinity preset type. Ignored if `storegateway.affinity` is set. Allowed values: `soft` or `hard`
      //
      // Default: `""`
      withType(type): { storegateway+: { nodeAffinityPreset+: { type: type } } },
      // Thanos Store Gateway node label values to match. Ignored if `storegateway.affinity` is set.
      withValues(values): { storegateway+: { nodeAffinityPreset+: { values: if std.isArray(v=values) then values else [values] } } },
      // Thanos Store Gateway node label values to match. Ignored if `storegateway.affinity` is set.
      //
      // **Note:** This function appends passed data to existing values
      withValuesMixin(values): { storegateway+: { nodeAffinityPreset+: { values+: if std.isArray(v=values) then values else [values] } } },
    },
    pdb: {
      // Enable/disable a Pod Disruption Budget creation for Thanos Store Gateway
      //
      // Default: `true`
      withCreate(create): { storegateway+: { pdb+: { create: create } } },
      // Maximum number/percentage of pods that may be made unavailable
      //
      // Default: `""`
      withMaxUnavailable(maxUnavailable): { storegateway+: { pdb+: { maxUnavailable: maxUnavailable } } },
      // Minimum number/percentage of pods that should remain scheduled
      //
      // Default: `""`
      withMinAvailable(minAvailable): { storegateway+: { pdb+: { minAvailable: minAvailable } } },
    },
    persistence: {
      // Transforms each element using the function f.
      mapAccessModes(f): { storegateway+: { persistence+: { accessModes: std.map(f, super.accessModes) } } },
      // PVC Access Modes for data volume
      withAccessModes(accessModes): { storegateway+: { persistence+: { accessModes: if std.isArray(v=accessModes) then accessModes else [accessModes] } } },
      // PVC Access Modes for data volume
      //
      // **Note:** This function appends passed data to existing values
      withAccessModesMixin(accessModes): { storegateway+: { persistence+: { accessModes+: if std.isArray(v=accessModes) then accessModes else [accessModes] } } },
      // Annotations for the PVC
      withAnnotations(annotations): { storegateway+: { persistence+: { annotations: annotations } } },
      // Annotations for the PVC
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { storegateway+: { persistence+: { annotations+: annotations } } },
      // Enable data persistence using PVC(s) on Thanos Store Gateway pods
      //
      // Default: `true`
      withEnabled(enabled): { storegateway+: { persistence+: { enabled: enabled } } },
      // Name of an existing PVC to use
      //
      // Default: `""`
      withExistingClaim(existingClaim): { storegateway+: { persistence+: { existingClaim: existingClaim } } },
      // Labels for the PVC
      withLabels(labels): { storegateway+: { persistence+: { labels: labels } } },
      // Labels for the PVC
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { storegateway+: { persistence+: { labels+: labels } } },
      // PVC Storage Request for data volume
      //
      // Default: `"8Gi"`
      withSize(size): { storegateway+: { persistence+: { size: size } } },
      // Specify the `storageClass` used to provision the volume
      //
      // Default: `""`
      withStorageClass(storageClass): { storegateway+: { persistence+: { storageClass: storageClass } } },
    },
    persistentVolumeClaimRetentionPolicy: {
      // Enable Persistent volume retention policy for Thanos Store Gateway Statefulset
      //
      // Default: `false`
      withEnabled(enabled): { storegateway+: { persistentVolumeClaimRetentionPolicy+: { enabled: enabled } } },
      // Volume retention behavior that applies when the StatefulSet is deleted
      //
      // Default: `"Retain"`
      withWhenDeleted(whenDeleted): { storegateway+: { persistentVolumeClaimRetentionPolicy+: { whenDeleted: whenDeleted } } },
      // Volume retention behavior when the replica count of the StatefulSet is reduced
      //
      // Default: `"Retain"`
      withWhenScaled(whenScaled): { storegateway+: { persistentVolumeClaimRetentionPolicy+: { whenScaled: whenScaled } } },
    },
    podSecurityContext: {
      // Transforms each element using the function f.
      mapSupplementalGroups(f): { storegateway+: { podSecurityContext+: { supplementalGroups: std.map(f, super.supplementalGroups) } } },
      // Transforms each element using the function f.
      mapSysctls(f): { storegateway+: { podSecurityContext+: { sysctls: std.map(f, super.sysctls) } } },
      // Enable security context for the Thanos Store Gateway pods
      //
      // Default: `true`
      withEnabled(enabled): { storegateway+: { podSecurityContext+: { enabled: enabled } } },
      // Group ID for the filesystem used by Thanos Store Gateway pods
      //
      // Default: `1001`
      withFsGroup(fsGroup): { storegateway+: { podSecurityContext+: { fsGroup: fsGroup } } },
      // Set filesystem group change policy
      //
      // Default: `"Always"`
      withFsGroupChangePolicy(fsGroupChangePolicy): { storegateway+: { podSecurityContext+: { fsGroupChangePolicy: fsGroupChangePolicy } } },
      // Set filesystem extra groups
      withSupplementalGroups(supplementalGroups): { storegateway+: { podSecurityContext+: { supplementalGroups: if std.isArray(v=supplementalGroups) then supplementalGroups else [supplementalGroups] } } },
      // Set filesystem extra groups
      //
      // **Note:** This function appends passed data to existing values
      withSupplementalGroupsMixin(supplementalGroups): { storegateway+: { podSecurityContext+: { supplementalGroups+: if std.isArray(v=supplementalGroups) then supplementalGroups else [supplementalGroups] } } },
      // Set kernel settings using the sysctl interface
      withSysctls(sysctls): { storegateway+: { podSecurityContext+: { sysctls: if std.isArray(v=sysctls) then sysctls else [sysctls] } } },
      // Set kernel settings using the sysctl interface
      //
      // **Note:** This function appends passed data to existing values
      withSysctlsMixin(sysctls): { storegateway+: { podSecurityContext+: { sysctls+: if std.isArray(v=sysctls) then sysctls else [sysctls] } } },
    },
    readinessProbe: {
      // Enable readinessProbe on Thanos Store Gateway containers
      //
      // Default: `true`
      withEnabled(enabled): { storegateway+: { readinessProbe+: { enabled: enabled } } },
      // Failure threshold for readinessProbe
      //
      // Default: `6`
      withFailureThreshold(failureThreshold): { storegateway+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for readinessProbe
      //
      // Default: `30`
      withInitialDelaySeconds(initialDelaySeconds): { storegateway+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for readinessProbe
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { storegateway+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for readinessProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { storegateway+: { readinessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for readinessProbe
      //
      // Default: `30`
      withTimeoutSeconds(timeoutSeconds): { storegateway+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    service: {
      headless: {
        // Annotations for the headless service.
        withAnnotations(annotations): { storegateway+: { service+: { headless+: { annotations: annotations } } } },
        // Annotations for the headless service.
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { storegateway+: { service+: { headless+: { annotations+: annotations } } } },
      },
      // Transforms each element using the function f.
      mapExtraPorts(f): { storegateway+: { service+: { extraPorts: std.map(f, super.extraPorts) } } },
      // Transforms each element using the function f.
      mapIpFamilies(f): { storegateway+: { service+: { ipFamilies: std.map(f, super.ipFamilies) } } },
      // Transforms each element using the function f.
      mapLoadBalancerSourceRanges(f): { storegateway+: { service+: { loadBalancerSourceRanges: std.map(f, super.loadBalancerSourceRanges) } } },
      nodePorts: {
        // Specify the Thanos Store Gateway GRPC nodePort value for the LoadBalancer and NodePort service types
        //
        // Default: `""`
        withGrpc(grpc): { storegateway+: { service+: { nodePorts+: { grpc: grpc } } } },
        // Specify the Thanos Store Gateway HTTP nodePort value for the LoadBalancer and NodePort service types
        //
        // Default: `""`
        withHttp(http): { storegateway+: { service+: { nodePorts+: { http: http } } } },
      },
      ports: {
        // Thanos Store Gateway service GRPC port
        //
        // Default: `10901`
        withGrpc(grpc): { storegateway+: { service+: { ports+: { grpc: grpc } } } },
        // Thanos Store Gateway service HTTP port
        //
        // Default: `9090`
        withHttp(http): { storegateway+: { service+: { ports+: { http: http } } } },
      },
      // Additional Headless service
      //
      // Default: `false`
      withAdditionalHeadless(additionalHeadless): { storegateway+: { service+: { additionalHeadless: additionalHeadless } } },
      // Annotations for Thanos Store Gateway service
      withAnnotations(annotations): { storegateway+: { service+: { annotations: annotations } } },
      // Annotations for Thanos Store Gateway service
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { storegateway+: { service+: { annotations+: annotations } } },
      // Thanos Store Gateway service clusterIP IP
      //
      // Default: `""`
      withClusterIP(clusterIP): { storegateway+: { service+: { clusterIP: clusterIP } } },
      // Thanos Store Gateway service externalTrafficPolicy
      //
      // Default: `"Cluster"`
      withExternalTrafficPolicy(externalTrafficPolicy): { storegateway+: { service+: { externalTrafficPolicy: externalTrafficPolicy } } },
      // Extra ports to expose in the Thanos Store Gateway service
      withExtraPorts(extraPorts): { storegateway+: { service+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // Extra ports to expose in the Thanos Store Gateway service
      //
      // **Note:** This function appends passed data to existing values
      withExtraPortsMixin(extraPorts): { storegateway+: { service+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      withHeadless(headless): { storegateway+: { service+: { headless: headless } } },
      // **Note:** This function merges passed data with existing values
      withHeadlessMixin(headless): { storegateway+: { service+: { headless+: headless } } },
      // A list of IP families for the Service that should be supported, in the order in which they should be applied. Can be "IPv4" and/or "IPv6".
      withIpFamilies(ipFamilies): { storegateway+: { service+: { ipFamilies: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } } },
      // A list of IP families for the Service that should be supported, in the order in which they should be applied. Can be "IPv4" and/or "IPv6".
      //
      // **Note:** This function appends passed data to existing values
      withIpFamiliesMixin(ipFamilies): { storegateway+: { service+: { ipFamilies+: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } } },
      // Sets the IP family policy for the Service to be able to configure dual-stack; see [Configure dual-stack](https://kubernetes.io/docs/concepts/services-networking/dual-stack/#services).
      //
      // Default: `""`
      withIpFamilyPolicy(ipFamilyPolicy): { storegateway+: { service+: { ipFamilyPolicy: ipFamilyPolicy } } },
      // Selector for Thanos Query service
      withLabelSelectorsOverride(labelSelectorsOverride): { storegateway+: { service+: { labelSelectorsOverride: labelSelectorsOverride } } },
      // Selector for Thanos Query service
      //
      // **Note:** This function merges passed data with existing values
      withLabelSelectorsOverrideMixin(labelSelectorsOverride): { storegateway+: { service+: { labelSelectorsOverride+: labelSelectorsOverride } } },
      // Extra labels for Thanos Store Gateway service
      withLabels(labels): { storegateway+: { service+: { labels: labels } } },
      // Extra labels for Thanos Store Gateway service
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { storegateway+: { service+: { labels+: labels } } },
      // Load balancer IP if service type is `LoadBalancer`
      //
      // Default: `""`
      withLoadBalancerIP(loadBalancerIP): { storegateway+: { service+: { loadBalancerIP: loadBalancerIP } } },
      // Addresses that are allowed when service is LoadBalancer
      withLoadBalancerSourceRanges(loadBalancerSourceRanges): { storegateway+: { service+: { loadBalancerSourceRanges: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } },
      // Addresses that are allowed when service is LoadBalancer
      //
      // **Note:** This function appends passed data to existing values
      withLoadBalancerSourceRangesMixin(loadBalancerSourceRanges): { storegateway+: { service+: { loadBalancerSourceRanges+: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } },
      withNodePorts(nodePorts): { storegateway+: { service+: { nodePorts: nodePorts } } },
      // **Note:** This function merges passed data with existing values
      withNodePortsMixin(nodePorts): { storegateway+: { service+: { nodePorts+: nodePorts } } },
      withPorts(ports): { storegateway+: { service+: { ports: ports } } },
      // **Note:** This function merges passed data with existing values
      withPortsMixin(ports): { storegateway+: { service+: { ports+: ports } } },
      // Kubernetes service type
      //
      // Default: `"ClusterIP"`
      withType(type): { storegateway+: { service+: { type: type } } },
    },
    serviceAccount: {
      // Annotations for Thanos Store Gateway Service Account
      withAnnotations(annotations): { storegateway+: { serviceAccount+: { annotations: annotations } } },
      // Annotations for Thanos Store Gateway Service Account
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { storegateway+: { serviceAccount+: { annotations+: annotations } } },
      // Enable/disable auto mounting of the service account token
      //
      // Default: `false`
      withAutomountServiceAccountToken(automountServiceAccountToken): { storegateway+: { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } } },
      // Specifies whether a ServiceAccount should be created
      //
      // Default: `true`
      withCreate(create): { storegateway+: { serviceAccount+: { create: create } } },
      // Name of the service account to use. If not set and create is true, a name is generated using the fullname template.
      //
      // Default: `""`
      withName(name): { storegateway+: { serviceAccount+: { name: name } } },
    },
    sharded: {
      hashPartitioning: {
        // Transforms each element using the function f.
        mapExtraRelabelingConfigs(f): { storegateway+: { sharded+: { hashPartitioning+: { extraRelabelingConfigs: std.map(f, super.extraRelabelingConfigs) } } } },
        // Setting extra relabel config
        withExtraRelabelingConfigs(extraRelabelingConfigs): { storegateway+: { sharded+: { hashPartitioning+: { extraRelabelingConfigs: if std.isArray(v=extraRelabelingConfigs) then extraRelabelingConfigs else [extraRelabelingConfigs] } } } },
        // Setting extra relabel config
        //
        // **Note:** This function appends passed data to existing values
        withExtraRelabelingConfigsMixin(extraRelabelingConfigs): { storegateway+: { sharded+: { hashPartitioning+: { extraRelabelingConfigs+: if std.isArray(v=extraRelabelingConfigs) then extraRelabelingConfigs else [extraRelabelingConfigs] } } } },
        // Setting hashPartitioning will create multiple store statefulsets based on the number of shards specified using the hashmod of the blocks
        //
        // Default: `""`
        withShards(shards): { storegateway+: { sharded+: { hashPartitioning+: { shards: shards } } } },
      },
      // Transforms each element using the function f.
      mapTimePartitioning(f): { storegateway+: { sharded+: { timePartitioning: std.map(f, super.timePartitioning) } } },
      service: {
        grpc: {
          // Transforms each element using the function f.
          mapNodePorts(f): { storegateway+: { sharded+: { service+: { grpc+: { nodePorts: std.map(f, super.nodePorts) } } } } },
          // Array of grpc node ports used for Store Gateway service. Length must be the same as the number of shards
          withNodePorts(nodePorts): { storegateway+: { sharded+: { service+: { grpc+: { nodePorts: if std.isArray(v=nodePorts) then nodePorts else [nodePorts] } } } } },
          // Array of grpc node ports used for Store Gateway service. Length must be the same as the number of shards
          //
          // **Note:** This function appends passed data to existing values
          withNodePortsMixin(nodePorts): { storegateway+: { sharded+: { service+: { grpc+: { nodePorts+: if std.isArray(v=nodePorts) then nodePorts else [nodePorts] } } } } },
        },
        http: {
          // Transforms each element using the function f.
          mapNodePorts(f): { storegateway+: { sharded+: { service+: { http+: { nodePorts: std.map(f, super.nodePorts) } } } } },
          // Array of http node ports used for Store Gateway service. Length must be the same as the number of shards
          withNodePorts(nodePorts): { storegateway+: { sharded+: { service+: { http+: { nodePorts: if std.isArray(v=nodePorts) then nodePorts else [nodePorts] } } } } },
          // Array of http node ports used for Store Gateway service. Length must be the same as the number of shards
          //
          // **Note:** This function appends passed data to existing values
          withNodePortsMixin(nodePorts): { storegateway+: { sharded+: { service+: { http+: { nodePorts+: if std.isArray(v=nodePorts) then nodePorts else [nodePorts] } } } } },
        },
        // Transforms each element using the function f.
        mapClusterIPs(f): { storegateway+: { sharded+: { service+: { clusterIPs: std.map(f, super.clusterIPs) } } } },
        // Transforms each element using the function f.
        mapLoadBalancerIPs(f): { storegateway+: { sharded+: { service+: { loadBalancerIPs: std.map(f, super.loadBalancerIPs) } } } },
        // Array of cluster IPs for each Store Gateway service. Length must be the same as the number of shards
        withClusterIPs(clusterIPs): { storegateway+: { sharded+: { service+: { clusterIPs: if std.isArray(v=clusterIPs) then clusterIPs else [clusterIPs] } } } },
        // Array of cluster IPs for each Store Gateway service. Length must be the same as the number of shards
        //
        // **Note:** This function appends passed data to existing values
        withClusterIPsMixin(clusterIPs): { storegateway+: { sharded+: { service+: { clusterIPs+: if std.isArray(v=clusterIPs) then clusterIPs else [clusterIPs] } } } },
        withGrpc(grpc): { storegateway+: { sharded+: { service+: { grpc: grpc } } } },
        // **Note:** This function merges passed data with existing values
        withGrpcMixin(grpc): { storegateway+: { sharded+: { service+: { grpc+: grpc } } } },
        withHttp(http): { storegateway+: { sharded+: { service+: { http: http } } } },
        // **Note:** This function merges passed data with existing values
        withHttpMixin(http): { storegateway+: { sharded+: { service+: { http+: http } } } },
        // Array of load balancer IPs for each Store Gateway service. Length must be the same as the number of shards
        withLoadBalancerIPs(loadBalancerIPs): { storegateway+: { sharded+: { service+: { loadBalancerIPs: if std.isArray(v=loadBalancerIPs) then loadBalancerIPs else [loadBalancerIPs] } } } },
        // Array of load balancer IPs for each Store Gateway service. Length must be the same as the number of shards
        //
        // **Note:** This function appends passed data to existing values
        withLoadBalancerIPsMixin(loadBalancerIPs): { storegateway+: { sharded+: { service+: { loadBalancerIPs+: if std.isArray(v=loadBalancerIPs) then loadBalancerIPs else [loadBalancerIPs] } } } },
      },
      // Helpers to construct a single item of `timePartitioning`.
      //
      // [array] Setting time timePartitioning will create multiple store deployments based on the number of partitions
      timePartitioning: {
        // Default: `""`
        withMax(max): { max: max },
        // Default: `""`
        withMin(min): { min: min },
      },
      // Enable sharding for Thanos Store Gateway
      //
      // Default: `false`
      withEnabled(enabled): { storegateway+: { sharded+: { enabled: enabled } } },
      withHashPartitioning(hashPartitioning): { storegateway+: { sharded+: { hashPartitioning: hashPartitioning } } },
      // **Note:** This function merges passed data with existing values
      withHashPartitioningMixin(hashPartitioning): { storegateway+: { sharded+: { hashPartitioning+: hashPartitioning } } },
      withService(service): { storegateway+: { sharded+: { service: service } } },
      // **Note:** This function merges passed data with existing values
      withServiceMixin(service): { storegateway+: { sharded+: { service+: service } } },
      // [array] Setting time timePartitioning will create multiple store deployments based on the number of partitions
      withTimePartitioning(timePartitioning): { storegateway+: { sharded+: { timePartitioning: if std.isArray(v=timePartitioning) then timePartitioning else [timePartitioning] } } },
      // [array] Setting time timePartitioning will create multiple store deployments based on the number of partitions
      //
      // **Note:** This function appends passed data to existing values
      withTimePartitioningMixin(timePartitioning): { storegateway+: { sharded+: { timePartitioning+: if std.isArray(v=timePartitioning) then timePartitioning else [timePartitioning] } } },
    },
    startupProbe: {
      // Enable startupProbe on Thanos Store Gateway containers
      //
      // Default: `false`
      withEnabled(enabled): { storegateway+: { startupProbe+: { enabled: enabled } } },
      // Failure threshold for startupProbe
      //
      // Default: `15`
      withFailureThreshold(failureThreshold): { storegateway+: { startupProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for startupProbe
      //
      // Default: `5`
      withInitialDelaySeconds(initialDelaySeconds): { storegateway+: { startupProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for startupProbe
      //
      // Default: `5`
      withPeriodSeconds(periodSeconds): { storegateway+: { startupProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for startupProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { storegateway+: { startupProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for startupProbe
      //
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { storegateway+: { startupProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    updateStrategy: {
      // Update strategy type for Thanos Store Gateway replicas
      //
      // Default: `"RollingUpdate"`
      withType(type): { storegateway+: { updateStrategy+: { type: type } } },
    },
    // Thanos Store Gateway affinity for pod assignment
    withAffinity(affinity): { storegateway+: { affinity: affinity } },
    // Thanos Store Gateway affinity for pod assignment
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { storegateway+: { affinity+: affinity } },
    // Override default container args (useful when using custom images)
    withArgs(args): { storegateway+: { args: if std.isArray(v=args) then args else [args] } },
    // Override default container args (useful when using custom images)
    //
    // **Note:** This function appends passed data to existing values
    withArgsMixin(args): { storegateway+: { args+: if std.isArray(v=args) then args else [args] } },
    // Enable/disable auto mounting of the service account token only for the sts
    //
    // Default: `true`
    withAutomountServiceAccountToken(automountServiceAccountToken): { storegateway+: { automountServiceAccountToken: automountServiceAccountToken } },
    withAutoscaling(autoscaling): { storegateway+: { autoscaling: autoscaling } },
    // **Note:** This function merges passed data with existing values
    withAutoscalingMixin(autoscaling): { storegateway+: { autoscaling+: autoscaling } },
    // Override default container command (useful when using custom images)
    withCommand(command): { storegateway+: { command: if std.isArray(v=command) then command else [command] } },
    // Override default container command (useful when using custom images)
    //
    // **Note:** This function appends passed data to existing values
    withCommandMixin(command): { storegateway+: { command+: if std.isArray(v=command) then command else [command] } },
    // Thanos Store Gateway configuration
    //
    // Default: `""`
    withConfig(config): { storegateway+: { config: config } },
    withContainerPorts(containerPorts): { storegateway+: { containerPorts: containerPorts } },
    // **Note:** This function merges passed data with existing values
    withContainerPortsMixin(containerPorts): { storegateway+: { containerPorts+: containerPorts } },
    withContainerSecurityContext(containerSecurityContext): { storegateway+: { containerSecurityContext: containerSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { storegateway+: { containerSecurityContext+: containerSecurityContext } },
    // Custom livenessProbe that overrides the default one
    withCustomLivenessProbe(customLivenessProbe): { storegateway+: { customLivenessProbe: customLivenessProbe } },
    // Custom livenessProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomLivenessProbeMixin(customLivenessProbe): { storegateway+: { customLivenessProbe+: customLivenessProbe } },
    // Custom readinessProbe that overrides the default one
    withCustomReadinessProbe(customReadinessProbe): { storegateway+: { customReadinessProbe: customReadinessProbe } },
    // Custom readinessProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomReadinessProbeMixin(customReadinessProbe): { storegateway+: { customReadinessProbe+: customReadinessProbe } },
    // Custom startupProbe that overrides the default one
    withCustomStartupProbe(customStartupProbe): { storegateway+: { customStartupProbe: customStartupProbe } },
    // Custom startupProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomStartupProbeMixin(customStartupProbe): { storegateway+: { customStartupProbe+: customStartupProbe } },
    // Deployment pod DNS config
    withDnsConfig(dnsConfig): { storegateway+: { dnsConfig: dnsConfig } },
    // Deployment pod DNS config
    //
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { storegateway+: { dnsConfig+: dnsConfig } },
    // Deployment pod DNS policy
    //
    // Default: `""`
    withDnsPolicy(dnsPolicy): { storegateway+: { dnsPolicy: dnsPolicy } },
    // Enable/disable Thanos Store Gateway component
    //
    // Default: `false`
    withEnabled(enabled): { storegateway+: { enabled: enabled } },
    // Name of existing ConfigMap with Thanos Store Gateway configuration
    //
    // Default: `""`
    withExistingConfigmap(existingConfigmap): { storegateway+: { existingConfigmap: existingConfigmap } },
    // Specifies whether the Thanos Store Gateway statefulset is scaled by an external autoscaler
    //
    // Default: `false`
    withExternalAutoscaler(externalAutoscaler): { storegateway+: { externalAutoscaler: externalAutoscaler } },
    // Extra environment variables for Thanos Store Gateway container
    withExtraEnvVars(extraEnvVars): { storegateway+: { extraEnvVars: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Name of existing ConfigMap containing extra env vars for Thanos Store Gateway nodes
    //
    // Default: `""`
    withExtraEnvVarsCM(extraEnvVarsCM): { storegateway+: { extraEnvVarsCM: extraEnvVarsCM } },
    // Extra environment variables for Thanos Store Gateway container
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvVarsMixin(extraEnvVars): { storegateway+: { extraEnvVars+: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Name of existing Secret containing extra env vars for Thanos Store Gateway nodes
    //
    // Default: `""`
    withExtraEnvVarsSecret(extraEnvVarsSecret): { storegateway+: { extraEnvVarsSecret: extraEnvVarsSecret } },
    // Extra Flags to passed to Thanos Store Gateway
    withExtraFlags(extraFlags): { storegateway+: { extraFlags: if std.isArray(v=extraFlags) then extraFlags else [extraFlags] } },
    // Extra Flags to passed to Thanos Store Gateway
    //
    // **Note:** This function appends passed data to existing values
    withExtraFlagsMixin(extraFlags): { storegateway+: { extraFlags+: if std.isArray(v=extraFlags) then extraFlags else [extraFlags] } },
    // Extra volume mounts to add to the storegateway container
    withExtraVolumeMounts(extraVolumeMounts): { storegateway+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Extra volume mounts to add to the storegateway container
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { storegateway+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Extra volumes to add to Thanos Store Gateway
    withExtraVolumes(extraVolumes): { storegateway+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Extra volumes to add to Thanos Store Gateway
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { storegateway+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    withGrpc(grpc): { storegateway+: { grpc: grpc } },
    // **Note:** This function merges passed data with existing values
    withGrpcMixin(grpc): { storegateway+: { grpc+: grpc } },
    // Deployment pod host aliases
    withHostAliases(hostAliases): { storegateway+: { hostAliases: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    // Deployment pod host aliases
    //
    // **Note:** This function appends passed data to existing values
    withHostAliasesMixin(hostAliases): { storegateway+: { hostAliases+: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    withIngress(ingress): { storegateway+: { ingress: ingress } },
    // **Note:** This function merges passed data with existing values
    withIngressMixin(ingress): { storegateway+: { ingress+: ingress } },
    // Add additional init containers to the Thanos Store Gateway pods
    withInitContainers(initContainers): { storegateway+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Add additional init containers to the Thanos Store Gateway pods
    //
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { storegateway+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // for the Thanos Store Gateway container(s) to automate configuration before or after startup
    withLifecycleHooks(lifecycleHooks): { storegateway+: { lifecycleHooks: lifecycleHooks } },
    // for the Thanos Store Gateway container(s) to automate configuration before or after startup
    //
    // **Note:** This function merges passed data with existing values
    withLifecycleHooksMixin(lifecycleHooks): { storegateway+: { lifecycleHooks+: lifecycleHooks } },
    withLivenessProbe(livenessProbe): { storegateway+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { storegateway+: { livenessProbe+: livenessProbe } },
    // Thanos Store Gateway log format
    //
    // Default: `"logfmt"`
    withLogFormat(logFormat): { storegateway+: { logFormat: logFormat } },
    // Thanos Store Gateway log level
    //
    // Default: `"info"`
    withLogLevel(logLevel): { storegateway+: { logLevel: logLevel } },
    withNetworkPolicy(networkPolicy): { storegateway+: { networkPolicy: networkPolicy } },
    // **Note:** This function merges passed data with existing values
    withNetworkPolicyMixin(networkPolicy): { storegateway+: { networkPolicy+: networkPolicy } },
    withNodeAffinityPreset(nodeAffinityPreset): { storegateway+: { nodeAffinityPreset: nodeAffinityPreset } },
    // **Note:** This function merges passed data with existing values
    withNodeAffinityPresetMixin(nodeAffinityPreset): { storegateway+: { nodeAffinityPreset+: nodeAffinityPreset } },
    // Thanos Store Gateway node labels for pod assignment
    withNodeSelector(nodeSelector): { storegateway+: { nodeSelector: nodeSelector } },
    // Thanos Store Gateway node labels for pod assignment
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { storegateway+: { nodeSelector+: nodeSelector } },
    withPdb(pdb): { storegateway+: { pdb: pdb } },
    // **Note:** This function merges passed data with existing values
    withPdbMixin(pdb): { storegateway+: { pdb+: pdb } },
    withPersistence(persistence): { storegateway+: { persistence: persistence } },
    // **Note:** This function merges passed data with existing values
    withPersistenceMixin(persistence): { storegateway+: { persistence+: persistence } },
    withPersistentVolumeClaimRetentionPolicy(persistentVolumeClaimRetentionPolicy): { storegateway+: { persistentVolumeClaimRetentionPolicy: persistentVolumeClaimRetentionPolicy } },
    // **Note:** This function merges passed data with existing values
    withPersistentVolumeClaimRetentionPolicyMixin(persistentVolumeClaimRetentionPolicy): { storegateway+: { persistentVolumeClaimRetentionPolicy+: persistentVolumeClaimRetentionPolicy } },
    // Thanos Store Gateway pod affinity preset
    //
    // Default: `""`
    withPodAffinityPreset(podAffinityPreset): { storegateway+: { podAffinityPreset: podAffinityPreset } },
    // Annotations for Thanos Store Gateway pods
    withPodAnnotations(podAnnotations): { storegateway+: { podAnnotations: podAnnotations } },
    // Annotations for Thanos Store Gateway pods
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { storegateway+: { podAnnotations+: podAnnotations } },
    // Thanos Store Gateway pod anti-affinity preset. Ignored if `storegateway.affinity` is set. Allowed values: `soft` or `hard`
    //
    // Default: `"soft"`
    withPodAntiAffinityPreset(podAntiAffinityPreset): { storegateway+: { podAntiAffinityPreset: podAntiAffinityPreset } },
    // Thanos Store Gateway pod labels
    withPodLabels(podLabels): { storegateway+: { podLabels: podLabels } },
    // Thanos Store Gateway pod labels
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { storegateway+: { podLabels+: podLabels } },
    // Statefulset Pod management policy: OrderedReady (default) or Parallel
    //
    // Default: `"OrderedReady"`
    withPodManagementPolicy(podManagementPolicy): { storegateway+: { podManagementPolicy: podManagementPolicy } },
    withPodSecurityContext(podSecurityContext): { storegateway+: { podSecurityContext: podSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { storegateway+: { podSecurityContext+: podSecurityContext } },
    // Thanos Store Gateway priorityClassName
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { storegateway+: { priorityClassName: priorityClassName } },
    withReadinessProbe(readinessProbe): { storegateway+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { storegateway+: { readinessProbe+: readinessProbe } },
    // Number of Thanos Store Gateway replicas to deploy
    //
    // Default: `1`
    withReplicaCount(replicaCount): { storegateway+: { replicaCount: replicaCount } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    withResources(resources): { storegateway+: { resources: resources } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { storegateway+: { resources+: resources } },
    // Set container resources according to one common preset (allowed values: none, nano, micro, small, medium, large, xlarge, 2xlarge). This is ignored if storegateway.resources is set (storegateway.resources is recommended for production).
    //
    // Default: `"nano"`
    withResourcesPreset(resourcesPreset): { storegateway+: { resourcesPreset: resourcesPreset } },
    // The number of old history to retain to allow rollback
    //
    // Default: `10`
    withRevisionHistoryLimit(revisionHistoryLimit): { storegateway+: { revisionHistoryLimit: revisionHistoryLimit } },
    // Name of the k8s scheduler (other than default) for Thanos Store Gateway pods
    //
    // Default: `""`
    withSchedulerName(schedulerName): { storegateway+: { schedulerName: schedulerName } },
    withService(service): { storegateway+: { service: service } },
    withServiceAccount(serviceAccount): { storegateway+: { serviceAccount: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { storegateway+: { serviceAccount+: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { storegateway+: { service+: service } },
    withSharded(sharded): { storegateway+: { sharded: sharded } },
    // **Note:** This function merges passed data with existing values
    withShardedMixin(sharded): { storegateway+: { sharded+: sharded } },
    // Extra containers running as sidecars to Thanos Store Gateway pods
    withSidecars(sidecars): { storegateway+: { sidecars: if std.isArray(v=sidecars) then sidecars else [sidecars] } },
    // Extra containers running as sidecars to Thanos Store Gateway pods
    //
    // **Note:** This function appends passed data to existing values
    withSidecarsMixin(sidecars): { storegateway+: { sidecars+: if std.isArray(v=sidecars) then sidecars else [sidecars] } },
    withStartupProbe(startupProbe): { storegateway+: { startupProbe: startupProbe } },
    // **Note:** This function merges passed data with existing values
    withStartupProbeMixin(startupProbe): { storegateway+: { startupProbe+: startupProbe } },
    // Thanos Store Gateway statefulset annotations
    withStatefulsetAnnotations(statefulsetAnnotations): { storegateway+: { statefulsetAnnotations: statefulsetAnnotations } },
    // Thanos Store Gateway statefulset annotations
    //
    // **Note:** This function merges passed data with existing values
    withStatefulsetAnnotationsMixin(statefulsetAnnotations): { storegateway+: { statefulsetAnnotations+: statefulsetAnnotations } },
    // Thanos Store Gateway statefulset labels
    withStatefulsetLabels(statefulsetLabels): { storegateway+: { statefulsetLabels: statefulsetLabels } },
    // Thanos Store Gateway statefulset labels
    //
    // **Note:** This function merges passed data with existing values
    withStatefulsetLabelsMixin(statefulsetLabels): { storegateway+: { statefulsetLabels+: statefulsetLabels } },
    // Thanos Store Gateway tolerations for pod assignment
    withTolerations(tolerations): { storegateway+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Thanos Store Gateway tolerations for pod assignment
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { storegateway+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Topology Spread Constraints for Thanos Store Gateway pods assignment spread across your cluster among failure-domains
    withTopologySpreadConstraints(topologySpreadConstraints): { storegateway+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Topology Spread Constraints for Thanos Store Gateway pods assignment spread across your cluster among failure-domains
    //
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { storegateway+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    withUpdateStrategy(updateStrategy): { storegateway+: { updateStrategy: updateStrategy } },
    // **Note:** This function merges passed data with existing values
    withUpdateStrategyMixin(updateStrategy): { storegateway+: { updateStrategy+: updateStrategy } },
    // Specify whether to use `endpoint-group` when querying the Store API of HA Store Gateway replicas
    //
    // Default: `false`
    withUseEndpointGroup(useEndpointGroup): { storegateway+: { useEndpointGroup: useEndpointGroup } },
  },
  volumePermissions: {
    image: {
      // Transforms each element using the function f.
      mapPullSecrets(f): { volumePermissions+: { image+: { pullSecrets: std.map(f, super.pullSecrets) } } },
      // Init container volume-permissions image digest in the way sha256:aa.... Please note this parameter, if set, will override the tag
      //
      // Default: `""`
      withDigest(digest): { volumePermissions+: { image+: { digest: digest } } },
      // Init container volume-permissions image pull policy
      //
      // Default: `"IfNotPresent"`
      withPullPolicy(pullPolicy): { volumePermissions+: { image+: { pullPolicy: pullPolicy } } },
      // Specify docker-registry secret names as an array
      withPullSecrets(pullSecrets): { volumePermissions+: { image+: { pullSecrets: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // Specify docker-registry secret names as an array
      //
      // **Note:** This function appends passed data to existing values
      withPullSecretsMixin(pullSecrets): { volumePermissions+: { image+: { pullSecrets+: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // [default: REGISTRY_NAME] Init container volume-permissions image registry
      //
      // Default: `"docker.io"`
      withRegistry(registry): { volumePermissions+: { image+: { registry: registry } } },
      // [default: REPOSITORY_NAME/os-shell] Init container volume-permissions image repository
      //
      // Default: `"bitnami/os-shell"`
      withRepository(repository): { volumePermissions+: { image+: { repository: repository } } },
      // Default: `"12-debian-12-r50"`
      withTag(tag): { volumePermissions+: { image+: { tag: tag } } },
    },
    // Enable init container that changes the owner/group of the PV mount point to `runAsUser:fsGroup`
    //
    // Default: `false`
    withEnabled(enabled): { volumePermissions+: { enabled: enabled } },
    withImage(image): { volumePermissions+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { volumePermissions+: { image+: image } },
  },
  withAuth(auth): { auth: auth },
  // **Note:** This function merges passed data with existing values
  withAuthMixin(auth): { auth+: auth },
  // The [bucket cache configuration](https://thanos.io/tip/components/store.md/)
  //
  // Default: `""`
  withBucketCacheConfig(bucketCacheConfig): { bucketCacheConfig: bucketCacheConfig },
  withBucketweb(bucketweb): { bucketweb: bucketweb },
  // **Note:** This function merges passed data with existing values
  withBucketwebMixin(bucketweb): { bucketweb+: bucketweb },
  // Kubernetes Cluster Domain
  //
  // Default: `"cluster.local"`
  withClusterDomain(clusterDomain): { clusterDomain: clusterDomain },
  // Values of the `common` subchart.
  withCommon(common): { common: common },
  // Add annotations to all the deployed resources
  withCommonAnnotations(commonAnnotations): { commonAnnotations: commonAnnotations },
  // Add annotations to all the deployed resources
  //
  // **Note:** This function merges passed data with existing values
  withCommonAnnotationsMixin(commonAnnotations): { commonAnnotations+: commonAnnotations },
  // Add labels to all the deployed resources
  withCommonLabels(commonLabels): { commonLabels: commonLabels },
  // Add labels to all the deployed resources
  //
  // **Note:** This function merges passed data with existing values
  withCommonLabelsMixin(commonLabels): { commonLabels+: commonLabels },
  // Values of the `common` subchart.
  //
  // **Note:** This function merges passed data with existing values
  withCommonMixin(common): { common+: common },
  withCompactor(compactor): { compactor: compactor },
  // **Note:** This function merges passed data with existing values
  withCompactorMixin(compactor): { compactor+: compactor },
  // Secret containing the HTTPS and Basic auth configuration
  //
  // Default: `""`
  withExistingHttpConfigSecret(existingHttpConfigSecret): { existingHttpConfigSecret: existingHttpConfigSecret },
  // Secret with Objstore Configuration
  //
  // Default: `""`
  withExistingObjstoreSecret(existingObjstoreSecret): { existingObjstoreSecret: existingObjstoreSecret },
  // Optional item list for specifying a custom Secret key. If so, path should be objstore.yml
  withExistingObjstoreSecretItems(existingObjstoreSecretItems): { existingObjstoreSecretItems: if std.isArray(v=existingObjstoreSecretItems) then existingObjstoreSecretItems else [existingObjstoreSecretItems] },
  // Optional item list for specifying a custom Secret key. If so, path should be objstore.yml
  //
  // **Note:** This function appends passed data to existing values
  withExistingObjstoreSecretItemsMixin(existingObjstoreSecretItems): { existingObjstoreSecretItems+: if std.isArray(v=existingObjstoreSecretItems) then existingObjstoreSecretItems else [existingObjstoreSecretItems] },
  // Array of extra objects to deploy with the release
  withExtraDeploy(extraDeploy): { extraDeploy: if std.isArray(v=extraDeploy) then extraDeploy else [extraDeploy] },
  // Array of extra objects to deploy with the release
  //
  // **Note:** This function appends passed data to existing values
  withExtraDeployMixin(extraDeploy): { extraDeploy+: if std.isArray(v=extraDeploy) then extraDeploy else [extraDeploy] },
  // String to fully override common.names.fullname template
  //
  // Default: `""`
  withFullnameOverride(fullnameOverride): { fullnameOverride: fullnameOverride },
  withGlobal(global): { global: global },
  // **Note:** This function merges passed data with existing values
  withGlobalMixin(global): { global+: global },
  // The [https and basic auth configuration](https://thanos.io/tip/operating/https.md/)
  //
  // Default: `""`
  withHttpConfig(httpConfig): { httpConfig: httpConfig },
  withHttps(https): { https: https },
  // **Note:** This function merges passed data with existing values
  withHttpsMixin(https): { https+: https },
  withImage(image): { image: image },
  // **Note:** This function merges passed data with existing values
  withImageMixin(image): { image+: image },
  // The [index cache configuration](https://thanos.io/tip/components/store.md/)
  //
  // Default: `""`
  withIndexCacheConfig(indexCacheConfig): { indexCacheConfig: indexCacheConfig },
  // Force target Kubernetes version (using Helm capabilities if not set)
  //
  // Default: `""`
  withKubeVersion(kubeVersion): { kubeVersion: kubeVersion },
  withMetrics(metrics): { metrics: metrics },
  // **Note:** This function merges passed data with existing values
  withMetricsMixin(metrics): { metrics+: metrics },
  withMinio(minio): { minio: minio },
  // **Note:** This function merges passed data with existing values
  withMinioMixin(minio): { minio+: minio },
  // String to partially override common.names.fullname template (will maintain the release name)
  //
  // Default: `""`
  withNameOverride(nameOverride): { nameOverride: nameOverride },
  // The [objstore configuration](https://thanos.io/tip/thanos/storage.md/)
  //
  // Default: `""`
  withObjstoreConfig(objstoreConfig): { objstoreConfig: objstoreConfig },
  withQuery(query): { query: query },
  withQueryFrontend(queryFrontend): { queryFrontend: queryFrontend },
  // **Note:** This function merges passed data with existing values
  withQueryFrontendMixin(queryFrontend): { queryFrontend+: queryFrontend },
  // **Note:** This function merges passed data with existing values
  withQueryMixin(query): { query+: query },
  withReceive(receive): { receive: receive },
  withReceiveDistributor(receiveDistributor): { receiveDistributor: receiveDistributor },
  // **Note:** This function merges passed data with existing values
  withReceiveDistributorMixin(receiveDistributor): { receiveDistributor+: receiveDistributor },
  // **Note:** This function merges passed data with existing values
  withReceiveMixin(receive): { receive+: receive },
  withRuler(ruler): { ruler: ruler },
  // **Note:** This function merges passed data with existing values
  withRulerMixin(ruler): { ruler+: ruler },
  withStoregateway(storegateway): { storegateway: storegateway },
  // **Note:** This function merges passed data with existing values
  withStoregatewayMixin(storegateway): { storegateway+: storegateway },
  withVolumePermissions(volumePermissions): { volumePermissions: volumePermissions },
  // **Note:** This function merges passed data with existing values
  withVolumePermissionsMixin(volumePermissions): { volumePermissions+: volumePermissions },
}
