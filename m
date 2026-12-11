Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024234;
	b=DFFds51A/1YKFSFxnWA+acI2pL6Q1I2PPBuXNgfR0O08w5/MgvPHPE3PyOjA+QB+atYG
	 k8+Vr53CvDBYuqvbsf6emLJQIOoxvFUCjOdWiKA7amJQFusBw6sTEJu2vvs5YZdvZ8Rt2
	 Nkjf5X/GikG1PYc1E7i/wZM4k/85xXMlJOW0yIFIM3UqsyTOnAC3oB5z/p1Ya2IiO2NKc
	 3ohpWZ6pjDfel8yf5y2IFs44aI7SY+yW0IZd8/esg7obUTh9LWaV1qL3nKh2bvnKn2QfP
	 17t2vfAwoyEYiszi56qGf1pQx8UpRqeNj33DL1PoG13bEpf01knEwbxQOofuKPbERhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024234;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dz/O08GWNoizurbahoeEQ5pT01Ge5rMyVw0KR84Fn90=;
	b=sQQY2ar0dtKQabYLvp1i+0SSRLZLWK3Ki2aTbPk1cJY8YnAleiFVAw0/ajHLkBZBD41r
	 aWcbWGX9KbmgzS1pxIPgiYsySvoBOE75C9ULx8O+fVNHK6NpLYSIc3wjXHDcfVeJHlR7g
	 d+ZVf73htzqsm3/E5PcTRN1DSa1xQ6j0FHXGB79OaGYy486ee+5/Fl/mWXUnnUVWXZy/2
	 rcGp++mpntqr45AcQP/SbiXlTmAlAiDJbt/I9d8RE6/Ovd6dncGaErYaJg5ScIIWZGEQ2
	 VF9cfXGX+zwv6ycHa9xgnHetqty8ZyFnudW/zF/NYU65YNiN8EgaLrUsLaHwlkLpbtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L7mntPcK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F25EE606A31A
	for <keys@linux.kernel.org>; Fri, 11 Dec 2026 21:23:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L7mntPcK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 439901F01562;
	Fri, 11 Dec 2026 21:23:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797024233;
	bh=dz/O08GWNoizurbahoeEQ5pT01Ge5rMyVw0KR84Fn90=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=L7mntPcKvJMx/jEK83QVw17Qdx4Cd6FtDvFi/dQnwijHYUhWNu1NvL4ViBU4INwR8
	 FJ6vYgy8ooYioWZE9z6bG1RH6C9wMesMp8aqNgyKsES9FLHNwHybhqJZBWNJSVdPnX
	 tCciV6xd1ENuiOJCU2VmLiacSv3MWji3TrJGpTRZAR4OGU1nac6yuYqnAZnoIvaTiV
	 ETE36Xu94Z2JMbrXEfBM1gIEX8zvKZ4g9KsQf0NS8larU3vA2VGHV8zFWLy189raLF
	 IMh7qG7oryxEMnLkTUIF+8AxS7T1RHzpfyyund9iu6NgXlZU+yovoSzfewmhm+/wey
	 C5Ok2qCOFfnxA==
Date: Fri, 11 Dec 2026 16:23:52 -0500
From: Konstantin Ryabitsev <mricon@kernel.org>
To: Sumit Semwal <sumit.semwal@linaro.org>
Cc: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	keys@linux.kernel.org
Subject: Re: key update request
Message-ID: <20261211-certain-hasty-bear-7834a3@toolbx>
References: <CAO_48GFaHhWHxovn-PrFnaJFvQ_YWTFcU8=NR2gkt_yvK36JhA@mail.gmail.com>
 <axq2xlm1muGO7nsY@monoceros>
 <CAO_48GGpUGy1=YL+OD_8pLAgyEVkAQzayT6wmuxkT9EHM43D2A@mail.gmail.com>
X-Mailing-List: keys@linux.kernel.org
List-Id: <keys.linux.kernel.org>
List-Post: <mailto:keys@linux.kernel.org>
List-Help: <mailto:keys+help@linux.kernel.org>
List-Subscribe: <mailto:keys+subscribe@linux.kernel.org>
List-Unsubscribe: <mailto:keys+unsubscribe@linux.kernel.org>
List-Owner: <mailto:keys+owner@linux.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CAO_48GGpUGy1=YL+OD_8pLAgyEVkAQzayT6wmuxkT9EHM43D2A@mail.gmail.com>

On Thu, Dec 10, 2026 at 09:50:26PM +0530, Sumit Semwal wrote:
> -----BEGIN PGP PUBLIC KEY BLOCK-----

Updated, thanks!

-K
