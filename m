Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798446500;
	b=VInunpRbrl0epmQltoij1MzUw68MZj+iliSWs0R00v4MMkMDmYSUTBxww3FC2wGBdxP0
	 CZBIcEtfnnX1dop1I7C+GcSmcmoguxHfk20JRm7LiB1FjIKrW5l9xDIViOz4KRai4XhT/
	 KZuI/r6cWYfdpZ+TvAmQAr4IwKpcaUyi6DrsQbj4dYcDxIa+he62DSNxHOn+JKg0UOkUE
	 zHdqIag9OeuwQAeA86+5oYBU5C0NaRzHDSKFcFJUvMRs8SdLvaskBnPz7FQALSSVGol7X
	 2aNEv/IWx/FBCv6E5GbBDhCSsfEJwiHBIEho4shsvfC9Z4/a64pGYR9n+WNwAHh6Yhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798446500;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=3nuBIlV30r7RcYJwkqo7RO9edguoJ8mOf91qZBFwNxY=;
	b=t74iNYiRqUkYCzj5JdRwa8PnVndDXWGYNH8WVUSIVETyWE9Y0Xc5UsjCs5A1+G8Ajgt+
	 jpCXSIqvmvQOFioy+Nt8AfTPCTamdsVMNhYR4OcJMzf/aMf7aoVd39BU0WDt0FtIaB11x
	 hojHN+Wiqte2r7mELj6XqI3AJr59tfJzwA5WfMDHT8KqVVlhWsdhu4DiCPM5gRqzaw82+
	 2Igsled4HQaW48YQeS0VGIMF7EXUf7IgL+gcoRLdtmqliWhJm0U2/m5qNE3+/aVdmRnV8
	 qGWxV+10FCLlW5505q3B2bEIJ+lnN80cBfZfdLJSvINl3pCH/kc2m3CDGMcZBoJTHTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GKaqxLKV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99773606A682;
	Mon, 28 Dec 2026 08:28:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GKaqxLKV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4C081F000DA;
	Mon, 28 Dec 2026 08:28:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798446500;
	bh=3nuBIlV30r7RcYJwkqo7RO9edguoJ8mOf91qZBFwNxY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=GKaqxLKVut/dJ65k/HMvw20THpFdQgTdSQMOY1T8atnopjYBOvEBn5SLNlAXPXQGd
	 NYnOJ0nEpvk8OfS1mjc1L1DQJbvuVwaQQbKtgBqryHnWTabhLY9EQcvuvhWXe0VuxE
	 9V62CBvtp4VfIJkYWfr8HagLy1WmayQIp8p8XJM58AF0TBH1B8sjTblfzpymFff3o5
	 Dw6kUnFoU+c63JSZCM6zx3ZC9USOrhnkjQsTQj4sCMOvQfYpbsws5oYCjbzoO6kHVg
	 dCyhQEuRzXE5jChhjFky1viPnl+4Ol6kEuP9U4Y66rei9MLN4kV2/FnMqQN34bQsoQ
	 uQ5u7nmYW0LJg==
Message-ID: <c6b02699-ebf9-4d79-ba3f-dea88917007d@kernel.org>
Date: Mon, 28 Dec 2026 09:28:12 +0100
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] dt-bindings: mfd: qcom,tcsr: document the Seca TCSR
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
 Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
 devicetree@vger.kernel.org
References: <20261215-seca-tcsr-v1-1-80a26802d220@oss.qualcomm.com>
 <179741278357.18224.1634271520004680559.b4-reply@b4>
 <th3ef237o6kymr4fbazh7xaknchv67nn6qvx7chlhmqfhyl6pf@du2nhb7vtns3>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <th3ef237o6kymr4fbazh7xaknchv67nn6qvx7chlhmqfhyl6pf@du2nhb7vtns3>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 16/12/2026 11:20, Bartosz Golaszewski wrote:
> On Wed, Dec 16, 2026 at 10:19:43AM +0100, Krzysztof Kozlowski wrote:
>> On 2026-12-15 16:19 +0100, Bartosz Golaszewski wrote:
>>> Document the TCSR register block on the Qualcomm Seca SoC.
>>>
>>> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
>>> ---
>>> This depends on the series fixing the compatible for the Seca TCSR Clock
>>> Controller[1].
>>
>> Then please stack them together rather, so dependency will be explicit
>> and Lee could ack it so everything will go via one tree.
>>
> 
> Why though? This is targetting a different tree, Lee should take it.
> This is not a fix, it's v7.6 material while the compatible fix should go
> into v7.5. Isn't it what b4 dependencies are for after all?

No, b4 dependencies are for tools. Maintainers cannot take your patch if
it has dependencies. How do you even imagine this working? You apply and
you get bunch of other patches which were never acked?

Best regards,
Krzysztofs
