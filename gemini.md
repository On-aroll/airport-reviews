# Gemini 机场通过性测试与可用节点对照

<div class="official-directory">
<p class="official-entry__label"><strong>官网直达 · 注册 / 登录</strong></p>
<div class="official-featured">
<a class="official-cta" href="https://ikuuu.top/auth/register?code=ZW0T" target="_blank" rel="noopener"><strong>iKuuu VPN 官网 ↗</strong></a>
<a class="official-cta" href="https://getmesl.com/#/register?code=wCKFzQ5N" target="_blank" rel="noopener"><strong>MESL 官网 ↗</strong></a>
<a class="official-cta" href="https://web.marslinkvpn.com/register?share_id=f85cd530-5714-4741-9f63-0f7789b43886" target="_blank" rel="noopener"><strong>MarsLink 火星链 官网 ↗</strong></a>
</div>
<div class="official-more">
<a class="official-shortcut" href="https://ok.riolu.work/register?aff=11C7mKdr" target="_blank" rel="noopener">精灵学院 Riolu.443 官网 ↗</a>
<a class="official-shortcut" href="https://jkljkp0j.feimaogfttt1.sbs/#/?code=fEzv1bw6" target="_blank" rel="noopener">飞猫云 官网 ↗</a>
<a class="official-shortcut" href="https://dash.pqjc.site/register?code=JsklP2Ts&amp;cover=sfw" target="_blank" rel="noopener">赔钱机场 官网 ↗</a>
<a class="official-shortcut" href="https://xn--1-q07a56pdss.com/#/register?code=wKfsFptg" target="_blank" rel="noopener">一元机场 官网 ↗</a>
<a class="official-shortcut" href="https://xn--9kqs1lo79d.com/#/register?code=jG8DfxcU" target="_blank" rel="noopener">吹雪云 官网 ↗</a>
<a class="official-shortcut" href="https://c4-sakuracat.com/register?code=Mcum7KWO" target="_blank" rel="noopener">SakuraCat 官网 ↗</a>
<a class="official-shortcut" href="https://geph.io" target="_blank" rel="noopener">迷雾通 Geph 官网 ↗</a>
<a class="official-shortcut" href="https://sufe.us/register?code=qghwHQEP" target="_blank" rel="noopener">苏菲家宽 官网 ↗</a>
</div>
</div>

**2026-12-09 更新。** 本页覆盖合集里的 18 家服务，重点核对 Google Gemini 网页、账号登录与对话、Google AI Studio 和 Gemini API。想先找有网页通过记录的节点，可从 iKuuu、MESL、精灵学院和魔戒的原始报告入手，再用自己的账号完成对话验证。

## 有 Gemini 网页通过记录的服务

| 服务 | 报告时间 | 在线节点中的 Gemini 网页探测结果 | 可优先复测的样本 | 详评 |
| --- | --- | --- | --- | --- |
| iKuuu VPN | 2026-12-08 17:22 | 37 个在线样本中 21 个标为可用，13 个不支持，3 个检测失败 | 日本、新加坡、美国等通过样本 | [iKuuu Gemini 节点与套餐](airport-reviews/2026-09-学生党机场对比/09-iKuuu-VPN.md) |
| MESL | 2026-12-08 14:59 | 4 个在线样本中 3 个标为可用，1 个不支持 | 日本-01、新加坡-01、香港-01 | [MESL Gemini 与 AI Studio](airport-reviews/2026-09-学生党机场对比/10-MESL.md) |
| 精灵学院 Riolu.443 | 2026-12-03 18:11 | 12 个在线样本中 4 个标为可用，6 个不支持，2 个检测失败 | 新加坡-01/02、美国-01/02 | [精灵学院 Gemini 检测](airport-reviews/2026-09-学生党机场对比/06-其余八家.md) |
| 魔戒 | 2026-12-08 15:30 | 15 个在线样本中 2 个标为可用，8 个不支持，5 个检测失败 | 新加坡-02/03 | [魔戒与其他备选机场](airport-reviews/2026-09-学生党机场对比/06-其余八家.md) |

