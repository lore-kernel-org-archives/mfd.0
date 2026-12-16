Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451574;
	b=FuYpT7gKSh9RP4KZ0LJNDQcE6WDzbTZLdLwzfcRpWM6GvDwvp5BJDaQqiDD9lzjHyool
	 yodT0V8ttXJTyRC4j85BmCk/I0UrTi0vHIBuzcyUGZ4/Qyca+aNUw1TeoFTmrzPNb6Fk9
	 mey9CZKXsAeCfBkwoCDDFT4dQ5MdexSTSk3Ps6hy0JBXgC8wUvhje50tJGyY/EarWCrki
	 9EslAsIvEFAZb4MgoI1HTwgXrw5yAHaJk5XzDgYbVFbJBPBFlnN9gCBfRncE2ueCN6X4t
	 H0RJNrADUwbtrTR1LYWE9JpZDgz+cvPQMj8KZTb3k16Qs2oT/mww8s3vmnnvZTUjSEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451574;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=L2YemNvCvyWgA7eglEVsGzvl612JI7Q8rW6ru7fJiR4=;
	b=VBrhr+tLFtDLbL+5BgqLmLk+ZFp/8NRTQwYkkU8Q6lcy7hLtSZyob0KB8Y3nffIhG1Ri
	 gyeIT+RL00S/cO4i6Q5e0wkbmrlqUemK424EPy6UR3mM55FW/2PmgJJ9SZxAziPZjE476
	 jjdMnjhcFvAoV+jnByF/ssll8CNYEv4IJ++1qbgkIayKLSNevERE1/yx/05LiIMsu2+5P
	 cdvgKKOUdErL4n/seim6G/KsQDM7BFZq6cPNPRyjApq1BGTaadSkw8qxAzjoPnLjqihQN
	 eRfGWUfEp5+7khvHXmcUEKULpr4sykBjC7gJHFqfeLCGI4A0+RUV6TSXsdOzdC6UC0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R6gVyMhd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32FE0606A680;
	Wed, 16 Dec 2026 20:06:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R6gVyMhd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E01E1F0156B;
	Wed, 16 Dec 2026 20:06:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451573;
	bh=L2YemNvCvyWgA7eglEVsGzvl612JI7Q8rW6ru7fJiR4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=R6gVyMhdWWZARC1zBfPQ1tExmyBKU4rZ7oImQF5xAbrH2hToFlHddOuE0Wvs/ET8G
	 cSSZQwxBn8YplvxTGsUi9JcwdvA0wumKg2TkuRG1mWbN4MxYvM7O5R5SLzTRhXUG5T
	 Gx8u7udvXmzvCRfcdtR2zDKUbW3x5vxUkX3keHiZUOHSoiJg+tT8EwYc9nxpgkD4Oo
	 4nulXyTho8gvbRkmyLYBqbJNH+NA9uaFT4HVGWg2Z3/rydAvsH4oHQ+aD801cZy3CC
	 u/ELconopYyCWkANhoHj2dL3OpJ0nuko+SzanYVc8aAYP7bGlQWhbM2Gm0DKvFbtac
	 u1wbqfn0gCCpA==
Date: Wed, 16 Dec 2026 14:06:12 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Val Packett <val@packett.cool>
Cc: Abel Vesa <abelvesa@kernel.org>, Lee Jones <lee@kernel.org>,
	devicetree@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, mfd@lists.linux.dev
Subject: Re: [PATCH 1/2] dt-bindings: mfd: qcom,tcsr: Add SC8180X compatible
Message-ID: <179745157159.3830664.15549222597022557367.robh@kernel.org>
References: <20261207085040.152124-1-val@packett.cool>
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
In-Reply-To: <20261207085040.152124-1-val@packett.cool>


On Mon, 07 Dec 2026 05:50:36 -0300, Val Packett wrote:
> Document the qcom,sc8180x-tcsr compatible.
> 
> Signed-off-by: Val Packett <val@packett.cool>
> ---
>  Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

