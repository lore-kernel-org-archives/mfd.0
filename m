Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797081162;
	b=21dms60nJy07uoblc7cY2bJkgd/2ZJQlW1OAF27gKxw0gy1Gd4o701g4pws94ojui0Oe
	 cxSFilOMepXfLN+NymxGGq/5kG4lcYJ9UFqR1rXVXQ6c4tLUn4Yr2/zpvyV98g8Z2u1QN
	 ItDkaCYw2EQ2cMVEu8aeuJO8hJ7KD8OwqSxku9tdnoa4gYodS8YnBFEc2e8BMeihGic4c
	 jYtFixRJpsDKzXezGnP/xctc87a2lnv1a0t2GIPDMTgf1Cfnwoy+frht5tFbvAdor5Pt0
	 srchku+M6HmrftYh1dQTwkQqPccu/KqGSMJABHrPBIvfdBMZdgEQ9uEPynJP2PxLCDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797081162;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AL6S/0m8S5ApyDTZgVXd/no3tS1rJx8CFyp/X6ao5Bk=;
	b=lm5kxItbHfkvmI8SDTeDw4ZuGgVBJtUGsJFLJGthr+1lWZ/mvwSvUxnIjT5iptzyAcEA
	 reI4yXYH7Tu6uRibtwwG1ujH3E1KqMHKjH25AaUHU48dqOKQzzX3PXodE37XJ1RLyzWsi
	 36mRDG78KnlRBScE5rAk+eessE1mC6AV6JKBDlBrkCW96/qQ0dWysEsrpXdf0lew1STfn
	 oZ4balxXGgmcdC1thIePVy33yGrAOiH1tttz8HPcFOFk/YPdJQ+xBize3jsx+Z3r7BzQZ
	 JV9QjOIjXRHV6k2JnX51dHfT7x5ie0yvfeu2Anod3Bkr5okxJKdOOJeYaIgh5O6Wx4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iMvr6NiI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC13B606A680
	for <mfd@lists.linux.dev>; Sat, 12 Dec 2026 13:12:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iMvr6NiI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 739AB1F01569;
	Sat, 12 Dec 2026 13:12:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797081162;
	bh=AL6S/0m8S5ApyDTZgVXd/no3tS1rJx8CFyp/X6ao5Bk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iMvr6NiIrNVB6sfXz46la31pnwSU8HyXHcbm+ltHgRJLTfGnd09uHycmDoOBOyJng
	 j+xoDikxV5An7hsG4X+6adqERgYEuTW2r3xgTmq59a1yXU9jHhY+aOSn3SZtTW57E4
	 TOKBoQ71uiu6nArHXgQ1Q7AUPvIhMA2IooqvOxaSNUtcFL3CkbuHq5bmyP2hqBD8Pa
	 0cYhfqFK1gByW455e5P+HFIKVl41ZrNm1gYHJAkZvs6/Ib9EBzdt/a9tvO8tLt/F2E
	 SnVcnPkmvhI5ff7HtDaGI099DXLVbCqc/lwu0w1JSJufjhyAk/+U/CW30taZyx5r6O
	 2MGOgu3QKfTdA==
Message-ID: <sashiko-outbox-265577@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/3] ARM: bcmbca: Add BCM47622 and ASUS RT-AX56U
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wadim Mueller" <wafgo01@gmail.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261212125311.1494299-1-wafgo01@gmail.com>
References: <20261212125311.1494299-1-wafgo01@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 13:12:42 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 3: no issues found.
- Patch 2 ("ARM: dts: broadcom: bcm47622: Add watchdog and MDIO"): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212125311.1494=
299-1-wafgo01@gmail.com
