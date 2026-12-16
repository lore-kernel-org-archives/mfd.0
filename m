Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423241;
	b=TPzhA9bUh67kWyaAOnm+a8iugQrDLHSyi2UvynMIgp9Tp9mEpSt+EfBq0T2scqAcY4Ua
	 HuTUM4git7wrzucJbfRi2MUCKr2RjE/CWYicblSrum/FmCSHKKEaoB9KbM3IKnWMJA68d
	 sK/zE8mnLoV6cFniEdKsTMFgGZrr4QstmJbCamdHCntt04GwKQF8QD46IQgGYC/fvLsTW
	 7lcdrYe7ES5oq8H9jZuazgK+w/APwCA3nSkmS5kmufqT1V87MgUQS8iA3WgxlbGw2zmxM
	 k29gZiAtuHF6JcL83UUmMttQIvo3a6uKQX+dSB+0Iu99aT4hM59lyDGqIkldv/wPz0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423241;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=VeK1D+iF7Y2XH20bIl/N6C5w+hgZQoM0cQevS5zpZCI=;
	b=hDLvzuVQiv3ZIfVvVjZ5mUUaSKdlX76887usBPZm8BbknPxnpF+i189+zrklI9QX+9JO
	 oJygRijo9890/QZsmynUBUl6sAra5vEQm7GTucYA2Unwuj5vGy3PAiNleOWe733CZtS1K
	 tgCiymD1ZfK+z2ghSb4R2nWZCuE9B0hY90anL+QFfpAsE3HmRO3LIsNuuV5rzr5PPv/yA
	 7urEpeNxJwEJkt6ONoeLJEPtoOd7SorAwo8ktkUv1a1n9bcdJVKgmWp32rlEDwzcJ598A
	 FXupFhsFk5DHwntrNLqyOBB5H7EHaINDOm408GS1tlrFJ7YX1YbnoVorT1Bdp40Yu9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JaYirijC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69559606A322;
	Wed, 16 Dec 2026 12:14:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JaYirijC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A347B1F00936;
	Wed, 16 Dec 2026 12:13:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423241;
	bh=VeK1D+iF7Y2XH20bIl/N6C5w+hgZQoM0cQevS5zpZCI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=JaYirijCzfgoydhMHIBn3hlL5Uowpb57rufZFMmaroyHOsWCfDQVCSEPpxl2rNCER
	 kCT5PB8JlZC01dHJFLrm2mCKlDKQ0AHBgFzsg6OX+r+SyOwcGZrozth5h+ScYlkW8o
	 SeqeWS53BD3xTDPqZhEhg33eT0QFFgiiUVjx2YXrSNdaWptSNaXmQEXUEN1YAUvNQ4
	 XVXYxvlYZYWM0TtXmP5nwrbai+Pc9lHoTbh05EbiWpUjmxCX5t4XyyBoYzy9vwzJWx
	 r3UHprA7lV6/b/m0KyIS1U+RXsP8+he0/oJ0WR4jPXekQhS9k63r0xzcVFBO7ETSIs
	 5m5hoNxscDkJg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
 conor+dt@kernel.org, Shaunak Datar <shaunakkdatar@gmail.com>
Cc: aaro.koskinen@iki.fi, devicetree@vger.kernel.org, mfd@lists.linux.dev
In-Reply-To: <20261207221902.425000-1-shaunakkdatar@gmail.com>
References: <20261207221902.425000-1-shaunakkdatar@gmail.com>
Subject: Re: (subset) [PATCH] dt-bindings: mfd: nokia,retu: Convert to DT
 Schema
Message-Id: <179742323759.54333.5518531726348272117.b4-ty@b4>
Date: Wed, 16 Dec 2026 12:13:57 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev-80538

On Tue, 08 Dec 2026 03:49:02 +0530, Shaunak Datar wrote:
> Convert the Nokia Retu/Tahvo binding to DT Schema format.

Applied, thanks!

[1/1] dt-bindings: mfd: nokia,retu: Convert to DT Schema
      https://git.kernel.org/lee/mfd/c/4388652e5919

--
Lee Jones [李琼斯]

