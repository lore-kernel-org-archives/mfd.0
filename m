Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594809;
	b=2U205VseYdkPYPG/UNhYZADRQb3h5BEFCV9ERMLRvpVEvqq9J7tydOmx5kR/xzBQlqHS
	 c8KMs+nt8dx6ennvksB0b2jnrjv9hSYT5hcMTObznlvtGWWt6FZSHL4pkYEdQ1JacuSuR
	 a17XlJkfI0XU+LXGRwx6r+zxoqajZUyQogWmf9S7Y2vVjx9bKZOn3n7SLfhMCL1FdyfgX
	 lzTNbyUMViBfKod+ezRveEQSckiYbxLtzo0SISUdWQCS4b6FmhgxMYXIa30zcK+lEDre9
	 h+ShtX6GBuYOp5QXIrOay8sVvUkot2mFWAjxxTy6fFvaroisyeWtuXPc6fqUO4cgA5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594809;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lZKLBRaVeYOsQZzXkZH23plDj94YgD17Izktx5yP+Do=;
	b=vcG9BzpEs07aqz2G0X8YMaTSLOxWcS13W3LkfRO8FK+FEKkuLtza9/H58gCTA2mz4d3s
	 IuvjwuhW3kzdd0N1Q+n1xLN+TOAgn0H1b0W+5NJ2+eaAoFU6wj8W8NeJGdcf3UXIevNt+
	 JCZwATCa8qyk4LokX7BM4+mt7zYdaG7xb6r/NUrIjtEqz3Voau9jZj6BFYg2MT7CsZrBK
	 DPHMDmgFrYx18hbdhz7LfNqyeNcetHZg8sODlkX+HAcRydp9Gn6/HSwAjfMbbdOr6s1Hl
	 ik55Cz+UBgYoCgb/nhuMg2sVhqFRqr7mhPwQGpaX8pdD3WCFsYruEw9A7k6oj5pFDNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PZz9P3gd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D57F3606A32D
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 11:53:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PZz9P3gd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 457691F000D9;
	Fri, 18 Dec 2026 11:53:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797594809;
	bh=lZKLBRaVeYOsQZzXkZH23plDj94YgD17Izktx5yP+Do=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PZz9P3gdwiTnAYdf6AblcdhZHqAEwqpcITknUMKYAa+RTPTa2az0r+gliQhYIFBoN
	 Yf9JwZbDSU5vCL/wj5w15Ek0WZPjbptLB65QteJVWMeeI7cymD1hQPcC/6mdUmVt+f
	 OSXE5JPgAhlWpZW8yONXypsX8T8N6GygSRDWyUx3IucV76pmnJY0nolV0GZQKiKf44
	 VUmbWPP82vPPBSoPghQelenHN/4ZDYr8jBcvKpSAKmlaKjdfTDRiRgt24rWKy3HtKk
	 DQb56ZKbkJAMBCp09Yr5mseqDgHsvTRALKPIELsnRtzrp0BVbANz8aUD6WhJSjec/9
	 6FlRrh3WDQ9vg==
Message-ID: <sashiko-outbox-277518@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 0/7] mfd: qcom-pm8008: Add support for PM8010 over
 I2C
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kamal Wadhwa" <kamal.wadhwa@oss.qualcomm.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261218-pm8010_i2c_support-v9-0-d2559081e265@oss.qualcomm.com>
References: <20261218-pm8010_i2c_support-v9-0-d2559081e265@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 11:53:28 +0000

Sashiko has reviewed this 7-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-pm8010_i2c=
_support-v9-0-d2559081e265@oss.qualcomm.com
