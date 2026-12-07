Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661995;
	b=1SMdRfhc+MKbVM9Jlw0jY8eCBDs2D/4JlhoWInSJ3+fRA5l3D1cfICcOp2xqIwy4/Ltv
	 UENTJHM7Z+KTgdfRci1sHEPxDCqmqD584E1AvLqWVtgmowC3w0r7DIgeJm/M3sHH2bEHn
	 RZmifDRX1oCRm+qmSM8+VcDa5euIrUtl81Y76WrWGyXe0heqpd95KRRckyM40cO+s+GFF
	 HmvpndeOQNJLqPMb1txQe2VrZLqMqJ/r5LQMeGw4DvSwqcrtT7GM86kVurAFa1xQ3fZ6p
	 HXTQPh8finDpxnRjXfI8wo3JqOiSsG6WOXohHfn3rA51+MpsAT7rYIqPx6K/+N9GLJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661995;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dimnSUTxikiJJwM5XzGfsqX+FPHJr2FW/t3PgMaFvcs=;
	b=jL0PWCnrIE8qoN51yVx/DYDgbWfvZDA6oBMxtOXHkT12eA++CDM9sGyWq+q1nWs6bUEo
	 R+hD/WUfZbZjrkt3CssItkkqzXMdiGYhaIGa+yulweRTfpyQNospSQpaAaEsJjV/sW2PB
	 OOcnNtk7Rmukvwb7ukdm7iG87YV1uncDt8P2ukTSb9jrzi7sx2eKWCgRAPD+wuk4nVvUt
	 H/XUDHZGu6dxJPDdZABsvclokZrp1i2QLSRQA6TDgm2Wjfm8nae3FVaJBCUyT+cqGosxH
	 YYrvy/75R1z4Zk8tZJiEKoWiqXZGt7Zk6kpIvSgpxIkHR4cLIhlsiwCgeHZJr7fGzgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XtIBl0YZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C5C3606A321;
	Mon,  7 Dec 2026 16:46:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XtIBl0YZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AECDC1F00A07;
	Mon,  7 Dec 2026 16:46:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661995;
	bh=dimnSUTxikiJJwM5XzGfsqX+FPHJr2FW/t3PgMaFvcs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XtIBl0YZctAfmVciRYWifQAEK7F/zVghCU/oh93EW40DS4GhdDum/lwLlsOaTgRIt
	 Bgdjnd6M8TRWb6PQWdC2VD2+Wcw7ZInE1eDPOkRNiFIsIDG0DDYm6NWKA5AhJ1sbvk
	 hxg18+QQGEPBLZZwWED7yGkBbtefE1uqANBU7x+SLiHXOB5up3csKVEMINMA6KWbjL
	 ubCcPkI/QIv1xzMiT6LpanNYMHpwig5jG9L1sTv6mwZAvMXki8BYgEoc8jD5XLRoK7
	 gKw7BYvYxNExl3+SQnwumRtmY09wHjcRip3bYpT7KJQLekVkFt+kEco/NvUaGI6+g7
	 Jq1MTXC1IbIjA==
Date: Mon, 7 Dec 2026 10:46:32 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Gerard Marull-Paretas <gerard@teslabs.com>
Cc: Lee Jones <lee@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Fabrice Gasnier <fabrice.gasnier@foss.st.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	mfd@lists.linux.dev
Subject: Re: [PATCH] dt-bindings: mfd: st,stm32-lptimer: add resets
Message-ID: <179666199218.981677.8047372027167196493.robh@kernel.org>
References: <20261125132225.90891-1-gerard@teslabs.com>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125132225.90891-1-gerard@teslabs.com>


On Wed, 25 Nov 2026 14:22:25 +0100, Gerard Marull-Paretas wrote:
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
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

