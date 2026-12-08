Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762956;
	b=eXRh97byh8kAW2oxi2zbUMvwCgFf6PNPovZCs7/BS4rpBME4WQfVi6qz19nQCkFA9e4q
	 t/txbtY3R0a3CXlR7qPbk5xAFE2Q9Q8re8MeS5c72KLR68TavOTz/w1UN37EbprGWx8Bc
	 vEwIxk5kaxpo5SN3tTi6RhyNVXS53j5XGtHKduc2mOwjiq4JXVmjVhhc8ZU2/mYviVxIM
	 wFSgJiwfrXkNIjtRgeOSCOsY7yyxZJi/tHuZIXAUg3QhW7/ReSPgNR0pxF8BuH46ilh+D
	 agabmpUi0HmuMCXy0yS5M3xNXMVX1M5h4UV4mqvk9DpcyGzAk/IU7eojaavnbDUwEng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762956;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=yt1bk5y52B4DxOcSVqylDbQvjQtHnbfZfhEC6DdsVoY=;
	b=2BsSpVg19QJLJm3F8cJzqsR2adx481SVglaRvHQHX4oCmXE7jY/0d0xD/uQdgewpuFSy
	 y2+DCOMHG5d5kCEbvJoE2sS7SnaODQlg1rQb3cQfYwdlFaD++WgiyZfR8DG3C51gsuXas
	 3KElaY/qr6SJsif/QS+PK7PjRviVkk8lC5eorOPTOlceP/pEmMcteTcV/QF5jUCHmYJWo
	 lnePfUJuWqYaHvjfZ8FTk0fiPIzqi9Oa+q1vzxDLxhln9h5O46BjsNBh9c2GgPIrHybw1
	 q473u4tlxolmMofya0Jj5Vb0dYZYc8u5+MGrqzgqlo38IeJeGoT64L4EQmt65WYn0pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L+Lo7tlv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3C87606A334;
	Tue,  8 Dec 2026 20:49:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L+Lo7tlv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 585AE1F0092B;
	Tue,  8 Dec 2026 20:49:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796762956;
	bh=yt1bk5y52B4DxOcSVqylDbQvjQtHnbfZfhEC6DdsVoY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=L+Lo7tlvL9AUC1pkxkJhJW28/vU3X3+4dNZHf7Am2+bKNDS0NAjxoctTO5UUcjlU7
	 rIhDjjbqk07/CBwYLSNKBxtDt+7a1MrcREpr2cGPH0UKdJiNpJomHM1jyp2uHgk58D
	 I+rAJi+Pw4mRTp7Mhwhnr/QfqUl7hkmFGm8J5x0gNcBbh52pG/t6ISnN97/OuF2Yud
	 EHoeZKWBeZYkFdvgirpwNt5ZJ/G5GksNaFQM/4xF50Y0JuMk0hXS0RXVzEv3zrzHge
	 V86efkWSfOfGCwi6esyb1k24GVkeZzzNnrD+ZR+2BF+yt5RhRIYD227oL6Iw2KzAxl
	 wIbJ6DvN49dsQ==
Date: Tue, 8 Dec 2026 14:49:14 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Shaunak Datar <shaunakkdatar@gmail.com>
Cc: lee@kernel.org, conor+dt@kernel.org, krzk+dt@kernel.org,
	mfd@lists.linux.dev, devicetree@vger.kernel.org,
	aaro.koskinen@iki.fi
Subject: Re: [PATCH] dt-bindings: mfd: nokia,retu: Convert to DT Schema
Message-ID: <179676295400.2452266.15607248588844377987.robh@kernel.org>
References: <20261207221902.425000-1-shaunakkdatar@gmail.com>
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
In-Reply-To: <20261207221902.425000-1-shaunakkdatar@gmail.com>


On Tue, 08 Dec 2026 03:49:02 +0530, Shaunak Datar wrote:
> Convert the Nokia Retu/Tahvo binding to DT Schema format.
> 
> Signed-off-by: Shaunak Datar <shaunakkdatar@gmail.com>
> ---
>  .../devicetree/bindings/mfd/nokia,retu.yaml   | 52 +++++++++++++++++++
>  .../devicetree/bindings/mfd/retu.txt          | 24 ---------
>  2 files changed, 52 insertions(+), 24 deletions(-)
>  create mode 100644 Documentation/devicetree/bindings/mfd/nokia,retu.yaml
>  delete mode 100644 Documentation/devicetree/bindings/mfd/retu.txt
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

