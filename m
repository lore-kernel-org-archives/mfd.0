Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955794;
	b=fCHm6RTe7PxqjOVzUgqbDkBNORYaWniOUJSo1078xLf/VV9IKXxG18RIEFITNI9r5YLe
	 v43RmP/h4E34z6JUrEmXy0WLD/wr+6CsaTDNYuS5n8tfW6jgRQzxK542nu39H5OA1wEHY
	 DUFoWoXegiiOWCf0ZAmMIKKXlGgI18TtOzRLCQP4wFqADrG/lf9H1S19AXMSpECtTJBp6
	 19lwh0txPa29F8C5NZIshnGIEYgaXAD9Mo45rD+qnpeUZkRLpreCn3RlUKGISQG6bgoXv
	 peTpFNNxpkWCPQPRmARDqynaUcaFTaleznGsSswvGh5Crl9n8oqXjZD8/TjATl+J6WA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=5VIbs+yiUXyR9uHfKbvYbmWXDbSo8EZ2lC6A8jEHOWk=;
	b=C84rtmN15b2iEwdHWmn78FagdsygWgMnN+mrW+Ni72lCmS8X/ql0qc1CEM5+BaaFnQ0m
	 86eEVmqvl8aF426TXqnd08hQI1/HxUQj8acmWuAXoqLdPfoex55+wKbetwZVvoPmE0fVw
	 Uj4u24I6AEeoJutkWK5QN9ALVE9K/35Mi1ysOPQQIB2Lv2hy/tBRBi1HQhCQ/R17Qo4O7
	 BjlsasLnaIlQscsg3pEGZXdL9sOJBwYitfUVS3nK/rJ91ffU9WljQpJTY5FwEp24hPfea
	 DpWqOMBKLSJ/7ZDWROsZDZWCv+hfZCmdxp9sV9rujwTHg6Pmsss2uZhyhxkmhaPabqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KYrrngS7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.131
