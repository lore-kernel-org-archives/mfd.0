Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348266;
	b=o03MN5fK2i0Yzyn++uNi65X7rYqdbHxcgpR2xw0bR6H/mYjDkLmlLZ1GXmbMQlk4+j/Z
	 wv//YpZE2lHByohs0YOCBahUX9pqOWm76VMqD2brbaL1fOR6MDPde3gz3vz99Uny6CBHp
	 aWolGauTMx/mdrBvlxe0pT10GlgYfb71v/GcqhfYzcD67iHDoGuvGwxyybGk1wcfYwiCP
	 lyiL6patx7mUF7SrwIjo3Ke0YBjQN5v31hGtl/EV3f4on4oIyWvoNOkv5h9aSNlTDIRqp
	 g8RFIUYGwGqlLntxhaHEsp81JVN7hITC1a8CWWIzTB264W56RAW4RJUgOctcC6f1lXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348266;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=z3EHY/YnfT9l65kdghm9j9UnmsFH9WB9xabhz8ukyEQ=;
	b=vRY+eC0p11i+tENkfngSULkVMEdwSDx4IMb21cox2sR8sAbrsWG9rrbQmzn5ZBcb5JGd
	 077I8XjZMwfI6vbTls2/Eo4T+ioBfC0nww/9q5bzJCepVnifZvrcFV8Kbv9648obDxajX
	 pPhvg9RLqFE+iup1qLwqXq6Jatqpk9WdZuAM92joXLPjkw2FGteUzLAWJHgLhTxizwh/t
	 7sBZDpyZc+VmG8xRRDKPsvCjErcyEdCsMMKhKu20a8tRHEOLkDVH7rng8D2YZwJsdz6ND
	 xBSCYTL+WAoInA64JjUh45QLH0ywzli1LQfTsmBb0QSnlxjUKLYyIRhLK+3mAWReblw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="akDOSLp/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A181606A31D
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 15:24:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=akDOSLp/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C31171F00936;
	Tue, 15 Dec 2026 15:24:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348265;
	bh=z3EHY/YnfT9l65kdghm9j9UnmsFH9WB9xabhz8ukyEQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=akDOSLp/yLgknqgU0r6VN/KOTQpcAs5BvLqPxLP2QjM9xAPOB1BDVYyg34Ls6lxT3
	 atcJz5yLH/uXyu3OMY9gqV+jEFs2j8DBmRiXsRcL9nBP0Vv0gMpnjqn6j416nuIT14
	 1h9LDY7OfcLafXb+CvTnvCwjlujRieCDDfSrX1+1q73RG5grjHD5tnlUpKgK4WRbTU
	 8lp3RIK1SZjcVDXLZJgCKe5qAR5SJCdQYNUTDZ63JvtzzQrSD7JxySMGTp7P6AIGFl
	 kqxYJ1KXYLgXDtcdkWzWxL9693V4A3lqEcVHag61dN1wRix2rgLdGfZJ1oQclAj9Te
	 wzHc6aVZ7CaGA==
Message-ID: <sashiko-outbox-270942@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dt-bindings: mfd: qcom,tcsr: document the Seca TCSR
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261215-seca-tcsr-v1-1-80a26802d220@oss.qualcomm.com>
References: <20261215-seca-tcsr-v1-1-80a26802d220@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 15:24:25 +0000

> Document the TCSR register block on the Qualcomm Seca SoC.
>=20
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-seca-tcsr-=
v1-1-80a26802d220@oss.qualcomm.com?part=3D1
