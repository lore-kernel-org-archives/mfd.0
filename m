Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798650039;
	b=Kgl4A+eYfgiXemREW1bhX0wLc5TJ55+sSfmWkVj7eIXRO6Tkvfpm7uESKIyE3uPxiROi
	 M6nUIzhf8ilCLrDe6Ps2pX0GB68qGH+6M70uWqPhpOI/rOt/2A/kUDCPeFho506gZY6mz
	 no+oThgXaTt3lpJ07PjcXWY89AcMAu0A2yFsRyG+gvyp+DhUBdsFhSX2eynRShhWluxMg
	 7N3Jv/UHUQzDxyr3ChJYqU0NgDOKgSNLWjsFBBS+TM7sTmqqzkmqJJmG0mJ6Y6dJwtf53
	 bv436nmmJB4Mjv2LSttjOee2kdRjBSVOktpqVexztJHYWDl1OmixlPoVjiPyNn/C/yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798650039;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0DzYBbRAMeLiMp01tchv5MrKZQpTmE+9DseSckgrDEg=;
	b=bTLg22r6LVteXMcapizcT2vjfW6JheH4rUuad8P7IhR24DWeRz6LOVLY2NaTzV0i2fnT
	 3DOys5yAd63Y/MXOENjyRbkyJgq+R5Nuz8et1sch0pmBk+44vwJ/+8FidiyX+PLDbLIu3
	 crdu7Qs451peiZo2nlKBvQgI20D8K1YxgDLUeokslDKPkU8hLWX/65U/gt8+9kcdhBMdW
	 WbX4e891AiFkP74pluqt0alpxX7OmS3+MztEztEwvijGR0haEGNEuy2vXTGZAWfL3YPdy
	 xWYqYn6XydNtHlDvh01xZwlZf2eNHzLpZRWaHCrJH9mLKfXBTegkibDMDx59cxx0Jhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SDwadUBB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2260606A31F;
	Wed, 30 Dec 2026 17:00:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SDwadUBB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E78B21F000C2;
	Wed, 30 Dec 2026 17:00:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798650039;
	bh=0DzYBbRAMeLiMp01tchv5MrKZQpTmE+9DseSckgrDEg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SDwadUBBGCthXPPIh1ckMGm7GgJG4QfZkUZYB5Hcr+GsTYelfl8tRAKX7PKDmwKDX
	 VFBBCL0FKVMjKpgQJjg4AlMh9fCMwRROAwtnu7SF6RJbFneJbHbRP69UFsYeGxWXSK
	 pH6VuqysUocICjUfRrP8HAz+eKrbrBHxFZZy39OfZzpbwvN3m5ZdrtdYhLG0bPFaJf
	 eNc2wsZbJCB2o97K67R5SrOaAO2IxfH+DA72PEBWZKiIGPA0AM9mjyHn815CjlY+AZ
	 ldLOCY/eK4sHROqByriOxj+75LVVns4xvu2GBjD2KeGwFWsE/nHxOwcXPDshsxr3qn
	 h90+Tx2bVtFvg==
Message-ID: <sashiko-outbox-293119@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/8] dt-bindings: mfd: Add qcom,apsshm-shared-intu
 binding
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ram Sargar" <ram.sargar@oss.qualcomm.com>, devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org
Cc: mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261230165239.3626774-2-ram.sargar@oss.qualcomm.com>
References: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
 <20261230165239.3626774-2-ram.sargar@oss.qualcomm.com>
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
Date: Wed, 30 Dec 2026 17:00:38 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dt-bindings: mfd: APSS doorbell unit modeled as syscon
  instead of mailbox
- [Low] dt-bindings: mfd: redundant word binding in commit subject
- [Low] dt-bindings: mfd: standalone schema duplicates syscon.yaml for
  bare syscon
--

commit d148381dad3d64df1bfcb51f1553543c9e78d79b
Author: Ram Sargar <ram.sargar@oss.qualcomm.com>

dt-bindings: mfd: Add qcom,apsshm-shared-intu binding

This commit adds a new Device Tree binding schema for the Qualcomm APSS
Shared Memory Interrupt Notification Unit, modeling it as a syscon node
under Documentation/devicetree/bindings/mfd/.

> dt-bindings: mfd: Add qcom,apsshm-shared-intu binding

[Severity: Low]
The dt-bindings: prefix already indicates that this adds a binding, so the
trailing word "binding" is redundant and can be dropped.

> diff --git a/Documentation/devicetree/bindings/mfd/qcom,apsshm-shared-int=
u.yaml b/Documentation/devicetree/bindings/mfd/qcom,apsshm-shared-intu.yaml
> new file mode 100644
> index 0000000000000..0b3bc48cb2171
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/mfd/qcom,apsshm-shared-intu.yaml
> @@ -0,0 +1,38 @@
[ ... ]
> +description:
> +  A block of SoC-level APSS HM CSR registers used to trigger doorbells t=
hat
> +  notify special event notifications to one or more subsystems within SO=
C.
> +
> +properties:
> +  compatible:
> +    items:
> +      - enum:
> +          - qcom,sa8775p-apsshm-shared-intu
> +          - qcom,qcs8300-apsshm-shared-intu
> +      - const: syscon

[Severity: Medium]
Should this doorbell unit be modeled as a mailbox controller instead of a
generic syscon?

Documentation/devicetree/bindings/mfd/syscon.yaml reserves syscon for
non-cohesive miscellaneous registers, whereas this is a dedicated doorbell
unit.  Exposing it as a bare syscon locks in a DT ABI that forces consumers
to hardcode register offsets and bitmasks rather than using mboxes.

On other Qualcomm SoCs with the same 0x17c00000 APSS layout (such as
sm8150.dtsi and talos.dtsi), the shared doorbell block is a mailbox provider
under Documentation/devicetree/bindings/mailbox/qcom,apcs-kpss-global.yaml
with #mbox-cells =3D <1>, and qcom,smp2p.yaml has deprecated syscon doorbel=
ls.

This block could be modeled under Documentation/devicetree/bindings/mailbox/
with #mbox-cells, either by extending qcom,apcs-kpss-global.yaml if
compatible or by adding a dedicated mailbox binding.

> +
> +  reg:
> +    maxItems: 1
> +
> +required:
> +  - compatible
> +  - reg
> +
> +additionalProperties: false

[Severity: Low]
If this remains a bare syscon, should the compatibles be added to
Documentation/devicetree/bindings/mfd/syscon.yaml instead of creating a
standalone schema?

This binding defines only compatible and a single reg with no child nodes or
device-specific properties, duplicating mfd/syscon.yaml (which already lists
simple Qualcomm syscons such as qcom,apq8064-mmss-sfpb) while disallowing
optional syscon-common.yaml properties like reg-io-width.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230165239.3626=
774-1-ram.sargar@oss.qualcomm.com?part=3D1
