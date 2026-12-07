Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675665;
	b=gDu8G9LoKt1htFdlNbPfT2oZ6heOUzcJPM82A6YlVs60a9t2uDcJcHpM8XdLPUopaRXn
	 hSrXCG3WwQpUKrIMH7AJrbQbap7UjS01m7UBQQYso56+ayKlL0QidATUO37npMGhFPcJx
	 Op0HODuYbEezxBT6CpGQXpEMQYhi/xvR20Qs/iUtFtSt8l+5AZkA1kO0SsCmnGka+fx3A
	 e710WPTBOGgs/tJrvubqVfkryBicy/Veh+faHDq9/yx40Yx3zAzFoZ2e+cNr5NIMld3jZ
	 eJemojoU5D8arxV9zeXZSzZE4eGuGmYTZNS4Mmkza4ymmMnVLk0nmRU/xbsu60U0tLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675665;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ymH9aRQYADq2tmE3/EtSia/HZBuSNS/krhbsUwYEwtA=;
	b=cqeUkpETvoAW0dAvicEt8GpJ0jiKuQp4Qeg7OFDPoc14sjwizN9X5QnsoVqc0qpCHw1/
	 Miffsh7NjdcciLX04BM2gHPOaCvr3MDphi5oCH/f25jeHqF+lcCCcEf4CHNvhM4aD0PPP
	 hntxQue+lrqI/DwfKWm+trVUEE6YHj7yK9OZdH0xYEPW746Sl6aAMiM2K9H5ncaqy8NyK
	 ZRYa6oCPiHUNSkxA5jzG2FR5jpuw1mzEA+iHoOUvR7cwPBMu2bbUQMz0RrgCENYGQ86vp
	 UVYX0Q5MWfVoaYBNFdXScDgQj/oJ5e56mvJADp9Zjzlb32B94FXnJa5WeZfzU45HSaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GGRPpURQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7FB7606A31C;
	Mon,  7 Dec 2026 20:34:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GGRPpURQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39CBF1F00936;
	Mon,  7 Dec 2026 20:34:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796675665;
	bh=ymH9aRQYADq2tmE3/EtSia/HZBuSNS/krhbsUwYEwtA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GGRPpURQXfM82tZO/98bHGASJUOjD6nshPQmOcVWLoqe/cGjjSSTdZla8cTvEVHkU
	 5ik3XuyiLrhLmaw2thTkNxrCfKGkjSPMjBMkbwjVTA9kYKil0YrzJPJxRVhGAFbqQE
	 Jf0iqMTW/QONg4xZZDtCpgh+YKUFZTQSmShMY0ES62RcHF2gxEP1c8GQ3EsducWh1c
	 6wJOWHze9dUyZQ6MrZd8VZXA+HSyv+fPDSx8rDr7tl8zadA9ixokDYjrS0bL1JdZvc
	 qPca50WBl4YmI2x/QccDgZCUGkPwEsrMUtme5GceS5i1qpkKukwTtYqGQ+93qXOcSZ
	 EPjP9zPq/AoAg==
Date: Mon, 7 Dec 2026 14:34:23 -0600
From: Rob Herring <robh@kernel.org>
To: Svyatoslav Ryhel <clamor95@gmail.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
	devicetree@vger.kernel.org, mfd@lists.linux.dev
Subject: Re: [PATCH v1 1/3] dt-bindings: embedded-controller:
 asus,tf201-ec-pad: Move TF701T EC into separate compatible
Message-ID: <20261207203423.GA3280551-robh@kernel.org>
References: <20261129184454.183355-1-clamor95@gmail.com>
 <20261129184454.183355-2-clamor95@gmail.com>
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
In-Reply-To: <20261129184454.183355-2-clamor95@gmail.com>

On Sun, Nov 29, 2026 at 08:44:52PM +0200, Svyatoslav Ryhel wrote:
> The pad embedded controller of the TF701T has multimedia key handling
> linked to it, while the P1801-T and TF600T controllers do not have this
> feature. Give the TF701T EC its own compatible since it requires a
> separate programming model.
> 

This breaks a new DT with an old kernel. I assume the TF701T worked to 
some extent before this series? If so, then this change is wrong. You 
only need the kernel change to improve support. And that is how 
'compatible' is supposed to work.

Rob