这些是公开检测平台从海外探针执行的单次记录，节点名称为报告中的脱敏标签。计数按在线订阅条目统计，多个条目可能共用出口。报告的 Gemini“可用”表示网页探测通过，账号登录、完整对话和 API 请求仍需单独验证。原始报告分别见 [iKuuu](https://cejichang.com/r/54170128-5b71-47c4-9b0d-305686bf2715)、[MESL](https://cejichang.com/r/429f021e-26c1-41b2-8ff3-1f728656a3b8)、[精灵学院](https://cejichang.com/r/c7f46d85-bdf7-4ca9-bce1-28c332aabeab)、[魔戒](https://cejichang.com/r/a536a1db-3189-4b1b-ba56-f524477d8996)。

## 18 家服务的 Gemini 测试状态

| 服务 | Gemini 网页 | 登录与完整对话 | AI Studio | Gemini API | 当前应重点检查 |
| --- | --- | --- | --- | --- | --- |
| 飞猫云 | 待测 | 待测 | 待测 | 待测 | 先验证校园网连接，再查具体出口与 Gemini 网页 |
| 赔钱机场 | 旧文有个人可用记录，后续反馈冲突，当前待复测 | 待复测 | 待测 | 待测 | 固定节点与账号，重新记录地区提示和对话结果 |
| 一元机场 | 同名公开样本无通过记录，本篇注册链接待测 | 待测 | 同名样本登录入口可达，身份待核对 | 待测 | 先确认节点与服务身份，再分别测网页和对话 |
| 吹雪云 | 12 月 3 日样本无通过记录，12 个均检测失败 | 待测 | 该次未检测 | 待测 | 复查网络失败、超时与 HTTP 429 后再判断地区 |
| SakuraCat | 12 月 8 日样本无通过记录，1 个不支持、43 个连接失败 | 待测 | 该次未检测 | 待测 | 先复查连接中断，再换同地区节点验证 |
| 精灵学院 Riolu.443 | 12 月 3 日样本有 4 个可用记录 | 待测 | 12 个在线样本登录入口可达 | 待测 | 优先复测报告中的新加坡与美国节点 |
| 红杏云 | 待测 | 待测 | 待测 | 待测 | 试用时完整执行网页、登录和对话流程 |
| 云图 | 待测 | 待测 | 待测 | 待测 | 记录具体地区与节点，核对同一账号的对话 |
| 魔戒 | 12 月 8 日样本有 2 个可用记录 | 待测 | 15 个在线样本登录入口可达 | 待测 | 优先复测报告中的新加坡节点 |
| Runway | 待测 | 待测 | 待测 | 待测 | 在账号实际可用的试用期内分别测三个入口 |
| 可乐云 | 待测 | 待测 | 待测 | 待测 | 核对服务身份及节点，单独测 Gemini |
| 星岛梦 | 待测 | 待测 | 待测 | 待测 | 流量包有效期与 Gemini 使用结果分别记录 |
| 网际快车 | 待测 | 待测 | 待测 | 待测 | 查出口类型后，再验证 Gemini 网页和对话 |
| 迷雾通 Geph | 待测 | 待测 | 待测 | 待测 | 记录客户端出口，验证连接后能否完成 Gemini 对话 |
| 苏菲家宽 | 待测 | 待测 | 待测 | 待测 | 按车队与具体 IP 检查，不把家宽标签当作通过记录 |
| iKuuu VPN | 12 月 8 日样本有 21 个可用记录 | 待测 | 该次未检测 | 待测 | 免费与 VIP、各个地区的节点分别测试 |
| MESL | 12 月 8 日样本有 3 个可用记录 | 待测 | 11 月 14 日样本登录入口可达 | 待测 | 记录实际出口与服务识别地区，再测试对话与 API |
| MarsLink 火星链 | 待测 | 待测 | 待测 | 待测 | 分别检查浏览器和开发工具的代理是否生效 |

吹雪云和 SakuraCat 的最新样本包含较多连接错误，表中的“无通过记录”需要连同失败原因一起阅读。HTTP 429、超时或连接重置归为检测失败，复测后才能确定该节点的地区可用性。原始报告见 [吹雪云](https://cejichang.com/r/7a770f97-997b-4543-a0d1-6bf24817b480)、[SakuraCat](https://cejichang.com/r/edaa191b-a69f-4e98-9018-bec42e4ad681)。

名为“一元机场”的 11 月 26 日公开报告有 18 个在线样本，其中 5 个 Gemini 不支持、13 个网络失败，AI Studio 登录入口可达。其关联评测使用“一元机场”中文域名，本文保留的注册链接为“1元机场”域名，身份关联尚待核对，故只作同名报告参考。[同名原始报告](https://cejichang.com/r/89095f55-50f0-4e46-a256-79c68eaae0d4)

MESL 的 11 月 14 日报告中，50 个在线样本有 24 个被 Gemini 网页探测标为可用，AI Studio 栏显示登录入口可达。12 月 8 日的 4 个在线样本是另一份订阅检测，两次样本规模与节点组合不同，分别保留日期更便于复查。[MESL 11 月原始报告](https://cejichang.com/r/ba13252c-04ae-4961-8548-5b56efda9750)

## Gemini 网页 AI Studio 和 API 各测到哪一步

Google 分别公布 Gemini Web 应用与 Google AI Studio / Gemini API 的可用地区。Gemini 的部分网页功能可以免登录使用，登录后的权限还与账号类型、年龄及机构管理设置有关。选节点时，要把实际出口地区与所用产品的当前要求对照。[Gemini Web 支持地区](https://support.google.com/gemini/answer/13575153?hl=zh-Hans) · [Gemini 账号要求](https://support.google.com/gemini/answer/13278668?hl=zh-Hans) · [AI Studio 与 Gemini API 地区](https://ai.google.dev/gemini-api/docs/available-regions)

| 测试项目 | 通过标准 | 应记录的失败情况 |
| --- | --- | --- |
| Gemini 网页与地区 | `gemini.google.com` 能完成网页加载，探测或界面未出现地区不支持 | 地区提示、HTTP 状态、超时、人机验证 |
| Google 账号登录 | 自己有权限的账号可以进入 Gemini 使用界面 | 年龄、Workspace 管理权限、验证或账号限制 |
| Gemini 实际对话 | 发送简单问题后收到完整回答，刷新后再发一次也能完成 | 响应中断、地区限制、额度限制、模型不可用 |
| AI Studio 入口 | `aistudio.google.com` 页面或登录入口能加载 | 验证、跳转循环、地区提示、网络错误 |
| AI Studio 生成 | 登录后，在选定模型的交互界面收到一次完整结果 | 入口已通但生成失败，另记错误原因 |
| Gemini API | 用自己的有效项目与密钥，对可用模型的生成请求收到成功响应和内容 | HTTP 状态、错误代码、项目权限、额度和网络错误 |

测试时固定一台设备、同一个账号、同一条节点与分流规则。先验证网页，再登录并完成对话，最后检查 AI Studio 和开发调用。API 使用自己的密钥并按项目的计费设置执行，小额请求也应记下模型名和返回状态。[Gemini API 快速开始](https://ai.google.dev/gemini-api/docs/quickstart) · [API 密钥说明](https://ai.google.dev/gemini-api/docs/api-key)

## 可复用的 Gemini 测试记录

| 记录项 | 填写内容 |
| --- | --- |
| 日期与时段 | 当地日期和时间，白天或晚高峰 |
| 网络与客户端 | 城市、运营商、校园网或家宽、客户端与版本 |
| 节点与出口 | 套餐、节点标签、倍率、实际出口地区与 ASN |
| Gemini 网页 | 通过、地区受限、验证或检测失败，并写错误信息 |
| 登录与对话 | 账号类型、能否进入使用界面、两次请求能否完整结束 |
| AI Studio | 分别记入口、登录与一次生成结果 |
| Gemini API | 项目与模型是否有权限、请求状态、是否返回内容，记录中省略密钥 |
| 重测 | 同节点换网络、同地区换节点，白天与 20:00–23:00 分别测 |

本页的网页探测记录保留原报告日期。个人网络与账号完成了后续步骤后，再把对应项目更新为“对话通过”或“API 通过”，这样后来的读者可以按自己真正要用的功能筛选。

[返回机场测评合集](README.md) · [系列总览](airport-reviews/2026-09-学生党机场对比/README.md)
