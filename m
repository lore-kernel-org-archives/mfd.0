Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797245319;
	b=lfaEy5c0q+YVNDah3TBLP5qAaHV1mMrArqQaeXFCuGB2ImJzanOhOhSyrISX9qntF4ih
	 A+c27iS3N+8qLSiqgYapbPUPU8uiJRfVlN9oVC+s+NYfE9EqNjKKwkCAZELG2WMeKdvQI
	 7FfkZKAAyh9tTMtE/PK0ePMo5STQw+XYE5UojRnJJKuZMLgvcEZ7z/EENKFNH6Im+G7tX
	 8lQKxwwy4tUqxH+t7qRQQX9tvypo0O0mcWOVdToQpGS7xg3sLT5CuHgNB+Pt2xkeQfCtt
	 C8m8+KoYraLnLvXXnkRyDgstPq7JZTtdu3R4wGzPtAD0O60meC6e2MYS/rHk5hflPxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245319;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=vGMAverr+LC+l4J28Nfu2c/ofN5euJ1BgCjhRb9aF1Q=;
	b=OYzWeN1Nf5WOtKdhUx4JPZrWoARYDO6VjW60MY/ulSZCBaEjPl8tfzVfQof4fUSqVCe2
	 Zuma5+1gg01gQc4o1X8TMZZqBkPtotUAFamkMvdDfzZYhQcf2TB4XgyrfOGCLljsr8l4N
	 iYzAiQv95h8qDu7hBEWlGHo+hdzvW5uyIwuypLz2RsqRagOySTB+VbweDyaCUcEHm8JVc
	 SNYRjToDUZWrslqRkLPvNqHg6pu2IqWXb+6JvpEOxo/CjyQq6rfAQDhlhUN+qGi8Ohtqj
	 GvgAPYdZMVs3k7W7nLO7ycJWEVdzRJDxRAI3l8rA9L19EYDo0UCAKg3cO708fswqamQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=cfrgTZTY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.16
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013016.outbound.protection.outlook.com [52.101.72.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC45E606A338
	for <mfd@lists.linux.dev>; Mon, 14 Dec 2026 10:48:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC45E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=cfrgTZTY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DEylUSkdpddCgBxYSxXPJpbU0AN+M0/0HX35Tbwi7nf1/RFqqLStPd9qLxaAqs3tFIUejUsibRaoz8QPPWjV83rdTZCDw7tszLkXcDdRZCsM9sG8rDUBFqV2HsUi6xmogJM1AhaCddUVkYv6EPduI+Gpw5FxX1PWFMu+f1wjuqwHLsXCvLZx1n/3UDX77Ngr24sEi7i+WWWxxmAR2gOxD3ak/EGpmPgMO0SQp2kqrQ1NtX63RjhbuiSDNVl+KyAZ53wCSTvAs4tM8EtZPWpC4z/L2RNOQMpw/q0i2dZW7WABijWphzrvOp28+QLBUf5OT3NCfQlXuP6A4SaVO6baZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vGMAverr+LC+l4J28Nfu2c/ofN5euJ1BgCjhRb9aF1Q=;
 b=i6drxkMlK61teFZpf7Jf7Uk1eftmSBfb8g2+Clec6UH4+0/gY7CY4QELHMiuiAa0rLpcUG11l8yBh5DO23BWQOa9lXaa4VVUdeLtk58shhIj6XAZyftvwLvWSlGmNh+QVphoJ8Y7CyhPukg/DtYOtQpiaE62QlAPjVXQ5H/lhmZPz2KN/QWItYaobO364GiElYlAyFmw+kpxnL6irSRgD9EKRnWVcUYg8+ukO2PjZ5fnjxMwK+qe2PBcX0kr1qqhfCmJ5/Cu1GsS5U9o6YShutpARzKhdN/zHy0l4Re6H+6RS/r40pAhyuVtCINwmqBrKAA4iRxiBWmJ045uTCTYAA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=teslabs.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vGMAverr+LC+l4J28Nfu2c/ofN5euJ1BgCjhRb9aF1Q=;
 b=cfrgTZTYgzG+++SJ7tjWCV337+6OikdOGny4BzG7FuO+KOsLY9q1j2AZFGLMzTY1KWRAdthWVWZU5MD5enPBLEACCUdOgKc8WQam5qbAtYhUr8WNsMnWEYSZ/S0M5xYPNMokdmQRIYkkXYtcIPfCkLHcYCj2+Sqs3V/GCG4FSdWcTFl8ojj07Ct4pfN/dLOqfJ+FYLXwVZJC8A4t6RYbxVL9jWOKEkRB4vANP138H2XlFsDs+mBYMKtQMevDoToj4VMqznchlYA2in9PoxWJTji1bX6Ms8061kzL++LAFBEBG7FZ0D8jui4b66Gp2o5cQEUJ4qR02Sjurxpqr7T2Gg==
Received: from FR4P281CA0183.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10:ca::6) by
 DU0PR10MB6225.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:3ec::8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.2; Mon, 14 Dec 2026 10:48:20 +0000