Received: from mail-oo2-f3.google.com (mail-oo2-f3.google.com [74.125.231.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D08B1606A6A9
	for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 16:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D08B1606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KYrrngS7
Received: by mail-oo2-f3.google.com with SMTP id 006d021491bc7-731620c118cso304072eaf.1
        for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 08:09:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955793; cv=none;
        d=google.com; s=arc-20260327;
        b=jLgsIHRo0KgTtheR8BuWN24nYid4V+zAahj0a0dOy7VKwCFWbiYYsKisRrQGP2zZ/3
         dYvnVFIBuqOX0IUOaDD4oURcRpYs7cTsyqLItReIKnit2Yuy2FjSuMHMUsQ4bhRN0Yvm
         9RENmMqwzT30NqjO3dpre3NGZJVYlugnFBi6WeaELZv+iQxUM/BwrVTovHbe4nHEIOdB
         cDOj8uP9na58plzVkNjnNbBqDlP7WTNxdVAEpYb/6PBmLy4wWudvjFYmDq+QzrfBfGHo
         Xc/tSuPXezuiH6lv6ueWqRMbnQJ9rf+4KeQqxEE8J5+rQMEWw8PtE0EUYSBv/qcBuC0j
         F9oQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=5VIbs+yiUXyR9uHfKbvYbmWXDbSo8EZ2lC6A8jEHOWk=;
        fh=SC7CeYUOpH/rnnIZNKSiGhujyc+2cdEDmuB1GTFfz3A=;
        b=RmE2gZjUrC+h0a5YGNUS/iOnU+1VVde854kSDCNDkNFsilAxTrRmZsnjwHbWdzfzSE
         EOB7776FM8XbFfXbRLt5EiRJWYrT82iLmP2jll6FJq8G2FxlJuZ/h+c0isA7lPJlyZiD
         NrcEpkbZ8xI0d9uoHOpcLk5A+WZm0uj3M0zeK4sxtcpE9tuqvqR0QmtLHTdbAlFpyBps
         +Z0U8rEmPxpN/N8cGZ6RKWjyYZZypXIV2Gls2Acw+zofF0U2B9HRhZEd+Ag8l6YcOurg
         IBT9A/1WkBpadyyteeR8AonhABPtPfZHI4t5S3uB4fB/uF/7dektSgoUNvKs2hJC1m9O
         0ftQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955793; x=1798560593; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5VIbs+yiUXyR9uHfKbvYbmWXDbSo8EZ2lC6A8jEHOWk=;
        b=KYrrngS7mYnC9D0ydHMgVUiZkVfWqvi2sfUoCBDQs3Bd+H7cG1oNgMj9BlE/u6qKap
         psjpqzpSosH0OIUBiSfTQSymn5yffHKYNpeaTpk4qcIRV9zkNpkaBzKLdl8h2/eJ4MyF
         A8iHnN0IeYqImiT8ii0nxcvf06meZ9rI6ZKHOuAu3uB4Tj6tHGCpaV4yJl2dicVsF3sc
         TN57uLv+3G8GLWZ1rh1gYiYpPVBCw//754QfPR/+MX4vTGoqCOic8nBD996avlf5feAQ
         1xNhUeoIbulM/uuLHd2kWeYUc74CuNvsTIaTYlMUB7V8G3fvrBXFqNJbgO1hjVXa2ca4
         HwHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955793; x=1798560593;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5VIbs+yiUXyR9uHfKbvYbmWXDbSo8EZ2lC6A8jEHOWk=;
        b=aplippmCGXKnBOA89x4VvOAvAAgSYEZARhsu6nAPIVTSPKB2CsQJNXA96v2msV0n5Y
         cUPCDjKrjLxRtLPc3Be8VnkI78+dibrBp//DCRUPHrmTtzF0wIMR3As8m200n2NZnEw6
         /WUXQTYM9SFfEyDn2KOrjRo/1IudQib+enrBmrpk7dghv8c6VyPxpTaeOq0KUle+ZFmK
         hPVlVnGSZRUBPprY0zUcphmzBR7V9gTEz/0vuz+VdJmcXSMWtHZ07KPzb3FUk+RQxd/I
         VpwODGTdJnUGyl3dxNumGphDSMowYrNhZBGu6VjG48rtmMBG3ftAThmUjzmaWJVFfFJq
         HeqQ==
X-Forwarded-Encrypted: i=1; AL+hErEphGTMaP+f/RBDG/ykjAZwLdLzmail9qWW3I7Q+IPUoaJmvCW+H64AZyz0e6YwKndqvbg=@lists.linux.dev
X-Gm-Message-State: AB4q+uEsNpv78Z6Lf0VxP4YfmEZrs4DaE+7ydNYB5yT4Th5NPI94Q2nv
	2b6Pdva8xXsl9fpkDlGy+lHeaVxwVgfLJdqg4/zgxr6523UQ3/o8glM03LYJBzNINKswciqe17j
	Y2TvYWf+wJUBXPnrPONeqhtNzhdxj9P4=
X-Gm-Gg: AZFdTZeY5GDX6GnVWPxKYZuuCMPPA4mQbVPR9KFI/MBMYwPHCluLoNRa1V5rdLfG0H2
	A955NRxxkoblFmpiJxOh24DlM1y1zB/mxozkAna+RCtHElZm4xUneu9Cs9V8MxNRHbpCzEOoEI+
	gxgfQ/xL0/fypRTxIAwOykmMTETcjm77bqRxcddokSGROBh10HgudKt5fRNQ0neZVbUskULfXCs
	RrGi99eKCSEgZ7kajSA7L8GSuqVGhPZiOKtU6c0hagSJc+US7yX4zARNU7JuXvrfLN1JGIql3+Q
	RFwaDkZDUg0PRFvjcA0q82RSVbnf3yBQotf+Cm2SL4ZboIOQ+yCYRcHcfwHAA/DtmNk1XaL5Zfy
	arX3y7a4CMW6MrGc9AHMcMvpZ3zY+w8e/YuwWwAmLDO320qYGc47GPPYD
X-Received: by 2002:a05:6820:2906:b0:71b:f012:5ad3 with SMTP id
 006d021491bc7-73ac6678cc0mr1931273eaf.54.1797955792878; Tue, 22 Dec 2026
 08:09:52 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 08:09:52 -0800
In-Reply-To: <1202461f-3e8a-456d-8103-5b5528aac203@kernel.org>
References: <20261220-power-supply-max77843-charger-v2-0-d84ae3806cad@gmail.com>
 <20261220-power-supply-max77843-charger-v2-1-d84ae3806cad@gmail.com> <1202461f-3e8a-456d-8103-5b5528aac203@kernel.org>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Tue, 22 Dec 2026 08:09:52 -0800
X-Gm-Features: Aa3M54qBwcvRw-u3JbJOP0GwFgHxWGTCT1PjTcoGZUg2TJDeHW7ouH4S356eOp4
Message-ID: <CANiBRxddOW7=VQ36Cbmonp5fzyBgCEPhf1VUNRufnHtKN8TXQg@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: mfd: maxim,max77843: Describe the
 charger child
To: krzk@kernel.org
Cc: cw00.choi@samsung.com, sre@kernel.org, lee@kernel.org, robh@kernel.org, 
	conor+dt@kernel.org, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Krzysztof,

> There are no resources here, so can't it be folded into the parent node?

Yes. The charger uses the PMIC regmap and has no separate firmware
resources. I removed the child binding and example in v3. The driver
uses the parent's firmware node.

In my held local v4 draft I dropped the dangling of_compatible
strings from both the charger and fuelgauge MFD cells (neither exists
in any in-tree DT or binding), so mfd_add_device() stops warning and
matches by platform name. I also fixed the MFD/MUIC teardown
lifetimes and aligned TO_MODE/HT_MODE status reporting with
max77693_charger.c. I'm holding v4 until discussion settles.

> For the record, the original work from 2015 was apparently never merged.

Thanks for pointing that out. I shouldn't have treated that proposal
as an existing binding.

Best regards,
Jiang Tianyou
