Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681870;
	b=p4P3KQcXWhlMi+zSQeAx7yKpFaceVEya/YDZ3yc7jplMTXmR2K69oByVUNKHezGikIh2
	 667c5eLLeKJdEIvpUwgwHeESa2tYQt55jWLkCGJfAViqm+0VXcrq47kUDVvRtd3IQ2P/K
	 xcXxBNLg7t+PrQEVmcCW7dPw8yRCgE1Y+oYQ/I5MNFb8IxepmQ8uoTcK+Rk6aV30rVKEa
	 y9WY+GWv8lemE81Lu7mTcOEMMPk89aTAKeSC6NVz/GMSmndtwU99WJNXC2+c1X9v5yhdG
	 pHWD5s4zj5op/sSDZmFPK9LZBy9Et1bXHVfb5f+C41Sm0Hl2eq6ZG1VsiMga05+0nJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681870;
	h=Received:Delivered-To:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=IRRE+B/d9ZC3744wOMWD2IWlhOqzvkR7LqRliOjUS4s=;
	b=YoHhiUDYw/IHuWvzJNb0hIebgZaYxWrbrIZ+OFScrPvTHgUOEGu3Zr63nr8XQm55sUO7
	 DY6g+2jebC3whSlT6R8WNSRwZWm0Si0QFpQ5tLFilB9CyXtEwF9sf686SxZP/tFzGYNGM
	 3cKIakJZWoJ2fxbGXKNLrJuWM7UCdmpyVbmyfSt4QWLUoK9QWIsgg5o3le5xY5eDbJ6/X
	 0tPWi3lxnmunKO38KqYQ64XBUHYszlM5WZz3kzFtVIbOOynKmBEPEvKLufpQldNDzUKxb
	 jVpjx0Cf/ECyWwv7IkVsN14VxHm+FATqfuDqmt4FKObjgxX+vkG2ejBl28UTtRMGcog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dLXzhhO0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36EE9606A32D
	for <keys@linux.kernel.org>; Mon,  7 Dec 2026 22:17:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dLXzhhO0
Received: by smtp.kernel.org (Postfix)
	id E8CFF1F0093B; Mon,  7 Dec 2026 22:17:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95C131F00936;
	Mon,  7 Dec 2026 22:17:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796681869;
	bh=IRRE+B/d9ZC3744wOMWD2IWlhOqzvkR7LqRliOjUS4s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dLXzhhO0ANe1XEvnQXRIVveYXYlgkDD3b0JeFrb93/QLoLqcHIkfPsXJAI5v9kWm8
	 n9QvpLqU/R8ay5CWrSxsySxeTL89dEPmHqiQK3a3O1EU+58jtEjYBlIDUK20Lyd8XD
	 SHDF9uR9U00jddE1jLZR+6n/iW5pcPLE6P7zdwRZ1+Mc7lIT1L4u97FI8LM0r8u6/x
	 B3nzijGnpjgUzAfyii8Wi0NjKCLUCNqWPlqRmaov0zYnoBLE1UURXXR8CbqkkQo8Pj
	 wBSQep6eCzF/jD3ZEFLTteLWN0WFbSg8NLdgQuCPT+1SYKkYt6WOkyTGpdEE9MLqlO
	 WThok6SUQuo3g==
Date: Mon, 7 Dec 2026 17:17:48 -0500
From: Konstantin Ryabitsev <mricon@kernel.org>
To: Hamza Mahfooz <hamza@kernel.org>
Cc: keys@kernel.org
Subject: Re: hamza@kernel.org
Message-ID: <20261207-undetectable-tuscan-serval-a1cd4b@toolbx>
References: <20261207212423.717235-1-hamza@kernel.org>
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
In-Reply-To: <20261207212423.717235-1-hamza@kernel.org>

On Mon, Dec 07, 2026 at 04:24:23PM -0500, Hamza Mahfooz wrote:
> -----BEGIN PGP PUBLIC KEY BLOCK-----

Updated, thanks.

-K