Received: from MI3PEPF0000849B.eurprd03.prod.outlook.com
 (2603:10a6:d10:ca:cafe::7b) by FR4P281CA0183.outlook.office365.com
 (2603:10a6:d10:ca::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Mon, 14
 Dec 2026 10:48:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MI3PEPF0000849B.mail.protection.outlook.com (10.167.240.186) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 10:48:19 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 11:49:37 +0100
Received: from [10.48.86.251] (10.48.86.251) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 11:48:13 +0100
Message-ID: <7e7c06e3-3d3d-4e5d-88be-9b2c339e640e@foss.st.com>
Date: Mon, 14 Dec 2026 11:48:12 +0100
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] dt-bindings: mfd: st,stm32-lptimer: add resets
To: Gerard Marull-Paretas <gerard@teslabs.com>, Lee Jones <lee@kernel.org>
CC: Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>, <mfd@lists.linux.dev>,
	<devicetree@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
References: <20261125132225.90891-1-gerard@teslabs.com>
Content-Language: en-US
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
In-Reply-To: <20261125132225.90891-1-gerard@teslabs.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF0000849B:EE_|DU0PR10MB6225:EE_
X-MS-Office365-Filtering-Correlation-Id: 22497d4b-d19c-4212-19cb-08df59cfc48d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|82310400026|36860700016|1800799024|23010399003|56012099006|11063799006|22082099003|18002099003|261021121427099003|261102123227099003|261026121527099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	nz2dWfAvlJaCiPWZbMXYCqzxyqhSW7THyDwceE36mYWXM412Di8F5+9io3m82ysuXOGk3LNMej8KuGUuDlL2osjCtMuCBq3DyLAMQ6l0ZIKK/NlZCGsmZ1Whp9xYWVBaqIHCmqO5yInGsfCQ6hDFUGyOy4FrqT3j042QnufXvfPK49in2truslGdtw2bw+taHrrHMgsEl0o16KnAiDGmWlZ1hWyb5IwHhq4PZau349IX0hhOsh5RRWY8sB08r3ASQmYzgKm3DbwiAnYSVP6nXFnpNl9XHNtYtIVq+YB8o6XYVIYDApkMI8vl/cfbA2OLVoZLeofuu4VhBwnddKtKdmjtHRhvR7Naj4JpmT/Ffo7d0T+VNrXzZXCDShWSwAQJBFynJNc6UcQeDKZkmUNU3yoWRgGdstAlFkt2/Po0cuolxSHX7xIR0LLZYOYqSnii09Y8kWn7nrgOc8UUZIIueoX7p2xQnIAlRA/JvgvJu3aectleqr0Zz4McYPKtCeMYwyvBTCaW7ok5jGIXcfa65Q8dc6oXP4UNL107sszD1o/E3dzosZthr7tdleGuDzfyxXpyRTXmiGuzln8Ep1QBZyPanJCjln5OB8H4VigjLtywD5vrh+acsEqCvuY/UXOPnaOg0kcHSSA1nyZVJB0rmzCA3m/Z+soCZPnZpmA+BNXzQOPsMMOkewGbS5hLL6tgpHfU/GpD0jySGqvBx/Zyyg==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(56012099006)(11063799006)(22082099003)(18002099003)(261021121427099003)(261102123227099003)(261026121527099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	88K0yOaQOfy59RQMKgIFzvD3+dXfrBU8p3A0d7ZHJhICSfK+7pdiF2ajr4sRZybruiz/yhd+xATdUUqkfW41eoZ3NQLSn8bNyQTTHNqnwMrX93W2kH/fQgFDyFd5HU1mdZaca/+mxZMV/DejIwCHywzPAkuQsGRAh0mTFZAywvOgkq83SRHkDFnl3a09d80PD2LqrvnfY9NdP2ffiAE6wFvikZFxDDxowIHF8vYi7ZzS+6akRa3ijMiCNa2vpqgDiDYIc155XenTJ+RK5009gOihECHRTQyH7CXGJ/4pGX+g941rNrAVqtlhdHaZJjPwxoo+V94gx0Sv2zUe409ghF39m9pLt+gpXTkBbtO6Z6A62yIzobsB8iw1ueWHYq32p2otfr58kM2bImkn+WS6ldxXo0lm+A0fEHISce+jUH3SGHJBNuhZp0CI+QcoxP/d
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 10:48:19.9864
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 22497d4b-d19c-4212-19cb-08df59cfc48d
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF0000849B.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB6225

On 11/25/26 14:22, Gerard Marull-Paretas wrote:
> The RCC has a reset line per LPTIM. The STM32H7 errata (ES0445, 2.17.1)
> advise resetting an LPTIM through the RCC rather than clearing its
> ENABLE bit, which may leave its interrupt stuck and keep the device out
> of Stop. Allow a reset.
> 
> PebbleOS, whose STM32H747 port uses an LPTIM of each core as its system
> timer, describes and uses these resets.
> 
> Signed-off-by: Gerard Marull-Paretas <gerard@teslabs.com>
> ---
>  Documentation/devicetree/bindings/mfd/st,stm32-lptimer.yaml | 3 +++
>  1 file changed, 3 insertions(+)

Hi Gerard,

Acked-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>

Thanks,
Fabrice

> 
> diff --git a/Documentation/devicetree/bindings/mfd/st,stm32-lptimer.yaml b/Documentation/devicetree/bindings/mfd/st,stm32-lptimer.yaml
> index 4eabafb8079d..412060d3f167 100644
> --- a/Documentation/devicetree/bindings/mfd/st,stm32-lptimer.yaml
> +++ b/Documentation/devicetree/bindings/mfd/st,stm32-lptimer.yaml
> @@ -41,6 +41,9 @@ properties:
>    interrupts:
>      maxItems: 1
>  
> +  resets:
> +    maxItems: 1
> +
>    "#address-cells":
>      const: 1
>  

