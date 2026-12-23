# CHANGELOG

<!-- version list -->

## v1.7.0 (2026-12-23)

### Documentation

- Record Kubernetes sandbox worker boundary
  ([#113](https://github.com/trussiumhq/trussium-helm/pull/113),
  [`3fb55fc`](https://github.com/trussiumhq/trussium-helm/commit/3fb55fc3cdad0fa540369198af495a7a93edfc6e))

### Features

- Add secure Kubernetes sandbox worker defaults
  ([#113](https://github.com/trussiumhq/trussium-helm/pull/113),
  [`3fb55fc`](https://github.com/trussiumhq/trussium-helm/commit/3fb55fc3cdad0fa540369198af495a7a93edfc6e))


## v1.6.0 (2026-12-17)

### Documentation

- Clarify chart runtime compatibility ([#109](https://github.com/trussiumhq/trussium-helm/pull/109),
  [`53382a4`](https://github.com/trussiumhq/trussium-helm/commit/53382a4ab8f0d8ef6f5134f334c4a332c34975c3))

### Features

- Persist sandbox fleet approval state
  ([#111](https://github.com/trussiumhq/trussium-helm/pull/111),
  [`44c0f27`](https://github.com/trussiumhq/trussium-helm/commit/44c0f27cfa446cd5fb098cc4e7780118a6c8690e))


## v1.5.1 (2026-12-16)

### Bug Fixes

- Improve chart Kubernetes portability
  ([#107](https://github.com/trussiumhq/trussium-helm/pull/107),
  [`2980921`](https://github.com/trussiumhq/trussium-helm/commit/29809213548ec4f8193b92e40e59e989d86234eb))

### Testing

- Align HPA smoke check with resource metric
  ([#107](https://github.com/trussiumhq/trussium-helm/pull/107),
  [`2980921`](https://github.com/trussiumhq/trussium-helm/commit/29809213548ec4f8193b92e40e59e989d86234eb))


## v1.5.0 (2026-12-15)

### Documentation

- Clarify optional accelerator serving requirements
  ([#105](https://github.com/trussiumhq/trussium-helm/pull/105),
  [`23e8ef5`](https://github.com/trussiumhq/trussium-helm/commit/23e8ef5963d28e4277ca10b4d62a17f746966845))

- Clarify self-hosted serving integration boundary
  ([#105](https://github.com/trussiumhq/trussium-helm/pull/105),
  [`23e8ef5`](https://github.com/trussiumhq/trussium-helm/commit/23e8ef5963d28e4277ca10b4d62a17f746966845))

### Features

- **chart**: Configure external model serving endpoint
  ([#105](https://github.com/trussiumhq/trussium-helm/pull/105),
  [`23e8ef5`](https://github.com/trussiumhq/trussium-helm/commit/23e8ef5963d28e4277ca10b4d62a17f746966845))

### Testing

- **chart**: Validate external model serving endpoint
  ([#105](https://github.com/trussiumhq/trussium-helm/pull/105),
  [`23e8ef5`](https://github.com/trussiumhq/trussium-helm/commit/23e8ef5963d28e4277ca10b4d62a17f746966845))


## v1.4.0 (2026-12-02)

### Features

- **chart**: Add optional mcpSandbox Deployment, Service, and NetworkPolicy
  ([#103](https://github.com/trussiumhq/trussium-helm/pull/103),
  [`c41b04a`](https://github.com/trussiumhq/trussium-helm/commit/c41b04aede48eb3e1502a1e6ef2d0d2192fe0bff))


## v1.3.3 (2026-12-02)

### Bug Fixes

- **ci**: Skip automated PR creation when PAT is unset
  ([#101](https://github.com/trussiumhq/trussium-helm/pull/101),
  [`d9cdb5f`](https://github.com/trussiumhq/trussium-helm/commit/d9cdb5fea8c530fdea4a9b9d0dc47fd2fc63132c))

### Chores

- **deps**: Bump certifi from 2026.7.22 to 2026.10.19
  ([#97](https://github.com/trussiumhq/trussium-helm/pull/97),
  [`b9642ee`](https://github.com/trussiumhq/trussium-helm/commit/b9642ee404acd54accdcc41f37c50ee47c32e89a))

- **deps**: Bump gitpython from 3.1.59 to 3.2.1
  ([#95](https://github.com/trussiumhq/trussium-helm/pull/95),
  [`3117e21`](https://github.com/trussiumhq/trussium-helm/commit/3117e2174c34bd0c6d38169b4d2a2153076a0b55))

- **deps**: Bump mikefarah/yq from 4.53.6 to 4.54.1
  ([#94](https://github.com/trussiumhq/trussium-helm/pull/94),
  [`0478778`](https://github.com/trussiumhq/trussium-helm/commit/0478778b14a06c8371705fbd719579bbfc884e18))

- **deps**: Bump mikefarah/yq from 4.54.1 to 4.54.3
  ([#99](https://github.com/trussiumhq/trussium-helm/pull/99),
  [`8f860dd`](https://github.com/trussiumhq/trussium-helm/commit/8f860dde186557bdb63a9f8b0cd62c2573cf9c42))

- **deps**: Bump urllib3 from 2.7.0 to 2.8.0
  ([#96](https://github.com/trussiumhq/trussium-helm/pull/96),
  [`64c114e`](https://github.com/trussiumhq/trussium-helm/commit/64c114e31066295c2c08f83db786c9b80177102a))


## v1.3.2 (2026-10-05)

### Bug Fixes

- Document compatibility proposal permissions
  ([#93](https://github.com/trussiumhq/trussium-helm/pull/93),
  [`4e5ebb2`](https://github.com/trussiumhq/trussium-helm/commit/4e5ebb2f6ef1e02637562a613c6686f3f0803109))


## v1.3.1 (2026-09-17)

### Bug Fixes

- **compat**: Target runtime 1.27.0
  ([`afcade3`](https://github.com/trussiumhq/trussium-helm/commit/afcade3c346ec4fe43dda1d0831df32f56709b07))

### Documentation

- Fix generated license links ([#89](https://github.com/trussiumhq/trussium-helm/pull/89),
  [`2e13ca2`](https://github.com/trussiumhq/trussium-helm/commit/2e13ca2045c98471d4005b5900eeaf4b58f4b9d4))

- Refresh release references and roadmap
  ([#87](https://github.com/trussiumhq/trussium-helm/pull/87),
  [`272dc70`](https://github.com/trussiumhq/trussium-helm/commit/272dc70b59d2244a1fbe07c331644a38f87c8340))


## v1.3.0 (2026-09-02)

### Documentation

- Mark chart 1.2 release as published ([#85](https://github.com/trussiumhq/trussium-helm/pull/85),
  [`6cf4b6f`](https://github.com/trussiumhq/trussium-helm/commit/6cf4b6fd1fbd348137aac21b70771c89adbe9067))

### Features

- Align chart with runtime v1.22.0 ([#85](https://github.com/trussiumhq/trussium-helm/pull/85),
  [`6cf4b6f`](https://github.com/trussiumhq/trussium-helm/commit/6cf4b6fd1fbd348137aac21b70771c89adbe9067))


## v1.2.0 (2026-09-02)

### Features

- Align chart with runtime v1.22.0 ([#83](https://github.com/trussiumhq/trussium-helm/pull/83),
  [`1e510b2`](https://github.com/trussiumhq/trussium-helm/commit/1e510b2cf2a9db2c9bc4009d61fc8e184455b6a1))


## v1.1.0 (2026-09-01)

### Chores

- **deps**: Bump mikefarah/yq from 4.45.1 to 4.53.6
  ([#80](https://github.com/trussiumhq/trussium-helm/pull/80),
  [`935c7ed`](https://github.com/trussiumhq/trussium-helm/commit/935c7ed10bd3102e97e71089ae1879644eb04a62))

- **deps**: Bump peter-evans/create-pull-request from 7 to 8
  ([#79](https://github.com/trussiumhq/trussium-helm/pull/79),
  [`136a572`](https://github.com/trussiumhq/trussium-helm/commit/136a57238a92798400f8b0a278be6ad650830172))

### Features

- Align chart with runtime v1.17.0
  ([`c931f07`](https://github.com/trussiumhq/trussium-helm/commit/c931f079ed045fbc82dcf8b45567f20d8299996b))


## v1.0.0 (2026-08-31)

### Chores

- Align chart runtime compatibility
  ([`7e83514`](https://github.com/trussiumhq/trussium-helm/commit/7e83514946e4a7bff115d3167f53673f1cf8c459))

- Align chart with runtime 0.98.1
  ([`ce91f0e`](https://github.com/trussiumhq/trussium-helm/commit/ce91f0e0978873f1f00205b1658b55f57f3e03a1))

- Enable reviewed major releases
  ([`4368821`](https://github.com/trussiumhq/trussium-helm/commit/436882154a95b7662ed6abbe13022a09534ac06c))

### Documentation

- Mark platform integrations milestone complete
  ([`7d3d08b`](https://github.com/trussiumhq/trussium-helm/commit/7d3d08bcb815e7358b2767dc8af3b5511e0eb4dc))

### Features

- Declare stable 1.0.0 Helm chart contract
  ([`e5cb15b`](https://github.com/trussiumhq/trussium-helm/commit/e5cb15b5991c7c5eb1df1f71980743fe3ed514b4))


## v0.10.0 (2026-08-27)

### Features

- Add opt-in Ingress support
  ([`9231f50`](https://github.com/trussiumhq/trussium-helm/commit/9231f50303f717c9f327b64c746ae3192c1fe508))


## v0.9.0 (2026-08-27)

### Features

- Add opt-in NetworkPolicy support
  ([`c72ac90`](https://github.com/trussiumhq/trussium-helm/commit/c72ac90b90ebde2f4521d4232a0c747283d4872c))


## v0.8.0 (2026-08-27)

### Continuous Integration

- Validate supported Kubernetes versions
  ([`9d25b5d`](https://github.com/trussiumhq/trussium-helm/commit/9d25b5dac4def886cbc865fc761443f8348b7a8a))

### Documentation

- Add release recovery runbooks
  ([`90b350a`](https://github.com/trussiumhq/trussium-helm/commit/90b350ac808035993c2acaeb4800a58d8a02357b))

- Evaluate Ingress ownership contract
  ([`eefe676`](https://github.com/trussiumhq/trussium-helm/commit/eefe676a678c0c80d834e5df4e734c4433210a42))

- Evaluate NetworkPolicy ownership contract
  ([`d86feee`](https://github.com/trussiumhq/trussium-helm/commit/d86feeed240409fc6a04afdc080ab5f9f2e75b94))

- Evaluate ServiceMonitor ownership contract
  ([`2e911a3`](https://github.com/trussiumhq/trussium-helm/commit/2e911a3e900c8cd1a85c19e54617757eb636e1f4))

- Reconcile integration ownership policy
  ([`7cfcbe7`](https://github.com/trussiumhq/trussium-helm/commit/7cfcbe74a7b0d6ad0bfd1bd9a4211eea12bee579))

### Features

- Add opt-in ServiceMonitor support
  ([`3bedc87`](https://github.com/trussiumhq/trussium-helm/commit/3bedc87fbde572fc3555c889c8ed89304fa1a633))


## v0.7.0 (2026-08-27)

### Documentation

- Publish chart runtime compatibility matrix
  ([`e45469c`](https://github.com/trussiumhq/trussium-helm/commit/e45469c0f6bc330c958b5887ce6a780f69f5552d))

### Features

- Automate runtime compatibility proposals
  ([`30fb8d6`](https://github.com/trussiumhq/trussium-helm/commit/30fb8d68f8b6bfa084ae5e00701d0d721091f78c))


## v0.6.0 (2026-08-27)

### Chores

- Replace Python chart tests with Helm validation
  ([`d70e49f`](https://github.com/trussiumhq/trussium-helm/commit/d70e49f10b340d8858b6985dba42f2d8e5ff5b84))

### Documentation

- Add project logo
  ([`4513d6e`](https://github.com/trussiumhq/trussium-helm/commit/4513d6e5c5f42b9aef407007d39935bc8cd23fbc))

- Add project maintainers
  ([`26ceef0`](https://github.com/trussiumhq/trussium-helm/commit/26ceef0f81da30542295d46b6d6bd4e7c3640680))

### Features

- Update default runtime compatibility to v0.67.0
  ([#44](https://github.com/trussiumhq/trussium-helm/pull/44),
  [`c09cb1a`](https://github.com/trussiumhq/trussium-helm/commit/c09cb1a485fa71fab4fa13e046077f806855782c))


## v0.5.0 (2026-08-20)

### Chores

- **deps**: Bump actions/checkout from 4 to 7
  ([`9bdd5c6`](https://github.com/trussiumhq/trussium-helm/commit/9bdd5c618f0cabd29124830330eb3f7d11b84cb2))

- **deps**: Bump actions/setup-python from 5 to 7
  ([`7c55c7f`](https://github.com/trussiumhq/trussium-helm/commit/7c55c7f07949cf992ba43fcea3fa08ab77375d50))

- **deps**: Bump astral-sh/setup-uv from 5 to 7
  ([`2093c29`](https://github.com/trussiumhq/trussium-helm/commit/2093c29978d00d219c20b74482cb97df5821d7db))

- **deps**: Bump azure/setup-helm from 4 to 5
  ([`8f99adb`](https://github.com/trussiumhq/trussium-helm/commit/8f99adba08b00e6a372d1e849e13a21cde782822))

### Features

- **runtime**: Support capability availability v0.41.0
  ([`aa294d1`](https://github.com/trussiumhq/trussium-helm/commit/aa294d13ff366a7dfeefd6016cdbef9511d0b4dd))


## v0.4.9 (2026-08-18)

### Bug Fixes

- Update runtime v0.40 compatibility
  ([`a3413fc`](https://github.com/trussiumhq/trussium-helm/commit/a3413fc883a169bd247a36c9395716b9f4a45241))


## v0.4.8 (2026-08-18)

### Bug Fixes

- Update runtime v0.39 compatibility
  ([`bc7ee8f`](https://github.com/trussiumhq/trussium-helm/commit/bc7ee8f0b78ede89848196b9ba78badc557fc3dc))


## v0.4.7 (2026-08-18)

### Bug Fixes

- Update runtime v0.38 compatibility
  ([`2ed41ff`](https://github.com/trussiumhq/trussium-helm/commit/2ed41ffdc2a1aebe267c87f6ebf97ae9e19c4991))


## v0.4.6 (2026-08-18)

### Bug Fixes

- Update runtime v0.37 compatibility
  ([`36b86b4`](https://github.com/trussiumhq/trussium-helm/commit/36b86b417e586a5363070a0ea096c73ad09bc0c1))


## v0.4.5 (2026-08-18)

### Bug Fixes

- Update runtime v0.36 compatibility
  ([`6a4266c`](https://github.com/trussiumhq/trussium-helm/commit/6a4266cac59b1c3cb75ff9659f72c2d93e82587b))


## v0.4.4 (2026-08-18)

### Bug Fixes

- Update runtime v0.35 compatibility
  ([`7a8ce15`](https://github.com/trussiumhq/trussium-helm/commit/7a8ce15da0abd42714f6bd1f267e54d9cc33f85c))


## v0.4.3 (2026-08-18)

### Bug Fixes

- Update runtime v0.34 compatibility
  ([`d88fbc7`](https://github.com/trussiumhq/trussium-helm/commit/d88fbc75d4ab7fe1865939d3801c2ed07ec49ec4))


## v0.4.2 (2026-08-18)

### Bug Fixes

- Update runtime v0.33 compatibility
  ([`bf4ef3f`](https://github.com/trussiumhq/trussium-helm/commit/bf4ef3f3ec840f58874b3ca08fdfded60e536422))


## v0.4.1 (2026-08-18)

### Bug Fixes

- Update runtime v0.32 compatibility
  ([`06c09e4`](https://github.com/trussiumhq/trussium-helm/commit/06c09e4c1e201bbdba2700a9c96b8f84dba2a653))


## v0.4.0 (2026-08-12)

### Features

- Add dependency readiness configuration
  ([`bf25906`](https://github.com/trussiumhq/trussium-helm/commit/bf25906cd1210665effb3f10a396d1f8028f75c8))


## v0.3.4 (2026-08-12)

### Bug Fixes

- Update runtime v0.30 compatibility
  ([`7867436`](https://github.com/trussiumhq/trussium-helm/commit/7867436d376d4a108e2831b94971a4b5c3759247))


## v0.3.3 (2026-08-12)

### Bug Fixes

- Update runtime v0.29 compatibility
  ([`e85d827`](https://github.com/trussiumhq/trussium-helm/commit/e85d8270a1f0eda0b1ee10d220f91a8449edf388))


## v0.3.2 (2026-08-12)

### Bug Fixes

- Update runtime v0.28 compatibility
  ([`dc088a2`](https://github.com/trussiumhq/trussium-helm/commit/dc088a2f6577f0a87508acfd03ab9607b445ca40))


## v0.3.1 (2026-08-12)

### Bug Fixes

- Update runtime v0.27 compatibility
  ([`4fc0b34`](https://github.com/trussiumhq/trussium-helm/commit/4fc0b3479ac9c7ba8e642c7fa6b25e2e2589fa0b))


## v0.3.0 (2026-08-11)

### Features

- Add runtime v0.26 OpenTelemetry configuration
  ([`6622f2a`](https://github.com/trussiumhq/trussium-helm/commit/6622f2a60dc76fa52b3224b6759ad6a7064e7c9d))


## v0.2.0 (2026-08-11)

### Features

- Add runtime v0.25 autoscaling support
  ([`919873a`](https://github.com/trussiumhq/trussium-helm/commit/919873a83527add9ec9135075756d43dab5d379e))


## v0.1.0 (2026-08-11)

- Initial Release
