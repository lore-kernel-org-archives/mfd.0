Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356484;
	b=QHhk68dWVlrBuO7zNctXBPBL/UvvFxTuirtkZDt09Fca0YZghUo4BeOq8i9LtSv7DCkj
	 h2mnfNWrgpWgJF5QfNqPDAe0lp/zRIsgxWASSbdXsS7+op/5Hx2hBQx3qeThZ8whAog+l
	 nIyumxn7ZFUooJcz5lgDmeqKIxZJ8/fZ4ZzIRx2kErXt3KbzJowPuUblc8uVufIlPbSRE
	 0tivcSE/e5arzglezSCZh7G1Lca1swbzlv2QnlT6OTypu9pFHVG5taNQE21ZI617Pcqnj
	 J/pdfgRWort7p1FoEX5XCz0EzoElT/XjkW501b1QUXtxa0HF/wqvrC/5JMx/XObG3pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356484;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=04BA+safPx0DCxF9ZnhfdK0uk+H/tAHxkVJaPBh2wrw=;
	b=l4HdpOBBUJW4mGlIBu8wLmE3leNwpFv+BLaJdNcmN2uMm362UB8FrqxHoH7/3rjiONf4
	 Xp1jXxJb+VS8+JtOn1MvoUFnR7W2UPYEimQrkJTzxYrJbCCAQ2T5MorkU/UdLnczOM6F3
	 noY6opqNcBhqxC/7VycFYwizqtkORqZSfbkiZ75NRB1zL4zS2FBPNOABVptcdfCrGSIil
	 zG0smRQA0LNp1PmDkzqItdNgSbg11fJ+dDBz9qBQwD7160gJFOabx4wPJI3bSpmeSGizX
	 q3VkRgrFmbaXOepU2ZhRqHPbeJtwGifpSdU6YRdTdJ5sZxD6RlYUeOnH97yaRXKZIqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aokWylve;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E54C2606A31D;
	Tue, 15 Dec 2026 17:41:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aokWylve
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF0031F00936;
	Tue, 15 Dec 2026 17:41:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797356483;
	bh=04BA+safPx0DCxF9ZnhfdK0uk+H/tAHxkVJaPBh2wrw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aokWylveV1aPmYDG0SkhFi/LNOxuzOQ4iwYkG4nAs41b208bPZLScwykHO5c2N4ow
	 4W8bIlZfbP9eYvTs3RYQE/hnj0VBZZl3hg73FmU9Mahn6lH8uUzLcO247QHeBGPdhi
	 Gl+32zysnP7DAUFpo7WRXQNo9fQECNrUYfqi9y8joFleIs4SW0FHxD3g+hgLtlHNlu
	 TABRInlFZ8mQ3QYueX5BF0XDNMTXpcohwN4csK57Aaq0PdNroCzJbtpLA8HnsVoWuv
	 B40sCE0PeUSPcjZ0vbIPamBkzqwJYBZP8UDRU1Gm7v7ds+mik2MUCP07+3GyBz9T8H
	 gW52sVbs+iF8g==
Date: Tue, 15 Dec 2026 17:41:19 +0000
From: Lee Jones <lee@kernel.org>
To: Val Packett <val@packett.cool>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
	mfd@lists.linux.dev, devicetree@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: mfd: qcom,tcsr: Add SC8180X compatible
Message-ID: <20261215174119.GC87716@kernel.org>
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

On Mon, 07 Dec 2026, Val Packett wrote:

> Document the qcom,sc8180x-tcsr compatible.
> 
> Signed-off-by: Val Packett <val@packett.cool>
> ---
>  Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml b/Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml
> index e8a681b5e6ad..8a4f0759ff4e 100644
> --- a/Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml
> +++ b/Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml
> @@ -31,6 +31,7 @@ properties:
>            - qcom,sa8775p-tcsr
>            - qcom,sc7180-tcsr
>            - qcom,sc7280-tcsr
> +          - qcom,sc8180x-tcsr
>            - qcom,sc8280xp-tcsr
>            - qcom,sdm630-tcsr
>            - qcom,sdm845-tcsr

I guess we'll take this in the next cycle now.

-- 
Lee Jones
